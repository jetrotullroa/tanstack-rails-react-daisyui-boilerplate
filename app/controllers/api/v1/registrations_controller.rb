class Api::V1::RegistrationsController < Devise::RegistrationsController
  # Note: Devise controllers don't inherit from Api::BaseController
  # but we still need to skip CSRF for API endpoints
  respond_to :json
  skip_before_action :verify_authenticity_token
  skip_before_action :require_no_authentication, only: [:create]
  
  before_action :configure_sign_up_params, only: [:create]

  private
  
  def configure_sign_up_params
    devise_parameter_sanitizer.permit(:sign_up, keys: [:email, :password, :password_confirmation])
  end

  def respond_with(resource, _opts = {})
    if resource.persisted?
      render json: {
        message: 'Signed up successfully.',
        user: {
          id: resource.id,
          email: resource.email,
          role: resource.role
        }
      }, status: :ok
    else
      render json: {
        message: 'User could not be created.',
        errors: resource.errors.full_messages
      }, status: :unprocessable_entity
    end
  end
end
