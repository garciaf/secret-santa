class PairingsController < ApplicationController
  before_action :set_pairing, only: [ :send_whatsapp_message, :mark_as_sent ]

  def send_whatsapp_message
    unless @pairing.giver.whatsapp_number.present?
      redirect_to @pairing.exchange, alert: "Cannot send message: #{@pairing.giver.name} has no WhatsApp number."
      return
    end

    config = WhatsappConfig.new

    # Generate messages in all languages
    @messages = {
      english: generate_message(@pairing, config, :en),
      french: generate_message(@pairing, config, :fr),
      german: generate_message(@pairing, config, :de)
    }

    @whatsapp_number = @pairing.giver.whatsapp_number
    @exchange = @pairing.exchange
  end

  def mark_as_sent
    @pairing.update(message_sent: true)
    redirect_to @pairing.exchange, notice: "Message marked as sent!"
  end

  private

  def set_pairing
    @pairing = Pairing.find(params[:id])
  end

  def generate_message(pairing, config, locale = :en)
    exchange = pairing.exchange
    receiver = pairing.receiver

    case locale
    when :fr
      generate_french_message(exchange, receiver, config)
    when :de
      generate_german_message(exchange, receiver, config)
    else
      generate_english_message(exchange, receiver, config)
    end
  end

  def generate_english_message(exchange, receiver, config)
    message = "🎄 Secret Santa Alert! 🎁\n\n"
    message += "From: #{config.default_sender_name}\n\n"
    message += "You're participating in: #{exchange.name}\n\n"
    message += "You need to get a gift for: #{receiver.name}\n\n"

    if receiver.gift_preferences.present?
      message += "Gift preferences: #{receiver.gift_preferences}\n\n"
    end

    message += "Budget: $#{exchange.budget_min} - $#{exchange.budget_max}\n\n"
    message += "Keep it secret! 🤫"

    message
  end

  def generate_french_message(exchange, receiver, config)
    message = "🎄 Alerte Père Noël Secret ! 🎁\n\n"
    message += "De : #{config.default_sender_name}\n\n"
    message += "Vous participez à : #{exchange.name}\n\n"
    message += "Vous devez offrir un cadeau à : #{receiver.name}\n\n"

    if receiver.gift_preferences.present?
      message += "Préférences de cadeau : #{receiver.gift_preferences}\n\n"
    end

    message += "Budget : #{exchange.budget_min}€ - #{exchange.budget_max}€\n\n"
    message += "Gardez le secret ! 🤫"

    message
  end

  def generate_german_message(exchange, receiver, config)
    message = "🎄 Wichteln Benachrichtigung! 🎁\n\n"
    message += "Von: #{config.default_sender_name}\n\n"
    message += "Du nimmst teil an: #{exchange.name}\n\n"
    message += "Du musst ein Geschenk kaufen für: #{receiver.name}\n\n"

    if receiver.gift_preferences.present?
      message += "Geschenkwünsche: #{receiver.gift_preferences}\n\n"
    end

    message += "Budget: #{exchange.budget_min}€ - #{exchange.budget_max}€\n\n"
    message += "Halt es geheim! 🤫"

    message
  end

  def generate_whatsapp_web_url(phone_number, message)
    # Remove any non-digit characters from phone number
    clean_number = phone_number.gsub(/\D/, "")
    encoded_message = ERB::Util.url_encode(message)
    "https://wa.me/#{clean_number}?text=#{encoded_message}"
  end

  def send_via_business_api(phone_number, message, config)
    # WhatsApp Business API implementation
    # This is a placeholder - you'll need to implement the actual API call
    require "net/http"
    require "json"

    uri = URI("#{config.api_url}/#{config.phone_number_id}/messages")
    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = true

    request = Net::HTTP::Post.new(uri.path)
    request["Authorization"] = "Bearer #{config.api_key}"
    request["Content-Type"] = "application/json"

    clean_number = phone_number.gsub(/\D/, "")
    request.body = {
      messaging_product: "whatsapp",
      to: clean_number,
      type: "text",
      text: { body: message }
    }.to_json

    response = http.request(request)
    Rails.logger.info "WhatsApp API Response: #{response.code} - #{response.body}"

    response
  rescue => e
    Rails.logger.error "WhatsApp API Error: #{e.message}"
    raise
  end
end
