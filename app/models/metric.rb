class Metric < ApplicationRecord
  belongs_to :device
  has_many :metric_values, dependent: :destroy
  has_many :alerts, dependent: :destroy
  
  def check_alerts
    return unless metric_values.any?
    
    latest_value = metric_values.order(recorded_at: :desc).first.value
    
    alerts.where(status: 'active').each do |alert|
      triggered = case alert.alert_type
      when 'above' then latest_value > alert.threshold
      when 'below' then latest_value < alert.threshold
      else false
      end
      
      if triggered && alert.triggered_at.nil?
        alert.update(triggered_at: Time.current, message: "Wartość #{latest_value} #{alert.alert_type == 'above' ? 'przekroczyła' : 'spadła poniżej'} progu #{alert.threshold}")
      end
    end
  end
end
