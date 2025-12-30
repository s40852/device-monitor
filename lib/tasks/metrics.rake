namespace :metrics do
  desc "Zbierz metryki ze wszystkich aktywnych urządzeń"
  task collect: :environment do
    puts "Zbieranie metryk..."
    CollectMetricsJob.perform_now
    puts "✅ Gotowe!"
  end
  
  desc "Uruchom automatyczne zbieranie metryk co 5 minut"
  task auto_collect: :environment do
    puts "Uruchamiam automatyczne zbieranie metryk (co 5 minut)..."
    loop do
      CollectMetricsJob.perform_now
      puts "✅ Metryki zebrane o #{Time.current}"
      sleep 300 # 5 minut
    end
  end
end
