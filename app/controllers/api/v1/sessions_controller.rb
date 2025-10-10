class Api::V1::SessionsController < Devise::SessionsController
  # Note: Devise controllers don't inherit from Api::BaseController
  # but we still need to skip CSRF for API endpoints
  respond_to :json
  skip_before_action :verify_authenticity_token
  skip_before_action :require_no_authentication, only: [:create]

  private

  def respond_with(resource, _opts = {})
    render json: {
      message: 'Logged in successfully.',
      user: {
        id: resource.id,
        email: resource.email,
        role: resource.role
      }
    }, status: :ok
  end

  def respond_to_on_destroy
    if current_user
      render json: {
        message: 'Logged out successfully.'
      }, status: :ok
    else
      render json: {
        message: 'No active session.'
      }, status: :unauthorized
    end
  end
end
