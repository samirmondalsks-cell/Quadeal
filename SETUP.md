# Setup Guide - Amazon Clone E-Commerce Platform

## Quick Start (5 minutes)

### Prerequisites Check
```bash
# Check Node.js version (should be v16+)
node --version

# Check PostgreSQL
psql --version
```

## Step 1: Database Setup

### Create PostgreSQL Database
```bash
# Login to PostgreSQL
psql -U postgres

# Create database
CREATE DATABASE amazon_clone;
CREATE USER amazon_user WITH PASSWORD 'secure_password';
ALTER ROLE amazon_user SET client_encoding TO 'utf8';
ALTER ROLE amazon_user SET default_transaction_isolation TO 'read committed';
ALTER ROLE amazon_user SET default_transaction_deferrable TO on;
ALTER ROLE amazon_user SET default_transaction_read_committed TO on;
GRANT ALL PRIVILEGES ON DATABASE amazon_clone TO amazon_user;
\q
```

### Initialize Database Schema
```bash
cd database

# Apply schema
psql -U amazon_user -d amazon_clone -f schema.sql

# Seed sample data
psql -U amazon_user -d amazon_clone -f seedData.sql
```

## Step 2: Backend Setup

```bash
cd backend

# 1. Copy environment file
cp .env.example .env

# 2. Edit .env with your settings
# Update these values:
# DB_HOST=localhost
# DB_PORT=5432
# DB_NAME=amazon_clone
# DB_USER=amazon_user
# DB_PASSWORD=secure_password
# JWT_SECRET=your_random_secret_key_here

# 3. Install dependencies
npm install

# 4. Start backend server
npm run dev
```

Backend runs on: http://localhost:5000

### API Health Check
```bash
curl http://localhost:5000/api/health
```

## Step 3: Frontend Setup

```bash
cd frontend

# 1. Install dependencies
npm install

# 2. Start development server
npm run dev
```

Frontend runs on: http://localhost:3000

## Step 4: Testing the Application

### Test User Registration
```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "Test@123",
    "firstName": "John",
    "lastName": "Doe"
  }'
```

### Test Product Listing
```bash
curl http://localhost:5000/api/products
```

### Test Search
```bash
curl "http://localhost:5000/api/products/search?q=headphones"
```

## Environment Configuration

### Backend .env
```
PORT=5000
NODE_ENV=development

# Database
DB_HOST=localhost
DB_PORT=5432
DB_NAME=amazon_clone
DB_USER=amazon_user
DB_PASSWORD=your_password

# JWT
JWT_SECRET=your_super_secret_key_12345
JWT_EXPIRE=7d

# Frontend
FRONTEND_URL=http://localhost:3000

# Payment (Optional)
STRIPE_SECRET_KEY=sk_test_xxxx
STRIPE_PUBLIC_KEY=pk_test_xxxx
```

### Frontend .env.local
```
NEXT_PUBLIC_API_URL=http://localhost:5000
NEXT_PUBLIC_STRIPE_KEY=pk_test_xxxx
```

## Troubleshooting

### Database Connection Error
```bash
# Test connection
psql -U amazon_user -d amazon_clone -c "SELECT 1"

# Check if PostgreSQL is running
# Windows: net start postgresql-x64-XX
# Mac: brew services start postgresql
# Linux: sudo systemctl start postgresql
```

### Port Already in Use
```bash
# Kill process on port 5000 (backend)
lsof -ti:5000 | xargs kill -9

# Kill process on port 3000 (frontend)
lsof -ti:3000 | xargs kill -9
```

### Module Not Found
```bash
# Clear node_modules and reinstall
rm -rf node_modules package-lock.json
npm install
```

### Database Schema Errors
```bash
# Reset database (WARNING: deletes all data)
psql -U amazon_user -d amazon_clone -f database/schema.sql
psql -U amazon_user -d amazon_clone -f database/seedData.sql
```

## Development Workflow

### Terminal 1: Backend
```bash
cd backend
npm run dev
# Runs on http://localhost:5000
```

### Terminal 2: Frontend
```bash
cd frontend
npm run dev
# Runs on http://localhost:3000
```

### Terminal 3: Database Monitor (Optional)
```bash
psql -U amazon_user -d amazon_clone
\watch 5  -- Monitor queries every 5 seconds
```

## API Endpoints Reference

### Authentication
- `POST /api/auth/register`
- `POST /api/auth/login`
- `GET /api/auth/profile` (Protected)
- `PATCH /api/auth/profile` (Protected)

### Products
- `GET /api/products`
- `GET /api/products/:id`
- `GET /api/products/search?q=query`
- `GET /api/products/filter?category=electronics&minPrice=0&maxPrice=1000`

### Cart (Protected)
- `GET /api/cart`
- `POST /api/cart` - Add item
- `PATCH /api/cart/:productId` - Update quantity
- `DELETE /api/cart/:productId` - Remove item

### Orders (Protected)
- `POST /api/orders` - Create order
- `GET /api/orders` - Get all orders
- `GET /api/orders/:id` - Get order details
- `DELETE /api/orders/:id` - Cancel order

### Reviews (Protected)
- `POST /api/reviews` - Add review
- `GET /api/reviews/:productId` - Get reviews

### Wishlist (Protected)
- `GET /api/wishlist` - Get wishlist
- `POST /api/wishlist` - Add item
- `DELETE /api/wishlist/:productId` - Remove item

## Performance Tips

1. **Database**
   - Indexes are already created
   - Monitor slow queries

2. **Frontend**
   - Use `npm run build` to create optimized production build
   - Enable caching headers

3. **Backend**
   - Add caching for product listings
   - Implement pagination
   - Use connection pooling

## Next Steps

1. **Testing**: Add unit and integration tests
2. **Admin Panel**: Create admin dashboard
3. **Payment Gateway**: Integrate Stripe/PayPal
4. **Email Service**: Setup email notifications
5. **Deployment**: Deploy to production

## Production Checklist

- [ ] Update all environment variables
- [ ] Set JWT_SECRET to strong random value
- [ ] Enable HTTPS
- [ ] Setup email notifications
- [ ] Configure payment gateway
- [ ] Setup database backups
- [ ] Enable rate limiting
- [ ] Setup monitoring and logging
- [ ] Configure CDN for images
- [ ] Setup error tracking (Sentry)

## Support

For issues, check the main README.md or create an issue in the repository.
