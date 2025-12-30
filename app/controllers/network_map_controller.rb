class NetworkMapController < ApplicationController
  def index
    # Pobieramy urzadzenia razem z kategoriami, zeby nie robic N+1 zapytan
    devices = Device.includes(:device_category).all
    
    # Mapujemy dane do formatu JSON, ktory zrozumie nasz JavaScript
    @devices_json = devices.map do |device|
      {
        id: device.id,
        name: device.name,
        status: device.status,
        ip_address: device.ip_address,
        # Pobieramy kolor z kategorii lub domyslny szary
        color: device.device_category&.color || '#6c757d',
        category_name: device.device_category&.name || 'Inne'
      }
    end.to_json
  end
end
