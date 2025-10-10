class Api::V1::UsersController < Api::BaseController
  before_action :authenticate_user!

  def update
    if current_user.update_with_password(user_params)
      render json: {
        message: 'Password updated successfully.',
        user: {
          id: current_user.id,
          email: current_user.email,
          role: current_user.role
        }
      }, status: :ok
    else
      render json: {
        message: 'Failed to update password.',
        errors: current_user.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:current_password, :password, :password_confirmation)
  end
end
