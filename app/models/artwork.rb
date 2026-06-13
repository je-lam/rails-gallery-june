class Artwork < ApplicationRecord
  belongs_to :artist
  has_many :favorites, dependent: :destroy
  has_many :favorited_by, through: :favorites, source: :user
  has_many :comments, dependent: :destroy
  has_many :exhibition_artworks, dependent: :destroy
  has_many :exhibitions, through: :exhibition_artworks

  has_one_attached :image

  SORT_OPTIONS = {
    "most_recent" => "Most Recent",
    "most_favorites" => "Most Favorites",
    "most_comments" => "Most Comments"
  }.freeze

  scope :by_most_recent, -> { order(created_at: :desc) }
  scope :by_most_favorites, -> {
    left_joins(:favorites)
      .group("artworks.id")
      .order(Arel.sql("COUNT(favorites.id) DESC"), created_at: :desc)
  }
  scope :by_most_comments, -> {
    left_joins(:comments)
      .group("artworks.id")
      .order(Arel.sql("COUNT(comments.id) DESC"), created_at: :desc)
  }
  scope :by_artist_name, ->(name) {
    query = name.to_s.strip
    return all if query.blank?

    joins(:artist).where(
      "artists.name LIKE ?",
      "%#{ActiveRecord::Base.sanitize_sql_like(query)}%"
    )
  }

  validates :title, presence: true
  validate :image_must_be_attached, on: :create

  def favorited_by?(user)
    return false unless user

    favorites.exists?(user: user)
  end

  def approved_exhibitions
    exhibitions.merge(ExhibitionArtwork.approved)
  end

  def self.sorted_by(sort)
    case sort
    when "most_favorites" then by_most_favorites
    when "most_comments" then by_most_comments
    else by_most_recent
    end
  end

  def self.valid_sort?(sort)
    SORT_OPTIONS.key?(sort)
  end

  private

  def image_must_be_attached
    errors.add(:image, "must be attached") unless image.attached?
  end
end
