class Api::V1::SessionsController < Devise::SessionsController
  # Note: Devise controllers don't inherit from Api::BaseController
  # but we still need to skip CSRF for API endpoints
  respond_to :json
  skip_before_action :verify_authenticity_token
  
  # Skip the require_no_authentication check for API - we're using JWT, not sessions
  skip_before_action :require_no_authentication, only: [:create]
  prepend_before_action :skip_session_check, only: [:create]

  def create
    # Clear any existing session before attempting login
    reset_session
    
    # Manually authenticate the user
    self.resource = warden.authenticate!(auth_options)
    
    # Sign in the user (this triggers JWT dispatch)
    sign_in(resource_name, resource)
    
    respond_with resource, location: after_sign_in_path_for(resource)
  end

  def destroy
    # Properly sign out the user and clear the session
    sign_out(resource_name) if Devise.sign_out_all_scopes
    reset_session
    respond_to_on_destroy
  end

  private

  def skip_session_check
    # Don't store in session, but allow JWT dispatch
    request.env["devise.skip_trackable"] = true
  end

  def respond_with(resource, _opts = {})
    if resource.persisted?
      render json: {
        message: 'Logged in successfully.',
        user: {
          id: resource.id,
          email: resource.email,
          role: resource.role
        }
      }, status: :ok
    else
      render json: {
        message: 'Invalid email or password.'
      }, status: :unauthorized
    end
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
