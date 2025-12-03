# Quadeal - Professional E-Commerce Platform

A full-stack e-commerce platform built with modern technologies, featuring a React/Next.js frontend, Node.js/Express backend, PostgreSQL database, and comprehensive admin panel.

## 🎯 Features

### Frontend
- ✅ Modern React components with Next.js
- ✅ Responsive Tailwind CSS design
- ✅ Product listing and filtering
- ✅ Shopping cart with state management (Zustand)
- ✅ User authentication
- ✅ Checkout process (3-step)
- ✅ Wishlist functionality
- ✅ Product search and recommendations
- ✅ Image carousel with Swiper
- ✅ Toast notifications
- ✅ Quadeal branding with custom logo

### Backend
- ✅ RESTful API with Express.js
- ✅ JWT authentication
- ✅ User management (register, login, profile)
- ✅ Product catalog with filtering
- ✅ Order management
- ✅ Payment processing ready
- ✅ Rate limiting and security (Helmet)
- ✅ CORS enabled
- ✅ Error handling and validation
- ✅ Admin panel endpoints with RBAC

### Admin Panel
- ✅ Admin login with JWT authentication
- ✅ Dashboard with key statistics
- ✅ Products management (view, edit, delete)
- ✅ Orders management with status updates
- ✅ Users management
- ✅ Admin settings and permissions
- ✅ Protected routes with admin middleware
- ✅ Pre-configured admin credentials

### Database
- ✅ PostgreSQL with pg-promise
- ✅ Comprehensive schema with relationships
- ✅ Indexes for performance optimization
- ✅ Sample data included

## 🛠️ Tech Stack

### Frontend
- **React** - UI library
- **Next.js** - React framework
- **Tailwind CSS** - Styling
- **Zustand** - State management
- **Axios** - HTTP client
- **React Icons** - Icon library
- **Swiper** - Carousel component

### Backend
- **Node.js** - Runtime
- **Express.js** - Web framework
- **PostgreSQL** - Database
- **JWT** - Authentication
- **Bcrypt** - Password hashing
- **Helmet** - Security middleware
- **Morgan** - Logging

## 📋 Prerequisites

- Node.js (v16+)
- npm or yarn
- PostgreSQL (v12+)
- Git

## 🚀 Installation & Setup

### 1. Clone Repository
```bash
git clone <repository-url>
cd site
```

### 2. Setup Database

#### Create PostgreSQL Database
```bash
createdb amazon_clone
```

#### Run Schema & Seed Data
```bash
cd database
psql amazon_clone < schema.sql
psql amazon_clone < seedData.sql
```

### 3. Setup Backend

```bash
cd backend

# Copy environment file
cp .env.example .env

# Install dependencies
npm install

# Configure .env file
# Update database credentials and other settings

# Run migrations
npm run migrate

# Start backend server
npm run dev
```

Backend will run on `http://localhost:5000`

### 4. Setup Frontend

```bash
cd frontend

# Install dependencies
npm install

# Start development server
npm run dev
```

Frontend will run on `http://localhost:3000`

## 🔐 Admin Panel Access

### Admin Credentials
```
Username: skspoka1
Password: skspokaadmin
Admin Emails:
  - roypapon103@gmail.com
  - samirkumarspondon786@gmail.com
```

### Access Admin Dashboard
1. Ensure both backend and frontend servers are running
2. Navigate to: `http://localhost:3000/admin/login`
3. Enter admin credentials (username and password)
4. Dashboard will show:
   - Total users, products, orders, and revenue
   - Recent order list
   - Management pages for products, orders, and users

### Admin Panel Features
- **Dashboard** - Overview of key statistics
- **Products Management** - View, edit, delete products
- **Orders Management** - Update order status
- **Users Management** - View all registered users
- **Settings** - View admin credentials and permissions

For detailed admin documentation, see [ADMIN_PANEL.md](./ADMIN_PANEL.md)

## 📁 Project Structure

