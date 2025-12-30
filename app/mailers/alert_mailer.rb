class AlertMailer < ApplicationMailer
  def alert_triggered(alert, email)
    @alert = alert
    @device = alert.metric.device
    @metric = alert.metric
    
    mail(
      to: email,
      subject: "⚠️ Alert: #{@device.name} - #{@metric.name}"
    )
  end
end
