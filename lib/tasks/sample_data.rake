namespace :db do
  desc "Dodaj przykładowe dane"
  task sample_data: :environment do
    puts "Tworzę przykładowe urządzenia..."
    
    device1 = Device.create!(
      name: "Router Główny",
      ip_address: "192.168.1.1",
      location: "Serwerownia A, Rack 1",
      status: "active",
      description: "Router główny sieci lokalnej"
    )
    
    device2 = Device.create!(
      name: "Serwer WWW",
      ip_address: "192.168.1.10",
      location: "Serwerownia A, Rack 2",
      status: "active",
      description: "Serwer aplikacji webowych"
    )
    
    device3 = Device.create!(
      name: "Serwer Bazy Danych",
      ip_address: "192.168.1.20",
      location: "Serwerownia B, Rack 1",
      status: "inactive",
      description: "PostgreSQL production"
    )
    
    puts "Tworzę metryki..."
    
    cpu_metric = device1.metrics.create!(
      name: "CPU Usage",
      unit: "%",
      description: "Wykorzystanie procesora"
    )
    
    memory_metric = device1.metrics.create!(
      name: "Memory Usage",
      unit: "GB",
      description: "Wykorzystanie pamięci RAM"
    )
    
    puts "Tworzę wartości metryk..."
    
    5.times do |i|
      cpu_metric.metric_values.create!(
        value: rand(20..80),
        recorded_at: i.hours.ago
      )
      
      memory_metric.metric_values.create!(
        value: rand(2..8),
        recorded_at: i.hours.ago
      )
    end
    
    puts "✅ Gotowe! Utworzono 3 urządzenia, 2 metryki i 10 wartości."
  end
end
