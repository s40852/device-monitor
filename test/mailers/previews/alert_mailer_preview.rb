# Preview all emails at http://localhost:3000/rails/mailers/alert_mailer
class AlertMailerPreview < ActionMailer::Preview
  # Preview this email at http://localhost:3000/rails/mailers/alert_mailer/alert_triggered
  def alert_triggered
    AlertMailer.alert_triggered
  end
end
