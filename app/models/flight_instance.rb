class FlightInstance < ApplicationRecord
  STATUSES = %w[
    scheduled
    boarding
    departed
    arrived
    delayed
    cancelled
  ].freeze

  belongs_to :flight
  belongs_to :aircraft

  has_many :gate_assignments
  has_many :check_in_assignments
  has_many :tickets

  validates :scheduled_departure_at, :scheduled_arrival_at, :status, presence: true
  validates :status, inclusion: { in: STATUSES }

  validate :arrival_after_departure
  validate :actual_times_not_earlier_than_scheduled

  private

  def arrival_after_departure
    return if scheduled_arrival_at.blank? || scheduled_departure_at.blank?
    if scheduled_arrival_at <= scheduled_departure_at
      errors.add(:scheduled_arrival_at, 'must be after scheduled_departure_at')
    end
  end

  def actual_times_not_earlier_than_scheduled
    if actual_departure_at.present? && actual_departure_at < scheduled_departure_at
      errors.add(:actual_departure_at, 'cannot be earlier than scheduled_departure_at')
    end
    if actual_arrival_at.present? && actual_arrival_at < scheduled_arrival_at
      errors.add(:actual_arrival_at, 'cannot be earlier than scheduled_arrival_at')
    end
  end
end
