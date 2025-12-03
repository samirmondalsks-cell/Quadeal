# API Documentation - Amazon Clone

## Base URL
```
http://localhost:5000/api
```

## Authentication
All protected endpoints require a JWT token in the Authorization header:
```
Authorization: Bearer <token>
```

---

## 🔐 Authentication Endpoints

### Register User
**POST** `/auth/register`

Register a new user account.

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "SecurePass123",
  "firstName": "John",
  "lastName": "Doe"
}
```

**Response:**
```json
{
  "message": "User registered successfully",
  "token": "eyJhbGciOiJIUzI1NiIs...",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "firstName": "John",
    "lastName": "Doe"
  }
}
```

**Status Codes:** 201 (Created), 400 (Bad Request), 500 (Error)

---

### Login User
**POST** `/auth/login`

Authenticate and get JWT token.

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "SecurePass123"
}
```

**Response:**
```json
{
  "message": "Login successful",
  "token": "eyJhbGciOiJIUzI1NiIs...",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "firstName": "John",
    "lastName": "Doe"
  }
}
```

---

### Get User Profile
**GET** `/auth/profile` *(Protected)*

Retrieve current user's profile information.

**Response:**
```json
{
  "id": 1,
  "email": "user@example.com",
  "first_name": "John",
  "last_name": "Doe",
  "phone": "+1234567890",
  "created_at": "2024-01-15T10:30:00Z"
}
```

---

### Update User Profile
**PATCH** `/auth/profile` *(Protected)*

Update user's profile information.

**Request Body:**
```json
{
  "firstName": "John",
  "lastName": "Smith",
  "phone": "+9876543210"
}
```

**Response:**
```json
{
  "message": "Profile updated",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "first_name": "John",
    "last_name": "Smith",
    "phone": "+9876543210"
  }
}
```

---

## 📦 Products Endpoints

### Get All Products
**GET** `/products`

Retrieve all products with pagination.

**Query Parameters:**
- `limit` (default: 50) - Number of products per page
- `offset` (default: 0) - Starting index
- `category` (optional) - Filter by category

**Response:**
```json
{
  "products": [
    {
      "id": 1,
      "name": "Premium Wireless Headphones",
      "price": 79.99,
      "original_price": 129.99,
      "category": "electronics",
      "image": "https://...",
      "rating": 4.5,
      "reviews_count": 234,
      "stock": 50
    }
  ],
  "total": 100,
  "page": 1
}
```

---

### Get Product by ID
**GET** `/products/:id`

Get detailed information about a specific product.

**Response:**
```json
{
  "id": 1,
  "name": "Premium Wireless Headphones",
  "description": "High-quality sound with noise cancellation",
  "price": 79.99,
  "original_price": 129.99,
  "category": "electronics",
  "image": "https://...",
  "rating": 4.5,
  "reviews_count": 234,
  "stock": 50,
  "reviews": [
    {
      "id": 1,
      "rating": 5,
      "comment": "Amazing quality!",
      "user_id": 2,
      "created_at": "2024-01-15T10:30:00Z"
    }
  ]
}
```

---

### Search Products
**GET** `/products/search`

Search products by name or description.

**Query Parameters:**
- `q` (required) - Search query

**Response:**
```json
[
  {
    "id": 1,
    "name": "Premium Wireless Headphones",
    "price": 79.99,
    "image": "https://...",
    "rating": 4.5
  }
]
```

---

### Filter Products
**GET** `/products/filter`

Filter products by criteria.

**Query Parameters:**
- `category` (optional) - Category name
- `minPrice` (default: 0) - Minimum price
- `maxPrice` (default: 1000000) - Maximum price
- `minRating` (default: 0) - Minimum rating

**Response:**
```json
[
  {
    "id": 1,
    "name": "Premium Wireless Headphones",
    "price": 79.99,
    "category": "electronics",
    "rating": 4.5,
    "stock": 50
  }
]
```

---

## 🛒 Cart Endpoints

### Get Cart
**GET** `/cart` *(Protected)*

Retrieve user's shopping cart.

**Response:**
```json
{
  "items": [
    {
      "id": 1,
      "user_id": 1,
      "product_id": 1,
      "quantity": 2,
      "price": 79.99,
      "name": "Premium Wireless Headphones",
      "image": "https://..."
    }
  ],
  "total": 159.98
}
```

---

### Add to Cart
**POST** `/cart` *(Protected)*

Add a product to shopping cart.

**Request Body:**
```json
{
  "productId": 1,
  "quantity": 2
}
```

**Response:**
```json
{
  "message": "Item added to cart",
  "item": {
    "id": 5,
    "user_id": 1,
    "product_id": 1,
    "quantity": 2,
    "added_at": "2024-01-15T10:30:00Z"
  }
}
```

---

### Update Cart Item Quantity
**PATCH** `/cart/:productId` *(Protected)*

Update quantity of item in cart.

**Request Body:**
```json
{
  "quantity": 3
}
```

**Response:**
```json
{
  "message": "Quantity updated"
}
```

---

### Remove from Cart
**DELETE** `/cart/:productId` *(Protected)*

Remove item from cart.

**Response:**
```json
{
  "message": "Item removed from cart"
}
```

