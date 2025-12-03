# Quadeal Admin Panel Documentation

## Overview
The Quadeal Admin Panel is a comprehensive management interface for administering the e-commerce platform. It provides tools for managing products, orders, users, and viewing analytics.

## Admin Login Credentials

```
Username: skspoka1
Password: skspokaadmin
Admin Emails: 
  - roypapon103@gmail.com
  - samirkumarspondon786@gmail.com
```

## Features

### 1. Dashboard
- **Overview Statistics**
  - Total Users
  - Total Products
  - Total Orders
  - Total Revenue

- **Recent Orders**
  - View last 10 orders
  - Order status and amounts
  - Quick order status

### 2. Products Management
- View all products
- Edit product details
- Delete products
- Add new products (button available)
- Product details: name, category, price, stock, rating

### 3. Orders Management
- View all orders
- Update order status
- Filter by status (Pending, Processing, Shipped, Delivered, Cancelled)
- View customer email and order total
- Track order creation date

### 4. Users Management
- View all registered users
- User information: ID, name, email, join date
- Total user count

### 5. Admin Settings
- View admin credentials
- View admin email addresses
- View admin permissions
- System information and status

## File Structure

### Backend
```
backend/
├── config/
│   └── admin.js              # Admin configuration and credentials
├── controllers/
│   └── AdminController.js    # Admin business logic
└── routes/
    └── adminRoutes.js        # Admin API routes
```

### Frontend
```
frontend/app/admin/
├── layout.jsx                # Admin layout with sidebar
├── login/
│   └── page.jsx              # Admin login page
├── page.jsx                  # Dashboard
├── products/
│   └── page.jsx              # Products management
├── orders/
│   └── page.jsx              # Orders management
├── users/
│   └── page.jsx              # Users management
└── settings/
    └── page.jsx              # Admin settings
```

## API Endpoints

### Admin Authentication
```
POST /api/admin/login
Request:
{
  "username": "skspoka1",
  "password": "skspokaadmin"
}

Response:
{
  "message": "Admin login successful",
  "token": "jwt_token_here",
  "admin": {
    "username": "skspoka1",
    "emails": ["roypapon103@gmail.com", "samirkumarspondon786@gmail.com"],
    "role": "super_admin",
    "permissions": [...]
  }
}
```

### Dashboard Statistics
```
GET /api/admin/dashboard
Headers: Authorization: Bearer {token}

Response:
{
  "stats": {
    "totalUsers": 10,
    "totalProducts": 50,
    "totalOrders": 100,
    "totalRevenue": 5000.00
  },
  "recentOrders": [...]
}
```

### Users Management
```
GET /api/admin/users
Headers: Authorization: Bearer {token}

Response: Array of user objects with id, email, first_name, last_name, created_at
```

### Products Management
```
GET /api/admin/products
Headers: Authorization: Bearer {token}

Response: Array of product objects with all product details
```

### Orders Management
```
GET /api/admin/orders
Headers: Authorization: Bearer {token}

Response: Array of order objects with user email and status
```

### Update Order Status
```
PUT /api/admin/orders/:orderId/status
Headers: Authorization: Bearer {token}
Request:
{
  "status": "shipped"
}

Response: Updated order object
```

### Delete Product
```
DELETE /api/admin/products/:productId
Headers: Authorization: Bearer {token}

Response: { "message": "Product deleted" }
```

## How to Access Admin Panel

1. **Start the Backend Server**
   ```bash
   cd backend
   npm install
   npm start
   ```
   The API will run on `http://localhost:5000`

2. **Start the Frontend**
   ```bash
   cd frontend
   npm install
   npm run dev
   ```
   The frontend will run on `http://localhost:3000`

3. **Access Admin Login**
   Navigate to: `http://localhost:3000/admin/login`

4. **Login with Credentials**
   - Username: `skspoka1`
   - Password: `skspokaadmin`

5. **Access Dashboard**
   After successful login, you'll be redirected to: `http://localhost:3000/admin`

## Admin Panel Navigation

- **Sidebar Menu** (Left Side)
  - Dashboard
  - Products
  - Orders
  - Users
  - Settings

- **Header** (Top Right)
  - Admin username display
  - Logout button
  - Collapse/Expand sidebar

## Security Features

- JWT Token-based authentication
- Admin credentials stored in `backend/config/admin.js`
- Protected routes requiring valid JWT token
- Role-based access control (RBAC) framework
- Session storage with localStorage

## Branding

The admin panel uses the Quadeal branding with the custom gradient logo:
- **Q** - Teal (#14b8a6)
- **u** - Blue (#2563eb)
- **a** - Teal (#14d4a5)
- **d** - Blue (#2563eb)
- **e** - Teal (#14b8a6)
- **a** - Amber (#f59e0b)
- **l** - Green (#16a34a)

## Troubleshooting

### Admin Login Not Working
1. Ensure backend server is running on port 5000
2. Check that credentials are correct: username `skspoka1`, password `skspokaadmin`
3. Verify JWT configuration in `backend/config/jwt.js`

### Dashboard Not Loading
1. Check if admin token is valid
2. Verify backend is accessible
3. Check browser console for errors
4. Ensure database connection is active

### API Requests Failing
1. Check CORS configuration in `backend/server.js`
2. Verify API routes are registered in `backend/routes/adminRoutes.js`
3. Ensure authorization token is properly sent in request headers

## Future Enhancements

- Product edit/create form with image upload
- Advanced order filtering and search
- User account management
- Analytics and reporting dashboard
- Admin activity logs
- Email notification system
- Admin profile edit functionality
- Multi-admin support with different roles
- Two-factor authentication (2FA)

## Contact

Admin Emails for notifications:
- roypapon103@gmail.com
- samirkumarspondon786@gmail.com
