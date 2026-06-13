module Account
  class ArtworksController < BaseController
    before_action :require_artist!
    before_action :set_artwork, only: [ :show, :edit, :update, :destroy ]

    def index
      redirect_to edit_account_profile_path
    end

    def show
    end

    def new
      @artwork = current_user.artist.artworks.build
    end

    def create
      @artwork = current_user.artist.artworks.build(artwork_params)
      if @artwork.save
        redirect_to artwork_path(@artwork), notice: "Artwork created."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @artwork.update(artwork_params)
        redirect_to edit_account_profile_path, notice: "Artwork updated."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @artwork.destroy
      redirect_to destroy_redirect_path, notice: "Artwork deleted."
    end

    private

    def require_artist!
      return if current_user.artist

      redirect_to edit_account_profile_path, alert: "Create your artist profile first."
    end

    def set_artwork
      @artwork = current_user.artist.artworks.find(params[:id])
    end

    def artwork_params
      params.require(:artwork).permit(:title, :description, :image)
    end

    def destroy_redirect_path
      params[:return_to] == "home" ? root_path : edit_account_profile_path
    end
  end
end
