class AnalyticsController < ApplicationController
  def index
    @devices = Device.all
    @metrics = Metric.all
    
    # Statystyki urządzeń według kategorii
    @devices_by_category = Device.group(:category).count
    
    # Statystyki statusu
    @devices_by_status = Device.group(:status).count
    
    # Top 5 urządzeń z największą liczbą metryk
    @top_devices = Device.left_joins(:metrics)
                         .select('devices.*, COUNT(metrics.id) as metrics_count')
                         .group('devices.id')
                         .order('metrics_count DESC')
                         .limit(5)
    
    # Aktywność w ostatnich 7 dniach
    logs = StatusLog.where('changed_at >= ?', 7.days.ago)
    @activity_last_7_days = logs.group_by { |log| log.changed_at.to_date }.transform_values(&:count)
    
    # Średnie wartości metryk
    @avg_metrics = Metric.joins(:metric_values)
                         .select('metrics.name, metrics.unit, AVG(metric_values.value) as avg_value')
                         .group('metrics.id, metrics.name, metrics.unit')

    # --- DANE SYSTEMOWE (Server Stats) ---
    @server_stats = {
      cpu: get_cpu_usage,
      ram: get_ram_usage,
      disk: get_disk_usage,
      uptime: get_uptime,
      ruby_version: RUBY_VERSION,
      rails_version: Rails.version
    }
  end

  private

  def get_cpu_usage
    # Prosty hack na Linuxa: load average z ostatnich 1 minuty
    if File.exist?('/proc/loadavg')
      load = File.read('/proc/loadavg').split.first.to_f
      # Zakładamy 4 rdzenie dla uproszczenia procentów (to przybliżenie)
      (load * 25).clamp(0, 100).round(1)
    else
      0 # Fallback dla Windowsa
    end
  end

  def get_ram_usage
    if File.exist?('/proc/meminfo')
      meminfo = File.read('/proc/meminfo')
      total = meminfo.match(/MemTotal:\s+(\d+)/)[1].to_f
      free = meminfo.match(/MemAvailable:\s+(\d+)/)[1].to_f
      used = total - free
      ((used / total) * 100).round(1)
    else
      0
    end
  end

  def get_disk_usage
    # Używamy df -h dla głównego katalogu
    `df -h / | tail -1 | awk '{print $5}'`.to_s.strip.gsub('%', '').to_f
  rescue
    0
  end

  def get_uptime
    if File.exist?('/proc/uptime')
      seconds = File.read('/proc/uptime').split.first.to_f
      days = (seconds / 86400).floor
      hours = ((seconds % 86400) / 3600).floor
      "#{days} dni, #{hours} godz."
    else
      "Nieznany"
    end
  end
end
