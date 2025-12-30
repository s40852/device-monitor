class CollectMetricsJob < ApplicationJob
  queue_as :default

  def perform
    Device.where(status: 'active').each do |device|
      device.metrics.each do |metric|
        # Symulacja zbierania danych (w prawdziwej aplikacji tutaj byłoby API/SNMP)
        value = case metric.name
        when /CPU/i then rand(10..90)
        when /Memory/i then rand(2..16)
        when /Temperature/i then rand(30..70)
        when /Disk/i then rand(20..95)
        else rand(0..100)
        end
        
        metric.metric_values.create!(
          value: value,
          recorded_at: Time.current
        )
        
        # Sprawdź alerty
        metric.check_alerts
      end
    end
  end
end