---

### Clear Cart
**DELETE** `/cart` *(Protected)*

Remove all items from cart.

**Response:**
```json
{
  "message": "Cart cleared"
}
```

---

## 📋 Orders Endpoints

### Create Order
**POST** `/orders` *(Protected)*

Create a new order from cart items.

**Request Body:**
```json
{
  "items": [
    {
      "id": 1,
      "quantity": 2,
      "price": 79.99
    }
  ],
  "shippingAddress": {
    "firstName": "John",
    "lastName": "Doe",
    "address": "123 Main St",
    "city": "New York",
    "state": "NY",
    "zipCode": "10001"
  },
  "paymentMethod": "credit_card"
}
```

**Response:**
```json
{
  "message": "Order created",
  "order": {
    "id": 1,
    "user_id": 1,
    "total": 159.98,
    "status": "pending",
    "created_at": "2024-01-15T10:30:00Z"
  }
}
```

---

### Get User Orders
**GET** `/orders` *(Protected)*

Retrieve all orders for the current user.

**Response:**
```json
[
  {
    "id": 1,
    "user_id": 1,
    "total": 159.98,
    "status": "pending",
    "created_at": "2024-01-15T10:30:00Z"
  },
  {
    "id": 2,
    "user_id": 1,
    "total": 249.99,
    "status": "shipped",
    "created_at": "2024-01-14T15:20:00Z"
  }
]
```

---

### Get Order Details
**GET** `/orders/:id` *(Protected)*

Get detailed information about a specific order.

**Response:**
```json
{
  "id": 1,
  "user_id": 1,
  "total": 159.98,
  "status": "pending",
  "shipping_address": {
    "firstName": "John",
    "lastName": "Doe",
    "address": "123 Main St",
    "city": "New York"
  },
  "items": [
    {
      "id": 1,
      "order_id": 1,
      "product_id": 1,
      "quantity": 2,
      "price": 79.99,
      "name": "Premium Wireless Headphones"
    }
  ],
  "created_at": "2024-01-15T10:30:00Z"
}
```

---

### Cancel Order
**DELETE** `/orders/:id` *(Protected)*

Cancel a pending order.

**Response:**
```json
{
  "message": "Order cancelled",
  "order": {
    "id": 1,
    "status": "cancelled"
  }
}
```

---

## ⭐ Reviews Endpoints

### Add Review
**POST** `/reviews` *(Protected)*

Add a review for a purchased product.

**Request Body:**
```json
{
  "productId": 1,
  "rating": 5,
  "comment": "Amazing product! Highly recommended."
}
```

**Response:**
```json
{
  "message": "Review added",
  "review": {
    "id": 1,
    "product_id": 1,
    "user_id": 1,
    "rating": 5,
    "comment": "Amazing product!",
    "verified_purchase": true,
    "created_at": "2024-01-15T10:30:00Z"
  }
}
```

---

### Get Product Reviews
**GET** `/reviews/:productId`

Get all reviews for a product.

**Response:**
```json
[
  {
    "id": 1,
    "product_id": 1,
    "rating": 5,
    "comment": "Amazing product!",
    "first_name": "John",
    "last_name": "Doe",
    "verified_purchase": true,
    "created_at": "2024-01-15T10:30:00Z"
  }
]
```

---

## ❤️ Wishlist Endpoints

### Get Wishlist
**GET** `/wishlist` *(Protected)*

Retrieve user's wishlist.

**Response:**
```json
[
  {
    "id": 1,
    "name": "Premium Wireless Headphones",
    "price": 79.99,
    "image": "https://...",
    "rating": 4.5
  }
]
```

---

### Add to Wishlist
**POST** `/wishlist` *(Protected)*

Add product to wishlist.

**Request Body:**
```json
{
  "productId": 1
}
```

**Response:**
```json
{
  "message": "Added to wishlist"
}
```

---

### Remove from Wishlist
**DELETE** `/wishlist/:productId` *(Protected)*

Remove product from wishlist.

**Response:**
```json
{
  "message": "Removed from wishlist"
}
```

---

## Error Responses

All error responses follow this format:

```json
{
  "error": "Error message description"
}
```

**Common HTTP Status Codes:**
- 200 - Success
- 201 - Created
- 400 - Bad Request
- 401 - Unauthorized
- 404 - Not Found
- 500 - Internal Server Error

---

## Rate Limiting

- All endpoints have a rate limit of 100 requests per 15 minutes
- Rate limit headers are included in responses

---

## Testing with cURL

### Example: Register and Login
```bash
# Register
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "user@example.com",
    "password": "SecurePass123",
    "firstName": "John",
    "lastName": "Doe"
  }'

# Get token from response and use it
TOKEN="eyJhbGciOiJIUzI1NiIs..."

# Get profile
curl -X GET http://localhost:5000/api/auth/profile \
  -H "Authorization: Bearer $TOKEN"

# Add to cart
curl -X POST http://localhost:5000/api/cart \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "productId": 1,
    "quantity": 2
  }'
```

---

## Webhook Endpoints (Future)

These endpoints will be implemented for payment processing:
- `POST /payments/webhook` - Stripe webhook
- `POST /notifications/email` - Email notifications
