class Api::BaseController < ApplicationController
  # Skip CSRF verification for API requests (using JWT instead)
  skip_before_action :verify_authenticity_token
  
  # Respond to JSON by default
  respond_to :json
  
  # Handle common errors
  rescue_from ActiveRecord::RecordNotFound, with: :not_found
  rescue_from ActiveRecord::RecordInvalid, with: :unprocessable_entity
  rescue_from ActionController::ParameterMissing, with: :bad_request
  
  private
  
  def not_found(exception)
    render json: {
      message: 'Record not found',
      error: exception.message
    }, status: :not_found
  end
  
  def unprocessable_entity(exception)
    render json: {
      message: 'Validation failed',
      errors: exception.record.errors.full_messages
    }, status: :unprocessable_entity
  end
  
  def bad_request(exception)
    render json: {
      message: 'Bad request',
      error: exception.message
    }, status: :bad_request
  end
end
