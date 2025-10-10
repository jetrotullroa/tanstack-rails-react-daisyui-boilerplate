class Api::V1::CurrentUserController < Api::BaseController
  before_action :authenticate_user!

  def index
    render json: {
      user: {
        id: current_user.id,
        email: current_user.email,
        role: current_user.role
      }
    }, status: :ok
  end
end
