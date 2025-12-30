class AlertsController < ApplicationController
  def index
    # Pobieramy wszystko co wybuchlo (triggered_at nie jest nil)
    # Sortujemy od najnowszych, zeby widziec co sie dzieje teraz
    all_triggered = Alert.includes(metric: :device).where.not(triggered_at: nil).order(triggered_at: :desc)
    
    # Dzielimy na to co trzeba naprawic i historie
    @active_alerts = all_triggered.where.not(status: 'resolved')
    
    # Limit 50 zeby nie zamulalo strony jak bedzie duzo historii
    @resolved_alerts = all_triggered.where(status: 'resolved').limit(50)
  end

  def new
    @metric = Metric.find(params[:metric_id])
    @alert = @metric.alerts.new
  end

  def create
    @metric = Metric.find(params[:metric_id])
    @alert = @metric.alerts.new(alert_params)
    @alert.status = 'active' # Domyslnie aktywny
    
    if @alert.save
      redirect_to device_path(@metric.device), notice: 'Alert utworzony'
    else
      # Cos poszlo nie tak z walidacja
      render :new
    end
  end
  
  # Klikniecie w "Rozwiaz"
  def resolve
    @alert = Alert.find(params[:id])
    
    # Po prostu zmieniamy status, nie usuwamy rekordu
    @alert.update(status: 'resolved')
    
    redirect_to alerts_path, notice: 'Uff, alert ogarnięty.'
  end

  def destroy
    @alert = Alert.find(params[:id])
    @alert.destroy
    redirect_to alerts_path, notice: 'Alert usunięty'
  end

  private

  def alert_params
    params.require(:alert).permit(:threshold, :alert_type)
  end
end