```
site/
├── frontend/
│   ├── app/
│   │   ├── page.jsx (Home page)
│   │   ├── cart/page.jsx (Shopping cart)
│   │   ├── checkout/page.jsx (Checkout)
│   │   ├── admin/
│   │   │   ├── login/page.jsx (Admin login)
│   │   │   ├── page.jsx (Dashboard)
│   │   │   ├── products/page.jsx (Products management)
│   │   │   ├── orders/page.jsx (Orders management)
│   │   │   ├── users/page.jsx (Users management)
│   │   │   └── settings/page.jsx (Admin settings)
│   ├── components/
│   │   ├── Header.jsx
│   │   ├── Footer.jsx
│   │   ├── Hero.jsx
│   │   └── ProductCard.jsx
│   ├── lib/
│   │   ├── api.js (API calls)
│   │   └── store.js (Zustand stores)
│   └── styles/
│       └── globals.css
│
├── backend/
│   ├── controllers/
│   │   ├── UserController.js
│   │   ├── ProductController.js
│   │   ├── OrderController.js
│   │   ├── CartController.js
│   │   ├── ReviewController.js
│   │   ├── WishlistController.js
│   │   └── AdminController.js
│   ├── routes/
│   │   ├── authRoutes.js
│   │   ├── productRoutes.js
│   │   ├── orderRoutes.js
│   │   ├── cartRoutes.js
│   │   ├── reviewRoutes.js
│   │   ├── wishlistRoutes.js
│   │   └── adminRoutes.js
│   ├── middleware/
│   │   └── authenticate.js
│   ├── config/
│   │   ├── database.js
│   │   ├── jwt.js
│   │   └── admin.js (Admin configuration)
│   ├── migrations/
│   │   └── migrate.js
│   └── server.js
│
└── database/
    ├── schema.sql
    └── seedData.sql
```

## 🔐 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/profile` - Get user profile
- `PATCH /api/auth/profile` - Update profile

### Products
- `GET /api/products` - Get all products
- `GET /api/products/:id` - Get product details
- `GET /api/products/search?q=query` - Search products
- `GET /api/products/filter` - Filter products

### Orders
- `POST /api/orders` - Create order
- `GET /api/orders` - Get user orders
- `GET /api/orders/:id` - Get order details
- `DELETE /api/orders/:id` - Cancel order

## 🎨 Features Implemented

### Product Browsing
- Product listing with pagination
- Category filtering
- Price range filter
- Rating system
- Product search
- Featured deals section
- Best sellers section

### Shopping Experience
- Add to cart functionality
- Wishlist support
- Cart management (update quantities, remove items)
- Order summary with automatic calculations
- Responsive design for all devices

### User Management
- User registration and login
- JWT authentication
- Profile management
- Order history

### Advanced Features
- Real-time notifications (Toast messages)
- Image optimization with Next.js
- State management with Zustand
- API error handling
- Rate limiting
- Security headers with Helmet

## 🔧 Configuration

### Environment Variables (.env)

**Backend:**
```
PORT=5000
DB_HOST=localhost
DB_PORT=5432
DB_NAME=amazon_clone
DB_USER=postgres
DB_PASSWORD=your_password
JWT_SECRET=your_secret_key
STRIPE_SECRET_KEY=your_stripe_key
```

**Frontend:**
```
NEXT_PUBLIC_API_URL=http://localhost:5000
NEXT_PUBLIC_STRIPE_KEY=your_stripe_public_key
```

## 📊 Database Schema

### Tables
- **users** - User accounts
- **products** - Product catalog
- **orders** - Customer orders
- **order_items** - Items in orders
- **reviews** - Product reviews
- **cart_items** - Shopping cart
- **wishlist_items** - Wishlist
- **payments** - Payment records
- **categories** - Product categories

## 🔍 Sample Products Included

1. Premium Wireless Headphones - $79.99
2. Smart Watch Pro - $199.99
3. Premium Coffee Maker - $89.99
4. Yoga Mat Premium - $39.99
5. Designer Sneakers - $119.99
6. 4K Webcam - $149.99
7. Organic Skincare Set - $59.99
8. Portable Charger - $49.99

## 📱 Responsive Design

- Mobile-first approach
- Tablet and desktop optimized
- Flexible grid layouts
- Touch-friendly buttons
- Responsive navigation

## 🚀 Performance Optimization

- Image optimization
- Code splitting
- Database indexes
- API caching ready
- Lazy loading

## 🔒 Security Features

- Password hashing with bcrypt
- JWT token authentication
- CORS protection
- Helmet security headers
- Rate limiting
- Input validation

## 📝 Next Steps for Production

1. **Payment Integration**
   - Integrate Stripe or similar payment gateway
   - Handle payment webhooks

2. **Email Service**
   - Setup email notifications
   - Order confirmation emails

3. **Admin Panel**
   - Product management
   - Order management
   - User management

4. **Analytics**
   - Track user behavior
   - Sales analytics
   - Inventory tracking

5. **Deployment**
   - Frontend: Vercel or Netlify
   - Backend: Heroku, AWS, or DigitalOcean
   - Database: AWS RDS or ElephantSQL

6. **Testing**
   - Unit tests with Jest
   - Integration tests
   - End-to-end tests with Cypress

## 🤝 Contributing

1. Fork the repository
2. Create feature branch
3. Commit changes
4. Push to branch
5. Create Pull Request

## 📄 License

MIT License - feel free to use this project

## 📧 Support

For issues and questions, please create an issue in the repository.

---

**Built with ❤️ using React, Node.js, and PostgreSQL**
