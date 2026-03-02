class BoardingPass < ApplicationRecord
  belongs_to :ticket

  validate :ticket_must_have_seat_and_checked_in

  private

  def ticket_must_have_seat_and_checked_in
    unless ticket&.seat.present? && ticket.checked_in?
      errors.add(:base, "BoardingPass cannot exist unless ticket is checked in and seat is assigned")
    end
  end
end
