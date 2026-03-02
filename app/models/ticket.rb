class Ticket < ApplicationRecord
  belongs_to :booking
  belongs_to :flight_instance
  belongs_to :seat

  has_one :boarding_pass, dependent: :destroy
  has_many :baggages, dependent: :destroy

  validates :seat_id, uniqueness: { scope: :flight_instance_id, message: "is already taken for this flight" }

  def check_in!
    raise "Ticket is already checked in" if checked_in?

    update!(checked_in: true)
  end
end
