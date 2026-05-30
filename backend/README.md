# 🚀 CraneConnect Backend API

Node.js + Express.js REST API server for the CraneConnect marketplace platform.

## 📋 Tech Stack

- **Runtime:** Node.js 18+
- **Framework:** Express.js 4.x
- **Database:** PostgreSQL 13+
- **Cache:** Redis
- **Auth:** JWT + Firebase Auth (OTP)
- **Image Upload:** Cloudinary
- **Validation:** Zod
- **Testing:** Jest + Supertest

## 🚀 Quick Start

### 1. Install Dependencies
```bash
npm install
```

### 2. Environment Setup
```bash
cp .env.example .env
```
Configure the `.env` file with your credentials.

### 3. Database Setup
```bash
# Create PostgreSQL database
createdb craneconnect_bd

# Run migrations
npm run migrate

# Seed initial data (optional)
npm run seed
```

### 4. Start Development Server
```bash
npm run dev
```
Server will start at `http://localhost:3000`

## 📁 Project Structure

```
src/
├── config/              # Configuration files
│   ├── database.js      # PostgreSQL connection pool
│   ├── redis.js         # Redis client setup
│   ├── cloudinary.js    # Cloudinary config
│   └── firebase.js      # Firebase Admin SDK
│
├── middleware/          # Express middleware
│   ├── auth.js          # JWT authentication
│   ├── roleCheck.js     # Role-based access control
│   ├── validate.js      # Request validation
│   ├── rateLimiter.js   # Rate limiting
│   └── errorHandler.js  # Global error handler
│
├── modules/            # Feature modules
│   ├── auth/           # Authentication
│   ├── users/          # User management
│   ├── cranes/         # Crane listings
│   ├── bookings/       # Booking management
│   ├── notifications/  # Push notifications
│   └── admin/          # Admin operations
│
├── utils/              # Utility functions
│   ├── otp.util.js     # OTP generation
│   ├── jwt.util.js     # JWT operations
│   ├── pagination.js   # Pagination helpers
│   └── geoSearch.js    # PostGIS queries
│
└── app.js             # Express app initialization

migrations/            # Database migrations
seeds/                # Seed data
tests/                # Test suites
```

## 🔌 API Endpoints

### Authentication
- `POST /api/v1/auth/send-otp` - Send OTP to phone
- `POST /api/v1/auth/verify-otp` - Verify OTP & get JWT token
- `PUT /api/v1/auth/profile/setup` - Complete profile setup

### Cranes
- `GET /api/v1/cranes` - List all cranes with filters
- `GET /api/v1/cranes/nearby` - Get nearby cranes (geolocation)
- `GET /api/v1/cranes/:id` - Get crane details
- `POST /api/v1/cranes` - Create new crane listing
- `PUT /api/v1/cranes/:id` - Update crane
- `PATCH /api/v1/cranes/:id/availability` - Toggle availability
- `DELETE /api/v1/cranes/:id` - Delete crane

### Bookings
- `POST /api/v1/bookings` - Create booking request
- `GET /api/v1/bookings/my` - Get my bookings
- `GET /api/v1/bookings/requests` - Get booking requests (owner)
- `PATCH /api/v1/bookings/:id/status` - Accept/reject booking
- `GET /api/v1/bookings/:id` - Get booking details

### Admin
- `GET /api/v1/admin/stats` - Platform statistics
- `GET /api/v1/admin/cranes/pending` - Pending crane approvals
- `PATCH /api/v1/admin/cranes/:id/approve` - Approve crane
- `PATCH /api/v1/admin/owners/:id/verify` - Verify owner

*See [API Documentation](../docs/API.md) for complete endpoint reference.*

## 🔐 Environment Variables

```env
# Server
NODE_ENV=development
PORT=3000
API_URL=http://localhost:3000

# Database
DB_HOST=localhost
DB_PORT=5432
DB_NAME=craneconnect_bd
DB_USER=postgres
DB_PASSWORD=your_password

# Redis
REDIS_URL=redis://localhost:6379

# JWT
JWT_SECRET=your_jwt_secret_key_min_32_chars_long
JWT_EXPIRE=7d

# Firebase
FIREBASE_API_KEY=your_firebase_key
FIREBASE_PROJECT_ID=your_project_id
FIREBASE_PRIVATE_KEY=your_private_key

# Cloudinary
CLOUDINARY_CLOUD_NAME=your_cloud_name
CLOUDINARY_API_KEY=your_api_key
CLOUDINARY_API_SECRET=your_api_secret

# SMS Provider (SSL Wireless BD)
SSL_WIRELESS_API_TOKEN=your_token
SSL_WIRELESS_SENDER_ID=CraneConnect

# Google Maps
GOOGLE_MAPS_API_KEY=your_maps_key
```

## 🧪 Testing

### Run All Tests
```bash
npm test
```

### Run Unit Tests
```bash
npm test tests/unit
```

### Run Integration Tests
```bash
npm run test:integration
```

### Watch Mode
```bash
npm run test:watch
```

## 🎯 Key Features

✅ Phone OTP authentication  
✅ JWT token-based access control  
✅ Role-based access (customer, owner, admin)  
✅ Crane search with filters  
✅ Geolocation-based search (PostGIS)  
✅ Booking state machine  
✅ Push notifications (Firebase)  
✅ Image upload (Cloudinary)  
✅ Rate limiting  
✅ Input validation (Zod)  

## 📊 Database Schema

Key tables:
- `users` - User accounts
- `crane_owner_profiles` - Owner details
- `cranes` - Crane listings
- `crane_images` - Crane photos
- `bookings` - Booking records
- `booking_status_history` - Booking status changes
- `notifications` - Push notifications
- `otp_verifications` - OTP records
- `reviews` - User reviews (future)

*See [Database Schema](../docs/DATABASE_SCHEMA.md) for complete ERD.*

## 🚀 Deployment

### Development
```bash
npm run dev
```

### Production
```bash
NODE_ENV=production npm start
```

### Deploy to Railway/Render
1. Connect GitHub repository
2. Set environment variables
3. Deploy main branch automatically

*See [Deployment Guide](../docs/DEPLOYMENT.md) for detailed instructions.*

## 🐛 Debugging

Use the VSCode debugger:
```bash
node --inspect-brk src/app.js
```
Then open `chrome://inspect` in Chrome DevTools.

## 📝 Coding Standards

- **Linting:** ESLint
- **Formatting:** Prettier
- **Style Guide:** Google JavaScript Style Guide

```bash
npm run lint
npm run lint:fix
```

## 📚 Additional Resources

- [API Documentation](../docs/API.md)
- [Architecture](../docs/ARCHITECTURE.md)
- [Setup Guide](../docs/SETUP.md)
- [Testing Strategy](../docs/TESTING.md)

## 👨‍💻 Contributing

1. Create feature branch from `develop`
2. Follow commit convention: `feat|fix|docs|style: description`
3. Write tests for new features
4. Submit PR with description

## 📄 License

MIT

---

**Built with ❤️ for Bangladesh**
