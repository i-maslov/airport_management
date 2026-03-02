class Booking < ApplicationRecord
  belongs_to :passenger

  has_many :tickets, dependent: :destroy

  validates :pnr, presence: true, uniqueness: true
end
