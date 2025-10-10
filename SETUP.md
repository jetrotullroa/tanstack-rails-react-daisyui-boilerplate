# TanStack Rails React Setup Guide

## Architecture Overview

This is a Rails monolith boilerplate with a modern frontend stack:
- **Backend**: Ruby on Rails API + serving frontend (port 3000)
- **Frontend**: Vite + React with TanStack Router & Query
- **Styling**: DaisyUI + Tailwind CSS
- **Data Fetching**: TanStack Query
- **Build Tool**: Vite (integrated via vite_rails gem)

## Prerequisites

- Ruby 3.x (check `.ruby-version`)
- Node.js 20+ (check `.node-version`)
- PostgreSQL (or your preferred database)

## Installation

### 1. Install Ruby Dependencies

```bash
bundle install
```

### 2. Install Node.js Dependencies

```bash
npm install
# or
yarn install
# or
pnpm install
```

### 3. Setup Database

```bash
bin/rails db:create
bin/rails db:migrate
```

## Running the Application

### Development Mode

The vite_rails gem automatically starts Vite dev server alongside Rails:

```bash
bin/dev
# Rails runs on http://localhost:3000
# Vite dev server runs on http://localhost:5173 (proxied by Rails)
```

Or run Rails directly:
```bash
bin/rails server
# Vite will auto-start in the background
```

### Production Mode

In production, Vite assets are pre-built and served by Rails:

```bash
npm run build
bin/rails server -e production
```

## Development Workflow

### Adding New Routes

1. Create a new file in `app/frontend/routes/`
2. TanStack Router will auto-generate the route tree
3. Use TanStack Query for data fetching

Example:
```tsx
// app/frontend/routes/about.tsx
import { createFileRoute } from '@tanstack/react-router'

export const Route = createFileRoute('/about')({
  component: AboutComponent,
})

function AboutComponent() {
  return <div>About Page</div>
}
```

### Adding New API Endpoints

1. Create controller in `app/controllers/api/v1/`
2. Add route in `config/routes.rb`
3. Fetch from frontend using TanStack Query

Example:
```ruby
# app/controllers/api/v1/posts_controller.rb
module Api
  module V1
    class PostsController < BaseController
      def index
        posts = Post.all
        render json: posts
      end
    end
  end
end
```

```ruby
# config/routes.rb
namespace :api do
  namespace :v1 do
    resources :posts, only: [:index, :show, :create, :update, :destroy]
  end
end
```

### Using DaisyUI Components

DaisyUI is pre-configured. Use components directly:

```tsx
<button className="btn btn-primary">Click Me</button>
<div className="card bg-base-100 shadow-xl">
  <div className="card-body">
    <h2 className="card-title">Card Title</h2>
    <p>Card content</p>
  </div>
</div>
```

## Project Structure

```
tanstack-rails-react/
├── app/
│   ├── controllers/
│   │   ├── api/v1/          # API endpoints
│   │   └── home_controller.rb # Serves React SPA
│   ├── frontend/            # React + Vite app
│   │   ├── routes/          # TanStack Router file-based routing
│   │   ├── main.tsx         # App entry point
│   │   ├── app.css          # Global styles (Tailwind)
│   │   └── routeTree.gen.ts # Auto-generated (gitignored)
│   ├── models/              # Rails models
│   └── views/
│       └── home/index.html.erb # HTML shell for React
├── config/
│   ├── routes.rb            # Rails routes
│   └── vite.json            # Vite Rails config
├── public/
│   └── vite/                # Built assets (production)
├── vite.config.ts           # Vite configuration
├── tailwind.config.js       # Tailwind + DaisyUI config
└── package.json             # Node dependencies
```

## Testing

### Backend Tests
```bash
bin/rails test
# or with RSpec
bundle exec rspec
```

### Frontend Tests
```bash
npm test
```

## Deployment with Kamal

### Prerequisites
1. Update `config/deploy.yml` with your server IP and registry details
2. Set up DigitalOcean Container Registry
3. Configure `.kamal/secrets` with required credentials

### Deploy Steps

The Dockerfile is already configured to:
1. Install Node.js 20
2. Install npm dependencies
3. Build Vite assets (`npm run build`)
4. Precompile Rails assets
5. Serve everything from a single container

Deploy with:
```bash
# First time setup
bin/kamal setup

# Subsequent deploys
bin/kamal deploy
```

### Important Notes for Kamal Deployment

- **Vite builds during Docker build**: Frontend assets are compiled in the Docker image
- **Single container**: Both Rails and frontend assets served from one container
- **No separate frontend server needed**: Vite assets are pre-built and served by Rails
- **Asset path**: Built assets go to `public/vite/` and are served by Rails/Thruster

## Troubleshooting

### Port Already in Use
If port 3000 or 3001 is in use:
```bash
# Kill process on port 3000
lsof -ti:3000 | xargs kill -9

# Kill process on port 3001
lsof -ti:3001 | xargs kill -9
```

### Module Not Found Errors
Run:
```bash
npm install
```

### Database Issues
```bash
bin/rails db:reset
```
