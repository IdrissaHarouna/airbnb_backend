class Listing < ApplicationRecord
  belongs_to :user
  belongs_to :city
  has_many :reservations, dependent: :destroy

  validates :available_beds, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :price, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :description, presence: true, length: { minimum: 140 }
  validates :welcome_message, presence: true

  def overlaping_reservation?(start_date, end_date)
    reservations.where("start_date < ? AND end_date > ?", end_date, start_date).exists?
  end
end
