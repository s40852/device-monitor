class DashboardController < ApplicationController
  def index
    @total_devices = Device.count
    @active_devices = Device.where(status: 'active').count
    @inactive_devices = Device.where(status: 'inactive').count
    
    # Obliczamy dostępność sieci
    if @total_devices > 0
      @network_uptime = ((@active_devices.to_f / @total_devices) * 100).round(1)
    else
      @network_uptime = 100.0
    end
    
    @recent_devices = Device.order(updated_at: :desc).limit(5)
  end

  def ping_device
    device = Device.find(params[:id])
    
    # Pingujemy synchronicznie
    result = system("ping -c 1 -W 1 #{device.ip_address} > /dev/null 2>&1")
    
    if result
      device.update(status: 'active')
      flash[:notice] = "Urządzenie #{device.name} jest online!"
    else
      device.update(status: 'inactive')
      flash[:alert] = "Urządzenie #{device.name} nie odpowiada."
    end
    
    # Przekierowujemy z powrotem na dashboard
    redirect_to root_path
  end
end
