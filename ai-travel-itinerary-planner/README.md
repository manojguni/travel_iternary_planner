# AI-Driven Travel Itinerary Planner

AI-powered travel planning system that generates personalized itineraries using background jobs. Built with Ruby on Rails, Sidekiq, PostgreSQL, Redis, and Nuxt 3 TypeScript.

## Features
- JWT authentication (register, login)
- Create travel itineraries with destination, dates, and preferences
- Background itinerary generation via Sidekiq
- Google Maps API integration (configurable)
- Real-time status tracking
- RESTful API with Rails
- Modern Nuxt 3 TypeScript frontend
- Comprehensive RSpec test suite
- Dockerized stack (PostgreSQL, Redis, Rails, Nuxt)

## Tech Stack
- Backend: Ruby on Rails 7.1, Sidekiq, PostgreSQL, Redis
- Frontend: Nuxt 3, TypeScript, Tailwind CSS
- Auth: JWT (HS256)
- Background Jobs: Sidekiq with Redis
- External APIs: Google Maps API (optional)
- Containerization: Docker, docker-compose

## Getting Started

### Prerequisites
- Docker and Docker Compose installed
- Google Maps API key (optional, will use mock data if not provided)

### Setup
1. Copy environment template and edit values:
   ```bash
   cp .env.example .env
   ```
2. Build and start all services:
   ```bash
   docker compose up --build
   ```
3. Open the frontend at `http://localhost:3000` and API at `http://localhost:4000`.

### Local Development (without Docker)
- Backend:
  ```bash
  cd backend
  bundle install
  rails db:create db:migrate
  rails server -p 4000
  ```
- Sidekiq:
  ```bash
  cd backend
  bundle exec sidekiq
  ```
- Frontend:
  ```bash
  cd frontend
  npm install
  npm run dev
  ```

### Testing
```bash
cd backend
bundle exec rspec
```

### Environment Variables
See `.env.example` for all variables.

### API Endpoints
- `POST /api/v1/auth/register` - User registration
- `POST /api/v1/auth/login` - User login
- `GET /api/v1/itineraries` - List user itineraries
- `POST /api/v1/itineraries` - Create new itinerary
- `GET /api/v1/itineraries/:id` - Get itinerary details
- `PUT /api/v1/itineraries/:id` - Update itinerary
- `DELETE /api/v1/itineraries/:id` - Delete itinerary

### Background Job Processing
Itineraries are processed asynchronously using Sidekiq:
1. User creates itinerary → status: "pending"
2. Sidekiq job enqueued → status: "processing"
3. Google Maps API integration → status: "completed" or "failed"

## License
MIT
