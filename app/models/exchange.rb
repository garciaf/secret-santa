class Exchange < ApplicationRecord
  has_many :participants, dependent: :destroy
  has_many :pairings, dependent: :destroy

  validates :name, presence: true
  validates :budget_min, presence: true, numericality: { greater_than: 0 }
  validates :budget_max, presence: true, numericality: { greater_than: 0 }
  validate :budget_max_greater_than_min

  def generate_pairings!
    return if participants.count < 2

    # Destroy existing pairings
    pairings.destroy_all

    # Shuffle participants
    shuffled = participants.to_a.shuffle

    # Create circular pairings (each person gives to the next)
    shuffled.each_with_index do |giver, index|
      receiver = shuffled[(index + 1) % shuffled.length]
      pairings.create!(giver: giver, receiver: receiver)
    end
  end

  private

  def budget_max_greater_than_min
    if budget_max.present? && budget_min.present? && budget_max < budget_min
      errors.add(:budget_max, "must be greater than or equal to minimum budget")
    end
  end
end
