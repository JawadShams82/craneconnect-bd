# 🏗️ CraneConnect BD — System Architecture

## High-Level Architecture Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                        CLIENT LAYER                             │
│  ┌───────────────┐  ┌───────────────┐  ┌──────────────────┐   │
│  │  Flutter App  │  │  React Web    │  │  Admin Dashboard │   │
│  │  (Android)    │  │  (Responsive) │  │  (React)         │   │
│  └───────┬───────┘  └───────┬───────┘  └────────┬─────────┘   │
└──────────┼──────────────────┼───────────────────┼─────────────┘
           │                  │                   │
           └──────────────────▼───────────────────┘
                              │
                    ┌─────────▼──────────┐
                    │    API Gateway     │
                    │  (Nginx / Kong)    │
                    └─────────┬──────────┘
                              │
              ┌───────────────▼───────────────┐
              │       Backend API Server       │
              │    Node.js / Express.js        │
              │  ┌──────────────────────────┐  │
              │  │  Auth  │ Cranes │Booking │  │
              │  │  Users │ Search │ Admin  │  │
              │  └──────────────────────────┘  │
              └──┬────────────┬────────────┬───┘
                 │            │            │
        ┌────────▼───┐  ┌────▼────┐  ┌───▼────────────┐
        │ PostgreSQL │  │  Redis  │  │  Cloud Storage │
        │ (Primary   │  │ (Cache/ │  │  (AWS S3 /     │
        │  Database) │  │  Queue) │  │   Cloudinary)  │
        └────────────┘  └─────────┘  └────────────────┘
                 │
        ┌────────▼────────┐
        │Firebase / Twilio│
        │(OTP Auth / SMS) │
        └──────────────────┘
```

## Components

### 1. **Client Layer**

#### Flutter Mobile App (Android/iOS)
- **Purpose:** Primary user-facing interface for customers and crane owners
- **Capabilities:**
  - Phone OTP authentication
  - Browse cranes with search/filters
  - Geolocation-based crane search
  - Create booking requests
  - Owner dashboard
  - Push notifications
  - Offline support (cached data)
- **Target:** Low-end devices (2GB RAM), Android 5.0+

#### React Web Dashboard
- **Purpose:** Web-based access for customers and owners
- **Capabilities:**
  - Same features as mobile
  - Responsive design
  - Better for desktop browsing
  - Advanced search

#### React Admin Dashboard
- **Purpose:** Internal platform management
- **Capabilities:**
  - User/owner management
  - Crane approval workflow
  - Booking monitoring
  - Owner verification
  - Analytics & reporting
  - Platform statistics

### 2. **API Gateway**

Routes all requests from clients to backend:
- **Technology:** Nginx or Kong (optional for MVP)
- **Functions:**
  - Load balancing
  - SSL/TLS termination
  - Rate limiting
  - Request logging

### 3. **Backend API Server**

Express.js REST API with modular architecture:

```
Modules:
├── Auth Module
│   └── OTP send → verify → JWT token
├── Users Module
│   └── User profiles, profile photos
├── Cranes Module
│   └── CRUD operations, search, filters
├── Bookings Module
│   └── Create, accept/reject, status tracking
├── Notifications Module
│   └── Push notifications via Firebase
└── Admin Module
    └── User suspension, crane approval, verification
```

**Key Features:**
- JWT token-based authentication
- Role-based access control (RBAC)
- Input validation (Zod)
- Error handling & logging
- Rate limiting

### 4. **Database Layer**

#### PostgreSQL (Primary Database)
- **Why PostgreSQL:**
  - Relational data structure
  - ACID compliance for transactions
  - PostGIS extension for geospatial queries
  - Scalability & performance
  - JSON support

- **Key Tables:**
  - `users` - User accounts
  - `crane_owner_profiles` - Owner details
  - `cranes` - Crane listings
  - `bookings` - Booking records
  - `notifications` - Push notifications

#### Redis (Caching & Sessions)
- **Use Cases:**
  - OTP storage (5-minute TTL)
  - Session caching
  - Search result caching
  - Rate limiting counters
  - Task queues (future)

### 5. **External Services**

#### Firebase (Google)
- **Firebase Auth:** Phone number OTP verification
- **Firebase Cloud Messaging (FCM):** Push notifications
- **Crashlytics:** Error tracking (optional)

#### Cloudinary
- **Image Upload:** User photos, crane images
- **Features:**
  - Auto-optimization
  - CDN delivery
  - EXIF stripping
  - Free tier: 25GB storage

#### Google Maps API
- Geocoding (address → coordinates)
- Reverse geocoding (coordinates → address)
- Distance matrix
- Nearby search

#### SSL Wireless BD / Twilio
- **SMS/OTP:** Phone-based authentication
- **Preference:** SSL Wireless BD (local, cheaper)
- **Fallback:** Twilio (international reach)

## Data Flow Examples

### 1. **Authentication Flow**

```
Mobile App
    ↓
[Enter Phone Number]
    ↓
POST /auth/send-otp
    ↓
Backend → Firebase Auth → Send OTP
    ↓
