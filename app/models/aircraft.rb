class Aircraft < ApplicationRecord
  belongs_to :airline

  has_many :seats, dependent: :destroy
  has_many :flight_instances, dependent: :nullify

  validates :model, :registration_number, presence: true
  validates :registration_number, uniqueness: true
end
