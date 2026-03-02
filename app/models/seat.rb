class Seat < ApplicationRecord
  CABIN_CLASSES = %w[economy business first].freeze

  belongs_to :aircraft
  has_one :ticket

  validates :seat_number, presence: true, uniqueness: { scope: :aircraft_id }
  validates :cabin_class, presence: true, inclusion: { in: CABIN_CLASSES }
end
