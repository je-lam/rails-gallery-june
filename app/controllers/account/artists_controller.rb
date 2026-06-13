module Account
  class ArtistsController < BaseController
    before_action :set_artist, only: [ :update ]

    def show
      redirect_to edit_account_profile_path
    end

    def new
      redirect_to edit_account_profile_path
    end

    def edit
      redirect_to edit_account_profile_path
    end

    def create
      @artist = current_user.build_artist(artist_params)
      if @artist.save
        redirect_to edit_account_profile_path, notice: "Artist profile created."
      else
        redirect_to edit_account_profile_path, alert: @artist.errors.full_messages.to_sentence
      end
    end

    def update
      @artist ||= current_user.build_artist
      if @artist.update(artist_params)
        redirect_to edit_account_profile_path, notice: "Artist profile updated."
      else
        redirect_to edit_account_profile_path, alert: @artist.errors.full_messages.to_sentence
      end
    end

    private

    def set_artist
      @artist = current_user.artist
    end

    def artist_params
      params.require(:artist).permit(:name, :bio)
    end
  end
end
