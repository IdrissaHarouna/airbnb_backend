class User < ApplicationRecord
  has_many :listings, dependent: :destroy, foreign_key: :user_id
  has_many :reservations, dependent: :destroy

  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :phone_number, presence: true, format: { with: /\A0\d{9}\z/, message: "please enter a valid french number" }


end
