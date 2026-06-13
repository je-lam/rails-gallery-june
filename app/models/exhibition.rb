class Exhibition < ApplicationRecord
  has_many :exhibition_artworks, dependent: :destroy
  has_many :artworks, through: :exhibition_artworks

  validates :title, presence: true

  def approved_artworks
    artworks.merge(ExhibitionArtwork.approved)
  end
end
