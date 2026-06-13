class Comment < ApplicationRecord
  belongs_to :user
  belongs_to :artwork

  validates :body, presence: true
end
