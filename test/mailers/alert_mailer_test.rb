require "test_helper"

class AlertMailerTest < ActionMailer::TestCase
  test "alert_triggered" do
    mail = AlertMailer.alert_triggered
    assert_equal "Alert triggered", mail.subject
    assert_equal [ "to@example.org" ], mail.to
    assert_equal [ "from@example.com" ], mail.from
    assert_match "Hi", mail.body.encoded
  end
end
