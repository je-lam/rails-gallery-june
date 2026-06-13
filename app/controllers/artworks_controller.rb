class ArtworksController < ApplicationController
  allow_unauthenticated_access only: [ :index, :show ]

  def index
    @sort = Artwork.valid_sort?(params[:sort]) ? params[:sort] : "most_recent"
    @artist_query = params[:artist].to_s.strip
    @artworks = Artwork
      .includes(:artist, :favorites, :comments, exhibition_artworks: :exhibition, image_attachment: :blob)
      .by_artist_name(@artist_query)
      .sorted_by(@sort)
  end

  def show
    @artwork = Artwork.includes(:artist, comments: { user: :artist }, image_attachment: :blob).find(params[:id])
    @comment = Comment.new
  end
end
