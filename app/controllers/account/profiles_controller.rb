module Account
  class ProfilesController < BaseController
    def edit
      @user = current_user
      @artist = current_user.artist || current_user.build_artist
      @artworks = @artist.artworks.includes(exhibition_artworks: :exhibition, image_attachment: :blob).order(created_at: :desc) if @artist.persisted?
    end

    def update
      @user = current_user
      @artist = current_user.artist || current_user.build_artist

      if @user.update(profile_params)
        redirect_to edit_account_profile_path, notice: "Profile updated."
      else
        @artworks = @artist.artworks.includes(exhibition_artworks: :exhibition, image_attachment: :blob).order(created_at: :desc) if @artist.persisted?
        render :edit, status: :unprocessable_entity
      end
    end

    private

    def profile_params
      params.require(:user).permit(:email_address, :avatar)
    end
  end
end
