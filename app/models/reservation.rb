class Reservation < ApplicationRecord
  belongs_to :user
  belongs_to :listing

  validates :start_date, :end_date, presence: true
  validate :end_date_after_start_date
  validate :no_overlap

  def duration
    (end_date.to_date - start_date.to_date).to_i
  end

  private

  def end_date_after_start_date
    return if end_date.blank? || start_date.blank?
    errors.add(:end_date, "must be after start date") if end_date <= start_date
  end

  def no_overlap
    return if start_date.blank? || end_date.blank?
    if listing.overlaping_reservation?(start_date, end_date)
      errors.add(:base, "This listing is already booked for the selected dates")
    end
  end
end
