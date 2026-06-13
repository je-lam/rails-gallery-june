module Admin
  class ArtworksController < BaseController
    before_action :set_artwork, only: [ :show, :edit, :update, :destroy ]

    def index
      @artworks = Artwork.includes(:artist, image_attachment: :blob).order(created_at: :desc)
    end

    def show
    end

    def new
      @artwork = Artwork.new
      @artists = Artist.order(:name)
    end

    def create
      @artwork = Artwork.new(artwork_params)
      @artists = Artist.order(:name)
      if @artwork.save
        redirect_to admin_artwork_path(@artwork), notice: "Artwork created."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      @artists = Artist.order(:name)
    end

    def update
      @artists = Artist.order(:name)
      if @artwork.update(artwork_params)
        redirect_to admin_artwork_path(@artwork), notice: "Artwork updated."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @artwork.destroy
      redirect_back fallback_location: admin_artworks_path, notice: "Artwork deleted."
    end

    private

    def set_artwork
      @artwork = Artwork.find(params[:id])
    end

    def artwork_params
      params.require(:artwork).permit(:title, :description, :artist_id, :image)
    end
  end
end
