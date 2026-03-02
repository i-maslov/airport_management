class CheckInAssignment < ApplicationRecord
  belongs_to :flight_instance
  belongs_to :check_in_counter

  validates :active_from, :active_to, presence: true

  validate :active_to_after_active_from
  validate :no_overlap

  private

  def active_to_after_active_from
    return if active_from.blank? || active_to.blank?

    if active_to <= active_from
      errors.add(:active_to, "must be later than #{active_from}")
    end
  end

  def no_overlap
    return if check_in_counter.nil? || active_from.nil? || active_to.nil?

    overlapping = CheckInAssignment
                    .where(check_in_counter_id: check_in_counter_id)
                    .where.not(id: id)
                    .where("active_from < ? AND active_to > ?", active_to, active_from)

    if overlapping.exists?
      errors.add(:base, 'Check-in counter is already assigned to another flight during this time')
    end
  end
end
