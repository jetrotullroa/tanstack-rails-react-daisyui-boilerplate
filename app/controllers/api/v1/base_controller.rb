module Api
  module V1
    class BaseController < ApplicationController
      # Skip CSRF for API endpoints (you may want to use token auth instead)
      skip_forgery_protection
    end
  end
end
