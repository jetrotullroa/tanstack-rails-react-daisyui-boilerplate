module Api
  module V1
    class WelcomeController < BaseController
      def index
        render json: {
          message: "Rails API is working! 🚀",
          timestamp: Time.current,
          version: "v1"
        }
      end
    end
  end
end
