class Pairing < ApplicationRecord
  belongs_to :exchange
  belongs_to :giver, class_name: "Participant"
  belongs_to :receiver, class_name: "Participant"

  validates :giver_id, uniqueness: { scope: :exchange_id }
  validate :cannot_gift_to_self

  private

  def cannot_gift_to_self
    if giver_id == receiver_id
      errors.add(:receiver, "cannot be the same as giver")
    end
  end
end
