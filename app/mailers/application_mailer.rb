class ApplicationMailer < ActionMailer::Base
  default from: ENV.fetch("SMTP_FROM_EMAIL") { ENV["SMTP_USERNAME"] }
  layout "mailer"
end
