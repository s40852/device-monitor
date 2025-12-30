require 'resolv' # Potrzebne do walidacji IP

class Device < ApplicationRecord
  belongs_to :device_category, class_name: 'Category', optional: true
  
  has_many :metrics, dependent: :destroy
  has_many :status_logs, dependent: :destroy
  has_many :device_groups, dependent: :destroy
  has_many :groups, through: :device_groups
  
  # Walidacje
  validates :name, presence: true
  validates :ip_address, presence: true, 
            format: { 
              with: Regexp.union(Resolv::IPv4::Regex, Resolv::IPv6::Regex), 
              message: "musi być poprawnym adresem IPv4 lub IPv6" 
            }
  
  before_update :log_status_change
  after_save :check_ping_if_ip_changed
  
  # Turbo magic - nie dotykać, bo działa!
  broadcasts_to ->(device) { "devices" }, inserts_by: :prepend


  def to_s
    "#{name} [#{ip_address}] - #{status.upcase}"
  end


  def status_pl
    case status
    when 'active' then 'Działa'
    when 'inactive' then 'Wyłączony'
    else 'Nieznany'
    end
  end
  
  # Metoda pomocnicza, zeby stary kod dzialal
  # Zwraca nazwe kategorii z relacji lub stare pole (jesli jeszcze istnieje)
  def category_name
    device_category&.name || read_attribute(:category)
  end


  # Metoda ktora faktycznie pinguje
  def ping!
    return false unless ip_address.present?

    # Uzywamy systemowego pinga (External), bo jest najpewniejszy
    # Timeout 1s, zeby nie czekac wiecznie na trupa
    pinger = Net::Ping::External.new(ip_address, nil, 1)
    
    new_status = pinger.ping? ? 'active' : 'inactive'
    
    if status != new_status
      self.status = new_status
      self.last_checked_at = Time.current
      save
      
      # Jak padlo, to robimy raban (alert)
      create_downtime_alert if new_status == 'inactive'
    else
      # Status sie nie zmienil, ale chcemy zaktualizowac czas sprawdzenia
      # Uzywamy update_column, zeby nie odpalac callbackow i nie spamowac logami
      update_column(:last_checked_at, Time.current)
    end
  end


  private
  
  def log_status_change
    if status_changed?
      status_logs.create(
        old_status: status_was,
        new_status: status,
        changed_at: Time.current
      )
    end
  end


  def create_downtime_alert
    # Szukamy lub tworzymy metryke "Dostepnosc"
    metric = metrics.find_or_create_by(name: "Dostępność", unit: "status") do |m|
      m.description = "Automatyczna metryka statusu"
    end

    metric.alerts.create(
      alert_type: 'below',
      threshold: 1,
      status: 'active',
      message: "Urządzenie #{name} przestało odpowiadać na ping!",
      triggered_at: Time.current
    )
  end


  def check_ping_if_ip_changed
    if saved_change_to_ip_address?
      # Odpalamy joba w tle, zeby nie blokowac zapisu
      DevicePingJob.perform_later(self)
    end
  end
end