SMS to User (SSL Wireless)
    ↓
[Enter OTP]
    ↓
POST /auth/verify-otp
    ↓
Backend verifies OTP → Creates JWT token
    ↓
Return token to app
    ↓
App stores in secure storage
    ↓
All future requests include: Authorization: Bearer <token>
```

### 2. **Crane Search Flow**

```
Mobile App
    ↓
[User enters search criteria]
    ↓
GET /cranes?city=Dhaka&type=mobile_crane&...
    ↓
Backend:
  1. Check Redis cache
  2. If cache hit → return results
  3. If miss → Query PostgreSQL with filters
  4. Cache results (5-minute TTL)
  5. Return results with pagination
    ↓
App displays cranes
```

### 3. **Geolocation Search Flow**

```
Mobile App
    ↓
[Get user's GPS coordinates]
    ↓
GET /cranes/nearby?lat=23.8103&lng=90.4125&radius_km=50
    ↓
Backend:
  1. Convert coordinates to PostGIS point
  2. Query cranes using ST_DWithin() function
  3. Sort by distance
  4. Return paginated results
    ↓
Map displays nearby cranes
```

### 4. **Booking Flow**

```
Customer App                          Owner App
    ↓                                    ↓
[Create booking]                    [Waiting for requests]
    ↓
POST /bookings
    ↓
Backend:
  1. Validate booking dates (no conflicts)
  2. Create booking record (status: pending)
  3. Send notification to owner
  4. Return booking reference (CCB-YYYY-XXXXXX)
    ↓                                    ↓
Show confirmation                  [New notification received]
                                        ↓
                                    [View request]
                                        ↓
                                    PATCH /bookings/:id/status
                                        ↓
                                    Backend:
                                      1. Update status to 'accepted'
                                      2. Mark crane unavailable
                                      3. Send notification to customer
                                        ↓
                                    Show confirmation
                                        ↓
Show booking accepted
```

## Security Architecture

### Authentication
- **Phase 1:** Phone number + OTP (mobile)
- **Phase 2:** OTP verification returns JWT token
- **Phase 3:** All API requests require JWT in Authorization header
- **Token Expiry:** 7 days (customizable)

### Authorization
```
Roles:
├── customer
│   ├── GET /cranes (search)
│   ├── POST /bookings (create booking)
│   └── GET /bookings/my (view own bookings)
├── owner
│   ├── POST /cranes (create listing)
│   ├── GET /bookings/requests (view booking requests)
│   └── PATCH /bookings/:id/status (respond to requests)
└── admin
    ├── PATCH /admin/cranes/:id/approve (approve listings)
    ├── PATCH /admin/users/:id/suspend (suspend users)
    └── GET /admin/stats (view platform stats)
```

### Data Protection
- **Passwords:** Never stored (OAuth/OTP only)
- **NID/Sensitive Data:** Encrypted at rest
- **SQL Injection:** Prevented via parameterized queries
- **CORS:** Whitelist allowed origins
- **HTTPS:** Enforced in production
- **Rate Limiting:** Prevent brute force attacks

## Scalability Architecture

### Horizontal Scaling (Future)
```
Load Balancer (AWS ELB / Nginx)
    ↓
[Backend Server 1] [Backend Server 2] [Backend Server 3]
    ↓
PostgreSQL Primary (write)
    ↓
[Read Replica 1] [Read Replica 2]
    ↓
Redis Cluster (replicated)
    ↓
S3 / CDN (Cloudinary)
```

### Performance Optimization MVP
- **Caching:** Redis for frequently accessed data
- **Pagination:** Limit results (default 20 per page)
- **Indexing:** Database indexes on frequently queried fields
- **Lazy Loading:** Images loaded on demand
- **CDN:** Cloudinary for image delivery

## Deployment Architecture

### MVP Deployment (Minimal Cost)
```
GitHub Push
    ↓
Railway CI/CD
    ↓
Build & Test
    ↓
Deploy Backend
    ↓
Supabase PostgreSQL
Redis (Upstash)
    ↓
Vercel (Admin Dashboard)
    ↓
Google Play Store (Flutter APK)
    ↓
Domain + SSL (Let's Encrypt)
```

### Cost
- Railway Backend: $5–10/month
- Supabase Database: $0–25/month
- Other services: Free tier
- **Total: ~$10–50/month**

## Technology Decisions & Rationale

| Decision | Technology | Why |
|----------|-----------|-----|
| Mobile | Flutter | Single codebase, low-end device support |
| Backend | Node.js + Express | JSON-native, fast development |
| Database | PostgreSQL | Relational, scalable, geospatial |
| Cache | Redis | Fast, session management, OTP |
| Auth | Firebase Auth + JWT | Phone OTP built-in, stateless |
| Images | Cloudinary | Free tier, auto-optimization |
| Maps | Google Maps | Best coverage for Bangladesh |
| Deploy | Railway + Vercel | Affordable, easy scaling |

---

**See also:** [Database Schema](./DATABASE_SCHEMA.md) | [API Documentation](./API.md) | [Setup Guide](./SETUP.md)
