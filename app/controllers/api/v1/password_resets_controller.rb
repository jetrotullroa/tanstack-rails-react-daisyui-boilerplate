class Api::V1::PasswordResetsController < Api::BaseController
  # Check if email exists in database
  def check_email
    user = User.find_by(email: params[:email])
    
    if user
      render json: {
        message: 'Email found',
        exists: true
      }, status: :ok
    else
      render json: {
        message: 'Email not found',
        exists: false
      }, status: :not_found
    end
  end

  # Reset password without email verification (MVP only)
  def reset_password
    user = User.find_by(email: params[:email])
    
    unless user
      render json: {
        message: 'Email not found'
      }, status: :not_found
      return
    end

    # Update password directly (no email verification for MVP)
    if user.update(
      password: params[:password],
      password_confirmation: params[:password_confirmation]
    )
      render json: {
        message: 'Password reset successfully'
      }, status: :ok
    else
      render json: {
        message: 'Failed to reset password',
        errors: user.errors.full_messages
      }, status: :unprocessable_entity
    end
  end
end
