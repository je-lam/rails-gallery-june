class ExhibitionSubmissionsController < ApplicationController
  before_action :set_exhibition
  before_action :require_artist!

  def create
    @artwork = current_user.artist.artworks.find(submission_params[:artwork_id])

    existing = ExhibitionArtwork.find_by(exhibition: @exhibition, artwork: @artwork)
    if existing&.approved? || existing&.pending?
      redirect_to @exhibition, alert: "This artwork is already submitted to this exhibition."
      return
    end

    if existing&.rejected?
      if existing.update(status: :pending, submitted_by: current_user)
        redirect_to @exhibition, notice: "Submission sent for review."
      else
        redirect_to @exhibition, alert: existing.errors.full_messages.to_sentence
      end
      return
    end

    @submission = ExhibitionArtwork.new(
      exhibition: @exhibition,
      artwork: @artwork,
      submitted_by: current_user,
      status: :pending
    )

    if @submission.save
      redirect_to @exhibition, notice: "Submission sent for review."
    else
      load_show_page
      render "exhibitions/show", status: :unprocessable_entity
    end
  end

  private

  def set_exhibition
    @exhibition = Exhibition.find(params[:exhibition_id])
  end

  def require_artist!
    return if current_user.artist

    redirect_to @exhibition, alert: "Create your artist profile first."
  end

  def submission_params
    params.require(:exhibition_artwork).permit(:artwork_id)
  end

  def load_show_page
    @artworks = @exhibition.approved_artworks.includes(:artist, image_attachment: :blob)
    @submission = @submission || ExhibitionArtwork.new(exhibition: @exhibition)
    @user_artworks = current_user.artist.artworks.order(:title)
    @existing_submissions = ExhibitionArtwork.where(
      exhibition: @exhibition,
      artwork: @user_artworks
    ).index_by(&:artwork_id)
  end
end
