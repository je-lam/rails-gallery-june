module Account
  class PasswordsController < BaseController
    def update
      @user = current_user

      unless @user.authenticate(password_params[:current_password].to_s)
        redirect_to edit_account_profile_path, alert: "Current password is incorrect."
        return
      end

      if @user.update(password_params.except(:current_password))
        redirect_to edit_account_profile_path, notice: "Password updated."
      else
        redirect_to edit_account_profile_path, alert: @user.errors.full_messages.to_sentence
      end
    end

    private

    def password_params
      params.require(:user).permit(:current_password, :password, :password_confirmation)
    end
  end
end
