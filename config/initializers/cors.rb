# CORS configuration
# Only needed in development because Vite dev server runs on a different port (5173)
# In production, Rails serves both frontend and API from the same domain (no CORS needed)

if Rails.env.development?
  Rails.application.config.middleware.insert_before 0, Rack::Cors do
    allow do
      origins 'localhost:5173', '127.0.0.1:5173'

      resource '*',
        headers: :any,
        expose: ['Authorization'],
        methods: [:get, :post, :put, :patch, :delete, :options, :head],
        credentials: true
    end
  end
end
