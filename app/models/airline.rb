class Airline < ApplicationRecord
  has_many :aircrafts
  has_many :flights

  validates :name, presence: true
  validates :code, presence: true
end
