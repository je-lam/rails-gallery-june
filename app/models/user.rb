class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_one :artist, dependent: :destroy
  has_many :favorites, dependent: :destroy
  has_many :favorite_artworks, through: :favorites, source: :artwork
  has_many :comments, dependent: :destroy
  has_many :exhibition_artworks, foreign_key: :submitted_by_id, dependent: :destroy, inverse_of: :submitted_by

  has_one_attached :avatar

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  validates :email_address, presence: true, uniqueness: true

  def admin?
    admin
  end
end
