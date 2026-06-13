class ExhibitionsController < ApplicationController
  allow_unauthenticated_access only: [ :index, :show ]

  def index
    @exhibitions = Exhibition.order(starts_on: :desc)
  end

  def show
    @exhibition = Exhibition.find(params[:id])
    @artworks = @exhibition.approved_artworks.includes(:artist, image_attachment: :blob)
    load_submission_data if authenticated? && current_user.artist
  end

  private

  def load_submission_data
    @submission = ExhibitionArtwork.new(exhibition: @exhibition)
    @user_artworks = current_user.artist.artworks.order(:title)
    @existing_submissions = ExhibitionArtwork.where(
      exhibition: @exhibition,
      artwork: @user_artworks
    ).index_by(&:artwork_id)
  end
end
