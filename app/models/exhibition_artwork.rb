class ExhibitionArtwork < ApplicationRecord
  belongs_to :exhibition
  belongs_to :artwork
  belongs_to :submitted_by, class_name: "User"

  enum :status, { pending: 0, approved: 1, rejected: 2 }

  validates :artwork_id, uniqueness: { scope: :exhibition_id }

  scope :pending_review, -> { pending }
end
