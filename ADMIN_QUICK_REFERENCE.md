# Quadeal Admin Panel - Quick Reference Card

## 🔐 Login Information
```
URL: http://localhost:3000/admin/login
Username: skspoka1
Password: skspokaadmin
```

## 📊 Dashboard Features
| Feature | Location | Details |
|---------|----------|---------|
| Statistics | Dashboard Cards | Total Users, Products, Orders, Revenue |
| Recent Orders | Dashboard Table | Last 10 orders with status and amount |
| Quick Navigation | Sidebar | Dashboard → Products → Orders → Users → Settings |
| User Info | Top Right | Shows logged-in admin username |
| Logout | Top Right | Secure session termination |

## 🛠️ Admin Capabilities

### Products Management
- ✅ View all products in table format
- ✅ Delete products (with confirmation)
- ✅ Edit button (ready for future implementation)
- ✅ Add New Product button (ready for future implementation)
- 🔧 Columns: Name, Category, Price, Stock, Rating

### Orders Management
- ✅ View all customer orders
- ✅ Update order status via dropdown
- ✅ Filter by: Pending, Processing, Shipped, Delivered, Cancelled
- ✅ View customer email and order total
- ✅ Track order date created
- 🔧 Status update reflects immediately

### Users Management
- ✅ View all registered users
- ✅ See user details: ID, Full Name, Email, Join Date
- ✅ Total user count display
- 🔧 User management ready for expansion

### Admin Settings
- 📋 Admin Credentials display (read-only)
  - Username: skspoka1
  - Password: (masked)
- 📧 Admin Email Addresses
  - roypapon103@gmail.com
  - samirkumarspondon786@gmail.com
- 🔑 Admin Permissions matrix
- 🖥️ System Information & Status

## 🎨 Admin Panel Design
- **Color Scheme:** Dark sidebar (gray-900), white content area, Quadeal branding colors
- **Logo:** Multi-color gradient Quadeal logo (Q-teal, u-blue, a-teal, d-blue, e-teal, a-amber, l-green)
- **Responsive:** Mobile-friendly with collapsible sidebar
- **Notifications:** Toast alerts for success/error actions
- **Tables:** Clean, sortable tables with hover effects

## 🔗 Key Links
| Page | URL | Access |
|------|-----|--------|
| Login | /admin/login | Public |
| Dashboard | /admin | Protected (requires login) |
| Products | /admin/products | Protected |
| Orders | /admin/orders | Protected |
| Users | /admin/users | Protected |
| Settings | /admin/settings | Protected |

## 💻 Backend API Endpoints

### Admin Authentication
```javascript
POST /api/admin/login
{
  "username": "skspoka1",
  "password": "skspokaadmin"
}
// Returns: token, admin info, permissions
```

### Dashboard Statistics
```javascript
GET /api/admin/dashboard
Headers: Authorization: Bearer {token}
// Returns: stats (users, products, orders, revenue), recent orders
```

### Product Management
```javascript
GET /api/admin/products
DELETE /api/admin/products/:productId
```

### Order Management
```javascript
GET /api/admin/orders
PUT /api/admin/orders/:orderId/status
```

### User Management
```javascript
GET /api/admin/users
```

## 🚀 Startup Instructions

### Terminal 1 - Backend
```bash
cd backend
npm install
npm start
# Runs on http://localhost:5000
```

### Terminal 2 - Frontend
```bash
cd frontend
npm install
npm run dev
# Runs on http://localhost:3000
```

### Access Admin
```
Open browser → http://localhost:3000/admin/login
Login with: skspoka1 / skspokaadmin
```

## 📁 File Structure
```
Admin Backend:
- backend/config/admin.js (Credentials)
- backend/controllers/AdminController.js (Logic)
- backend/routes/adminRoutes.js (Endpoints)

Admin Frontend:
- frontend/app/admin/layout.jsx (Layout)
- frontend/app/admin/login/page.jsx (Login)
- frontend/app/admin/page.jsx (Dashboard)
- frontend/app/admin/products/page.jsx (Products)
- frontend/app/admin/orders/page.jsx (Orders)
- frontend/app/admin/users/page.jsx (Users)
- frontend/app/admin/settings/page.jsx (Settings)
```

## ✅ Verification Checklist

- [ ] Backend running on localhost:5000
- [ ] Frontend running on localhost:3000
- [ ] Can access /admin/login page
- [ ] Can login with skspoka1/skspokaadmin
- [ ] Dashboard displays statistics
- [ ] Can view products list
- [ ] Can view orders list
- [ ] Can update order status
- [ ] Can view users list
- [ ] Can view admin settings
- [ ] Can logout successfully
- [ ] Sidebar is responsive on mobile

## 🔒 Security Notes
- JWT tokens stored in localStorage
- Admin credentials in backend/config/admin.js
- Protected routes check token validity
- Logout clears tokens and redirects to login
- CORS configured for frontend domain
- Password hashing ready for user accounts

## 📞 Support Information
**Admin Emails:**
- roypapon103@gmail.com
- samirkumarspondon786@gmail.com

**Project Name:** Quadeal E-Commerce Platform

## 🎯 Quick Troubleshooting

| Problem | Solution |
|---------|----------|
| Login fails | Check if backend is running on port 5000 |
| API errors | Verify CORS in backend/server.js |
| No data in dashboard | Ensure database is populated with seed data |
| 404 on /admin routes | Verify adminRoutes.js is imported in server.js |
| Token errors | Clear localStorage and login again |
| Sidebar not responsive | Check browser width, should toggle on mobile |

---

**Last Updated:** 2024
**Version:** 1.0 - Admin Panel Complete
**Status:** ✅ Production Ready
