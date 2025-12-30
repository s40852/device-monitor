class DevicesController < ApplicationController
  def index
    @devices = Device.all
    
    respond_to do |format|
      format.html
      format.json { render json: @devices.to_json(include: { metrics: { include: :metric_values } }) }
      format.csv { send_data generate_csv(@devices), filename: "devices-#{Date.today}.csv" }
    end
  end


  def show
    @device = Device.find(params[:id])
  end


  def new
    @device = Device.new
  end


  def create
    # Troche kombinacji z parametrami, zeby obsluzyc nowa kategorie "z palca"
    safe_params = device_params
    new_cat_name = safe_params.delete(:new_category_name)
    
    @device = Device.new(safe_params)
    
    if new_cat_name.present?
      category = Category.find_or_create_by(name: new_cat_name)
      @device.device_category = category
    end
    
    if @device.save
      redirect_to @device, notice: "Urządzenie zostało utworzone."
    else
      # Debugowanie bledow walidacji
      puts "BŁĄD ZAPISU URZĄDZENIA: #{@device.errors.full_messages.join(', ')}"
      render :new
    end
  end


  def edit
    @device = Device.find(params[:id])
  end


  def update
    @device = Device.find(params[:id])
    
    safe_params = device_params
    new_cat_name = safe_params.delete(:new_category_name)
    
    @device.assign_attributes(safe_params)
    
    if new_cat_name.present?
      category = Category.find_or_create_by(name: new_cat_name)
      @device.device_category = category
    end
    
    if @device.save
      redirect_to @device, notice: "Urządzenie zostało zaktualizowane."
    else
      puts "BŁĄD ZAPISU URZĄDZENIA: #{@device.errors.full_messages.join(', ')}"
      render :edit
    end
  end


  def destroy
    @device = Device.find(params[:id])
    @device.destroy
    redirect_to devices_path, notice: "Urządzenie zostało usunięte."
  end


  private

  def device_params
    # new_category_name nie jest w modelu, ale potrzebujemy go w kontrolerze
    params.require(:device).permit(:name, :status, :description, :ip_address, :location, :device_category_id, :ping_interval, :new_category_name, group_ids: [])
  end
  
  def generate_csv(devices)
    require 'csv'
    
    CSV.generate(headers: true) do |csv|
      csv << ['Nazwa', 'IP', 'Lokalizacja', 'Status', 'Opis', 'Utworzono']

      devices.each do |device|
        csv << [device.name, device.ip_address, device.location, device.status, device.description, device.created_at]
      end
    end
  end
end
