class Passenger < ApplicationRecord
  has_many :bookings, dependent: :destroy

  validates :first_name, :last_name, :document_number, presence: true
  validates :document_number, uniqueness: true
end
