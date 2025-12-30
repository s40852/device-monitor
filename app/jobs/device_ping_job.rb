class DevicePingJob < ApplicationJob
  queue_as :default

  def perform(device)
    # puts "Pinguje urzadzenie: #{device.name}" # zostawiam do debugowania
    device.ping!
    
    # Planujemy nastepne pingowanie dla tego samego urzadzenia
    # To jest ten "ludzki" sposob na cykliczne zadania
    self.class.set(wait: device.ping_interval.seconds).perform_later(device)
  end
end
