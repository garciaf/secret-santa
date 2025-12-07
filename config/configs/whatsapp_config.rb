class WhatsappConfig < Anyway::Config
  config_name :whatsapp

  # WhatsApp API method: 'web' (default, no API key needed) or 'business_api'
  attr_config :method, default: 'web'

  # WhatsApp Business API credentials (only needed if method is 'business_api')
  attr_config :api_key
  attr_config :api_url
  attr_config :phone_number_id

  # Message template settings
  attr_config :default_sender_name, default: 'Secret Santa Organizer'

  def using_web?
    method == 'web'
  end

  def using_business_api?
    method == 'business_api'
  end

  def configured_for_business_api?
    using_business_api? && api_key.present? && api_url.present? && phone_number_id.present?
  end
end
