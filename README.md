# TanStack Rails React Boilerplate

> A modern, production-ready full-stack boilerplate combining Rails 8, React 18, TanStack Router, and TanStack Query. Perfect for building scalable web applications with type-safe routing, powerful data synchronization, and beautiful UI components.

## ✨ Features

- 🚀 **Modern Stack** - Rails 8.1 + React 18 + TypeScript
- 🎯 **TanStack Router** - Type-safe, file-based routing with automatic code splitting
- 🔄 **TanStack Query** - Powerful async state management and data synchronization
- 🎨 **DaisyUI + Tailwind CSS** - Beautiful, customizable UI components
- ⚡ **Vite** - Lightning-fast HMR and optimized builds
- 🔐 **Authentication** - Devise + JWT with secure token management
- 📦 **Solid Stack** - Solid Queue, Solid Cache, Solid Cable for background jobs, caching, and WebSockets
- 🐳 **Docker Ready** - Kamal deployment configuration included
- 📱 **Responsive Design** - Mobile-first, works seamlessly on all devices
- 🛡️ **Security** - CORS, CSP, and security best practices built-in

## 🛠️ Tech Stack

### Backend
- **Ruby on Rails 8.1** - Latest Rails with modern defaults
- **PostgreSQL** - Robust, scalable database
- **Solid Queue** - Database-backed Active Job adapter
- **Solid Cache** - Database-backed Rails.cache
- **Solid Cable** - Database-backed Action Cable adapter
- **Devise + JWT** - Authentication with JSON Web Tokens
- **Kamal** - Zero-downtime deployments

### Frontend
- **React 18** - Modern UI library with concurrent features
- **TypeScript** - Type safety and better DX
- **Vite** - Next-generation frontend tooling
- **TanStack Router** - Type-safe file-based routing
- **TanStack Query** - Async state management
- **Tailwind CSS** - Utility-first CSS framework
- **DaisyUI** - Component library for Tailwind
- **Heroicons** - Beautiful hand-crafted SVG icons

## 🚀 Quick Start

### Prerequisites

- **Ruby** 3.4.5+ (see `.ruby-version`)
- **Node.js** 20+ (see `.node-version`)
- **PostgreSQL** 14+
- **Bundler** 2.5+

### Installation

```bash
# Clone the repository
git clone https://github.com/jetrotullroa/tanstack-rails-react.git
cd tanstack-rails-react

# Install Ruby dependencies
bundle install

# Install Node.js dependencies
npm install

# Setup database
bin/rails db:create
bin/rails db:migrate
bin/rails db:seed  # Optional: seed with sample data
```

### Running the App

```bash
# Start the development server (Rails + Vite)
bin/dev

# Or start Rails server only
bin/rails server

# Visit http://localhost:3000
```

The Vite dev server starts automatically with Rails via `vite_rails`!

### Development Commands

```bash
# Generate a new migration
bin/rails generate migration AddFieldToModel field:type

# Generate a new model
bin/rails generate model ModelName field:type

# Generate a new controller
bin/rails generate controller ControllerName action1 action2

# Run Rails console
bin/rails console

# Run database migrations
bin/rails db:migrate

# Rollback last migration
bin/rails db:rollback

# Reset database (drop, create, migrate, seed)
bin/rails db:reset

# Run tests
bin/rails test

# Run linters
bundle exec rubocop

# Auto-fix linting issues
bundle exec rubocop -a

# Check for security vulnerabilities
bundle exec brakeman
bundle exec bundler-audit
```

### Frontend Development

```bash
# Run Vite dev server standalone
npm run dev

# Build for production
npm run build

# Preview production build
npm run preview

# Generate TanStack Router routes
# Routes are auto-generated from files in app/frontend/routes/
```

## 📁 Project Structure

```
.
├── app/
│   ├── controllers/        # Rails API controllers
│   ├── models/            # Rails models
│   ├── frontend/          # React frontend
│   │   ├── components/    # React components
│   │   │   ├── common/    # Reusable UI components
│   │   │   └── layout/    # Layout components
│   │   ├── contexts/      # React contexts
│   │   ├── routes/        # TanStack Router routes (file-based)
│   │   ├── lib/          # Utilities and helpers
│   │   └── main.tsx      # Frontend entry point
│   └── views/            # Rails views (minimal, for React mount)
├── config/               # Rails configuration
│   ├── database.yml      # Database configuration
│   ├── routes.rb         # Rails routes
│   └── deploy.yml        # Kamal deployment config
├── db/                   # Database files
│   ├── migrate/          # Migrations
│   └── seeds.rb          # Seed data
├── public/               # Static assets
└── bin/                  # Executable scripts
```

## 🎨 Customization

### Styling

The boilerplate uses **DaisyUI** with a custom theme. Customize in `tailwind.config.js`:

```javascript
daisyui: {
  themes: [
    {
      tanstack: {
        "primary": "#18181b",
        "secondary": "#71717a",
        "accent": "#22c55e",
        // ... customize colors
      },
    },
  ],
}
```

### Routing

Add new routes by creating files in `app/frontend/routes/`:

```typescript
// app/frontend/routes/about.tsx
import { createFileRoute } from '@tanstack/react-router'

export const Route = createFileRoute('/about')({
  component: AboutComponent,
})

function AboutComponent() {
  return <div>About Page</div>
}
```

Routes are automatically generated and type-safe!

### API Endpoints

Create Rails controllers for API endpoints:

```bash
bin/rails generate controller Api::V1::Items index show create update destroy
```

Use TanStack Query to fetch data:

```typescript
import { useQuery } from '@tanstack/react-query'
import axios from 'axios'

function useItems() {
  return useQuery({
    queryKey: ['items'],
    queryFn: () => axios.get('/api/v1/items').then(res => res.data)
  })
}
```

## 📦 Deployment

### Kamal Deployment

This boilerplate is configured for deployment with **Kamal** (formerly MRSK).

1. **Configure your server** in `config/deploy.yml`
2. **Set up secrets** in `.kamal/secrets`
3. **Deploy**:

```bash
# First time setup
bin/kamal setup

# Deploy updates
bin/kamal deploy

# Other commands
bin/kamal app logs       # View logs
bin/kamal app console    # Rails console
bin/kamal app restart    # Restart app
```

### Environment Variables

Set these in `.kamal/secrets`:

```bash
RAILS_MASTER_KEY=your_master_key
TANSTACK_RAILS_REACT_DATABASE_PASSWORD=your_db_password
KAMAL_REGISTRY_PASSWORD=your_registry_password
```

## 🧪 Testing

```bash
# Run all tests
bin/rails test

# Run specific test file
bin/rails test test/models/user_test.rb

# Run with coverage
COVERAGE=true bin/rails test
```

## 📖 Documentation

- **[TanStack Router](https://tanstack.com/router)** - Routing documentation
- **[TanStack Query](https://tanstack.com/query)** - Data fetching documentation
- **[Rails Guides](https://guides.rubyonrails.org/)** - Rails documentation
- **[DaisyUI](https://daisyui.com/)** - Component documentation

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 👤 Author

**Jetro Tull Roa**
- GitHub: [@jetrotullroa](https://github.com/jetrotullroa)

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Built with [Ruby on Rails](https://rubyonrails.org/)
- Powered by [TanStack](https://tanstack.com/)
- Styled with [Tailwind CSS](https://tailwindcss.com/) and [DaisyUI](https://daisyui.com/)
- Deployed with [Kamal](https://kamal-deploy.org/)

---

**Happy coding! 🚀** If you find this boilerplate useful, please consider giving it a ⭐️ on GitHub!
