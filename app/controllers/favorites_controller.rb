class FavoritesController < ApplicationController
  def create
    @artwork = Artwork.find(params[:artwork_id])
    current_user.favorites.find_or_create_by!(artwork: @artwork)

    respond_to do |format|
      format.html { redirect_to @artwork, notice: "Added to favorites." }
      format.turbo_stream
    end
  end

  def destroy
    @artwork = Artwork.find(params[:artwork_id])
    current_user.favorites.find_by(artwork: @artwork)&.destroy

    respond_to do |format|
      format.html { redirect_to @artwork, notice: "Removed from favorites." }
      format.turbo_stream
    end
  end
end
