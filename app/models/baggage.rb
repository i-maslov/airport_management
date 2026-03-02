class Baggage < ApplicationRecord
  belongs_to :ticket

  validates :tag_number, presence: true, uniqueness: true
  validates :weight_kg,
            numericality: {
              greater_than: 0,
              less_than_or_equal_to: 25
            }
end
