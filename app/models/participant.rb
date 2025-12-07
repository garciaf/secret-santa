class Participant < ApplicationRecord
  belongs_to :exchange
  has_many :given_pairings, class_name: 'Pairing', foreign_key: 'giver_id', dependent: :destroy
  has_many :received_pairings, class_name: 'Pairing', foreign_key: 'receiver_id', dependent: :destroy

  validates :name, presence: true
  validates :whatsapp_number, format: { with: /\A\+?[1-9]\d{1,14}\z/, message: "must be a valid phone number" }, allow_blank: true

  def receiver
    given_pairings.first&.receiver
  end

  def giver
    received_pairings.first&.giver
  end
end
