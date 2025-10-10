# Quick Start Guide

## Installation

```bash
# Install dependencies
bundle install
npm install

# Setup database
bin/rails db:create
bin/rails db:migrate
```

## Run Development Server

```bash
bin/rails server
```

Visit **http://localhost:3000**

That's it! Vite dev server starts automatically.

## What You Get

- ✅ Rails API on port 3000
- ✅ React SPA with TanStack Router & Query
- ✅ DaisyUI + Tailwind CSS styling
- ✅ Hot Module Replacement (HMR)
- ✅ TypeScript support
- ✅ Auto-generated routes

## Test the API

The welcome API endpoint is already set up:

```bash
curl http://localhost:3000/api/v1/welcome
```

Response:
```json
{
  "message": "Rails API is working! 🚀",
  "timestamp": "2025-10-09T13:10:00.000Z",
  "version": "v1"
}
```

## Project Structure

```
app/
├── controllers/api/v1/      # Your API endpoints
├── frontend/                # Your React app
│   ├── routes/              # Add routes here
│   └── main.tsx             # App entry
└── views/home/              # Rails serves React
```

## Next Steps

1. **Add a new route**: Create `app/frontend/routes/about.tsx`
2. **Add an API endpoint**: Create controller in `app/controllers/api/v1/`
3. **Style with DaisyUI**: Use components from https://daisyui.com/
4. **Fetch data**: Use TanStack Query hooks

## Deploy to Production

```bash
# Update config/deploy.yml with your server details
bin/kamal setup    # First time
bin/kamal deploy   # Subsequent deploys
```

## Need Help?

- **Setup details**: See `SETUP.md`
- **Architecture**: See `ARCHITECTURE.md`
- **Project rules**: See `PROJECT_RULES.md` (gitignored, local only)
