require "test_helper"

module Account
  class PasswordsControllerTest < ActionDispatch::IntegrationTest
    setup do
      @user = users(:one)
      sign_in_as(@user)
    end

    test "update with valid current password" do
      patch account_password_path, params: {
        user: {
          current_password: "password",
          password: "newpassword",
          password_confirmation: "newpassword"
        }
      }

      assert_redirected_to edit_account_profile_path
      assert_equal "Password updated.", flash[:notice]
      assert @user.reload.authenticate("newpassword")
    end

    test "update with incorrect current password" do
      patch account_password_path, params: {
        user: {
          current_password: "wrong",
          password: "newpassword",
          password_confirmation: "newpassword"
        }
      }

      assert_redirected_to edit_account_profile_path
      assert_equal "Current password is incorrect.", flash[:alert]
      assert @user.reload.authenticate("password")
    end

    test "update with non matching passwords" do
      patch account_password_path, params: {
        user: {
          current_password: "password",
          password: "newpassword",
          password_confirmation: "different"
        }
      }

      assert_redirected_to edit_account_profile_path
      assert_match(/confirmation/i, flash[:alert])
      assert @user.reload.authenticate("password")
    end

    test "requires authentication" do
      sign_out

      patch account_password_path, params: {
        user: {
          current_password: "password",
          password: "newpassword",
          password_confirmation: "newpassword"
        }
      }

      assert_redirected_to new_session_path
    end
  end
end
