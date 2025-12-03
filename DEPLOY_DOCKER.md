# 🚀 Quadeal Platform - Docker Deployment Guide

## Overview
This guide provides multiple deployment options for the Quadeal e-commerce platform.

## Prerequisites
1. **Docker** (recommended for easy deployment) - [Download here](https://www.docker.com/products/docker-desktop)
2. **Node.js 18+** (for local development) - [Download here](https://nodejs.org/)
3. **Port Access**: Ports 3000 (frontend) and 5000 (backend) must be available

---

## Option 1: Docker Deployment (Recommended) ⭐

### Quick Start with Docker Compose

#### Create docker-compose.yml in project root:

```yaml
version: '3.8'

services:
  backend:
    build:
      context: ./backend
      dockerfile: Dockerfile
    ports:
      - "5000:5000"
    environment:
      NODE_ENV: production
      PORT: 5000
      DB_HOST: postgres
      DB_PORT: 5432
      DB_NAME: quadeal_db
      DB_USER: postgres
      DB_PASSWORD: quadeal_secure_pass
      JWT_SECRET: quadeal_jwt_secret_key_2025
      JWT_EXPIRE: 7d
    depends_on:
      - postgres
    networks:
      - quadeal_network
    restart: unless-stopped

  frontend:
    build:
      context: ./frontend
      dockerfile: Dockerfile
    ports:
      - "3000:3000"
    environment:
      NEXT_PUBLIC_API_URL: http://localhost:5000/api
      NODE_ENV: production
    depends_on:
      - backend
    networks:
      - quadeal_network
    restart: unless-stopped

  postgres:
    image: postgres:15-alpine
    environment:
      POSTGRES_DB: quadeal_db
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: quadeal_secure_pass
    volumes:
      - postgres_data:/var/lib/postgresql/data
    ports:
      - "5432:5432"
    networks:
      - quadeal_network
    restart: unless-stopped

volumes:
  postgres_data:

networks:
  quadeal_network:
    driver: bridge
```

#### Create backend/Dockerfile:

```dockerfile
FROM node:18-alpine

WORKDIR /app

COPY package*.json ./

RUN npm install --production

COPY . .

EXPOSE 5000

CMD ["node", "server.js"]
```

#### Create frontend/Dockerfile:

```dockerfile
FROM node:18-alpine AS builder

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . .

RUN npm run build

FROM node:18-alpine

WORKDIR /app

COPY package*.json ./

RUN npm install --production

COPY --from=builder /app/.next ./.next
COPY public ./public

EXPOSE 3000

CMD ["npm", "start"]
```

### Deploy with Docker:

```bash
# Navigate to project root
cd c:\Users\USER\Downloads\site

# Build and start all services
docker-compose up -d

# Check if services are running
docker-compose ps

# View logs
docker-compose logs -f backend
docker-compose logs -f frontend

# Access the application
# Frontend: http://localhost:3000
# Backend API: http://localhost:5000/api
```

---

## Option 2: Local Development Deployment

### Prerequisites
- Node.js 18+ installed
- npm or yarn

### Installation Steps

#### 1. Install Backend Dependencies

```bash
cd backend
npm install
```

#### 2. Create .env file for Backend

```env
NODE_ENV=production
PORT=5000
DB_HOST=localhost
DB_PORT=5432
DB_NAME=quadeal_db
DB_USER=postgres
DB_PASSWORD=quadeal_secure_pass
JWT_SECRET=quadeal_jwt_secret_key_2025
JWT_EXPIRE=7d
CORS_ORIGIN=http://localhost:3000
```

#### 3. Install Frontend Dependencies

```bash
cd frontend
npm install
```

#### 4. Create .env.local file for Frontend

```env
NEXT_PUBLIC_API_URL=http://localhost:5000/api
```

#### 5. Start Backend Server

```bash
cd backend
npm start
```

The backend will run on `http://localhost:5000`

#### 6. Start Frontend Server (in new terminal)

```bash
cd frontend
npm run dev
```

The frontend will run on `http://localhost:3000`

---

## Option 3: Production Cloud Deployment

### Heroku Deployment

#### 1. Install Heroku CLI
```bash
# Download from https://devcenter.heroku.com/articles/heroku-cli
```

#### 2. Deploy Backend

```bash
cd backend

# Login to Heroku
heroku login

# Create Heroku app
heroku create quadeal-backend

# Add PostgreSQL addon
heroku addons:create heroku-postgresql:hobby-dev

# Set environment variables
heroku config:set NODE_ENV=production
heroku config:set JWT_SECRET=quadeal_jwt_secret_key_2025
heroku config:set JWT_EXPIRE=7d

# Deploy
git push heroku main

# View logs
heroku logs --tail
```

#### 3. Deploy Frontend

```bash
cd frontend

# Create Heroku app
heroku create quadeal-frontend

# Set backend API URL
heroku config:set NEXT_PUBLIC_API_URL=https://quadeal-backend.herokuapp.com/api

# Deploy
git push heroku main
```

### AWS Deployment

#### Backend (EC2)
1. Launch EC2 instance (t2.micro or larger)
2. SSH into instance
3. Install Node.js
4. Clone repository
5. Install dependencies
6. Create .env file
7. Start with PM2:
```bash
npm install -g pm2
pm2 start server.js --name "quadeal-backend"
pm2 startup
pm2 save
```

#### Frontend (CloudFront + S3 or EC2)
1. Build Next.js
2. Deploy to S3 + CloudFront, or
3. Deploy to EC2 with PM2

### DigitalOcean Deployment

```bash
# Create Droplet (1GB RAM, Ubuntu 22.04)
# SSH into droplet

# Install Node.js
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs

# Clone and setup
git clone <your-repo>
cd quadeal

# Backend
cd backend
npm install
npm start &

# Frontend
cd frontend
npm install
npm run build
npm start &
```

---

## Option 4: Vercel Deployment (Recommended for Frontend)

### Deploy Frontend to Vercel

```bash
cd frontend

# Install Vercel CLI
npm install -g vercel

# Deploy
vercel

# Set environment variables
vercel env add NEXT_PUBLIC_API_URL

# Redeploy
vercel --prod
```

---

## Login Credentials

**Admin Panel Access:**
- **URL**: `http://localhost:3000/admin/login`
- **Username**: `skspoka1`
- **Password**: `skspokaadmin`

---

## API Endpoints

### Base URL
- Local: `http://localhost:5000/api`
- Production: Your deployed backend URL

### Available Endpoints
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - User login
- `GET /api/products` - List all products
- `GET /api/discounts` - List discounts
- `GET /api/customers` - List customers (admin)
- And many more...

See `API.md` for complete endpoint documentation.

---

## Troubleshooting

### Port Already in Use
```bash
# Kill process on port 3000
npx kill-port 3000

# Kill process on port 5000
npx kill-port 5000
```

### Database Connection Failed
- Ensure PostgreSQL is running
- Check `.env` file credentials
- Verify database exists

### Frontend Can't Connect to Backend
- Check CORS settings in backend
- Verify backend is running
- Check `NEXT_PUBLIC_API_URL` environment variable

### Docker Issues
```bash
# Remove all containers and volumes
docker-compose down -v

# Rebuild
docker-compose up -d --build
```

---

## Performance Optimization

### Frontend
- Enable compression
- Optimize images
- Lazy load components
- Cache static assets

### Backend
- Use connection pooling
- Implement caching (Redis)
- Optimize database queries
- Add rate limiting

---

## Security Considerations

1. **Environment Variables**: Never commit `.env` files
2. **HTTPS**: Use HTTPS in production
3. **CORS**: Configure properly
4. **JWT Secrets**: Use strong, unique secrets
5. **Database**: Use strong passwords
6. **Dependencies**: Keep npm packages updated

---

## Monitoring & Maintenance

### Docker
```bash
# View resource usage
docker stats

# Update images
docker pull postgres:15-alpine
docker-compose up -d --build
```

### Log Files
```bash
# Backend logs
docker-compose logs backend

# Frontend logs
docker-compose logs frontend
```

---

## Support

For issues or questions:
1. Check API.md for endpoint details
2. Review ADMIN_PANEL.md for admin features
3. Check project README.md

---

**Version**: 1.0.0  
**Last Updated**: December 3, 2025  
**Status**: Ready for Production ✅
