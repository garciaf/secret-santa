module PairingsHelper
  def generate_message_for_pairing(pairing, locale = :en)
    exchange = pairing.exchange
    receiver = pairing.receiver
    config = WhatsappConfig.new

    case locale
    when :fr
      generate_french_message(exchange, receiver, config)
    when :de
      generate_german_message(exchange, receiver, config)
    else
      generate_english_message(exchange, receiver, config)
    end
  end

  private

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
end
