namespace :pinger do
  desc "Uruchamia pingowanie dla wszystkich urządzeń"
  task start: :environment do
    puts "Uruchamiam pingowanie dla wszystkich urządzeń..."
    Device.find_each do |device|
      puts "- Planuje ping dla: #{device.name} (co #{device.ping_interval}s)"
      DevicePingJob.perform_later(device)
    end
    puts "Gotowe. Uruchom teraz worker SolidQueue, żeby zaczął pracę."
  end
end
