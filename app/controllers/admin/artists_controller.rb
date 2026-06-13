module Admin
  class ArtistsController < BaseController
    before_action :set_artist, only: [ :show, :edit, :update, :destroy ]

    def index
      @artists = Artist.includes(:user).order(:name)
    end

    def show
    end

    def new
      @artist = Artist.new
    end

    def create
      @artist = Artist.new(artist_params)
      if @artist.save
        redirect_to admin_artist_path(@artist), notice: "Artist created."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @artist.update(artist_params)
        redirect_to admin_artist_path(@artist), notice: "Artist updated."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @artist.destroy
      redirect_to admin_artists_path, notice: "Artist deleted."
    end

    private

    def set_artist
      @artist = Artist.find(params[:id])
    end

    def artist_params
      params.require(:artist).permit(:name, :bio, :user_id)
    end
  end
end
