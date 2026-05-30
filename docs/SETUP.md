# 🚀 CraneConnect BD — Complete Setup Guide

## Prerequisites

### Global Requirements
- **Git** (for version control): https://git-scm.com/downloads
- **GitHub Account** (repository hosting): https://github.com

### Backend Requirements
- **Node.js 18+**: https://nodejs.org/
- **PostgreSQL 13+**: https://www.postgresql.org/download/
- **Redis**: https://redis.io/

### Mobile Requirements
- **Flutter 3.0+**: https://flutter.dev/docs/get-started/install
- **Android SDK 21+** (included with Android Studio)
- **VS Code** or **Android Studio**

### Admin Dashboard Requirements
- **Node.js 18+**
- **npm 9+** (comes with Node.js)

---

## 1. Initial Repository Setup

### Clone the Repository
```bash
# Clone from GitHub
git clone https://github.com/YOUR_GITHUB_USERNAME/craneconnect-bd.git
cd craneconnect-bd

# Add upstream (optional, for syncing)
git remote add upstream https://github.com/ORIGINAL_OWNER/craneconnect-bd.git
```

### Create Development Branch
```bash
git checkout -b develop
git push -u origin develop
```

---

## 2. Backend Setup

### Install Node.js & PostgreSQL

**Windows:**
- Download Node.js from https://nodejs.org/ (LTS version)
- Download PostgreSQL from https://www.postgresql.org/download/
- Extract Redis or use Docker: `docker run -d -p 6379:6379 redis`

**macOS:**
```bash
brew install node postgresql redis
brew services start postgresql
brew services start redis
```

**Linux (Ubuntu):**
```bash
sudo apt update
sudo apt install nodejs npm postgresql redis-server
sudo systemctl start postgresql
sudo systemctl start redis-server
```

### Create Database
```bash
# Open PostgreSQL CLI
psql -U postgres

# In psql:
CREATE DATABASE craneconnect_bd;
\q
```

### Backend Installation
```bash
cd backend

# Install dependencies
npm install

# Copy environment template
cp .env.example .env

# Edit .env with your credentials
# Update: DB_HOST, DB_USER, DB_PASSWORD, JWT_SECRET, Firebase keys, etc.
```

### Configure Environment Variables

**backend/.env:**
```env
# Update these with your actual values:
NODE_ENV=development
PORT=3000

DB_HOST=localhost
DB_PORT=5432
DB_NAME=craneconnect_bd
DB_USER=postgres
DB_PASSWORD=your_postgres_password

REDIS_URL=redis://localhost:6379

JWT_SECRET=your_jwt_secret_min_32_chars_long

# Get these from Firebase Console
FIREBASE_PROJECT_ID=your_project_id
FIREBASE_API_KEY=your_key

# Get from Cloudinary dashboard
CLOUDINARY_CLOUD_NAME=your_name
CLOUDINARY_API_KEY=your_key
CLOUDINARY_API_SECRET=your_secret

# Get from SSL Wireless BD
SSL_WIRELESS_API_TOKEN=your_token

GOOGLE_MAPS_API_KEY=your_maps_key
```

### Run Database Migrations
```bash
# Run migrations (if using node-pg-migrate)
npm run migrate

# Or manually load the SQL schema:
psql -U postgres craneconnect_bd < migrations/000001_initial_schema.sql
```

### Start Backend Server
```bash
npm run dev
# Server will start at http://localhost:3000
```

### Test Backend
```bash
# Run tests
npm test

# In another terminal, test an API:
curl http://localhost:3000/api/v1/health
```

---

## 3. Flutter Mobile App Setup

### Install Flutter

**Windows:**
1. Download Flutter SDK: https://flutter.dev/docs/get-started/install/windows
2. Extract to C:\src\flutter
3. Add to PATH: `C:\src\flutter\bin`
4. Open PowerShell as Admin:
```powershell
flutter doctor
# Follow instructions to fix any issues
```

**macOS:**
```bash
brew install --cask flutter
flutter doctor
```

**Linux:**
```bash
# Download from https://flutter.dev/docs/get-started/install/linux
tar xf flutter_linux_*.tar.xz
export PATH="$PATH:`pwd`/flutter/bin"
flutter doctor
```

### Setup Android Emulator
```bash
# List available emulators
flutter emulators

# Create a new emulator (if needed)
flutter emulators create --name Pixel_4

# Start emulator
flutter emulators --launch Pixel_4
```

### Setup Google Maps API Key

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create new project
3. Enable Maps SDK for Android
4. Create API key for Android
5. Restrict to Android apps (add package name)
6. Copy key into `android/app/src/main/AndroidManifest.xml`:

```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="YOUR_API_KEY"/>
```

### Setup Firebase (Optional for MVP)

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create new project
3. Add Android app (package name: `com.craneconnect.app`)
4. Download `google-services.json`
5. Place in `android/app/`

### Mobile Installation
```bash
cd mobile

# Get dependencies
flutter pub get

# Generate code (for freezed, json_serializable)
flutter pub run build_runner build --delete-conflicting-outputs

# Verify setup
flutter doctor -v
```

### Run Mobile App
```bash
# Run on emulator or connected device
flutter run

# Run with profiling
flutter run --profile

# Build release APK
flutter build apk --release
```

### Test Mobile App
```bash
# Run widget tests
flutter test

# Run integration tests
flutter test integration_test/
```

---

## 4. React Admin Dashboard Setup

### Admin Installation
```bash
cd admin

# Install dependencies
npm install

# Copy environment template
cp .env.example .env.local

# Edit with your API endpoint
# Update: VITE_API_BASE_URL=http://localhost:3000/api/v1
```

### Configure Environment Variables

**admin/.env.local:**
```env
VITE_API_BASE_URL=http://localhost:3000/api/v1
VITE_API_TIMEOUT=30000
VITE_APP_NAME=CraneConnect Admin
```

### Start Admin Dashboard
```bash
npm run dev
# Dashboard will be available at http://localhost:5173
```

### Build for Production
```bash
npm run build
# Output in dist/ folder

# Preview production build
npm run preview
```

---

## 5. Complete Workflow Test

Verify everything is working together:

### 1. Start All Services (Terminal 1: Backend)
```bash
cd backend
npm run dev
# Should show: "Server running on port 3000"
```

### 2. Start Admin Dashboard (Terminal 2)
```bash
cd admin
npm run dev
# Should show: "Local: http://localhost:5173"
```

### 3. Start Mobile App (Terminal 3)
```bash
cd mobile
flutter run
# Should launch on emulator
```

### 4. Test API (Terminal 4)
```bash
# Test authentication
curl -X POST http://localhost:3000/api/v1/auth/send-otp \
  -H "Content-Type: application/json" \
  -d '{"phone": "+8801712345678"}'

# Test crane search
curl http://localhost:3000/api/v1/cranes?city=Dhaka&page=1&limit=20
```

### 5. Manual Testing
- [ ] Login via phone OTP in mobile app
- [ ] Search and view cranes
- [ ] Create a booking request
- [ ] Accept/reject booking as owner
- [ ] View admin dashboard stats
- [ ] Approve crane listing in admin

---

## 6. Development Workflow

### Git Workflow
```bash
# Create feature branch
git checkout -b feature/feature-name

# Make changes
git add .
git commit -m "feat: describe your changes"

# Push to GitHub
git push origin feature/feature-name

# Create Pull Request on GitHub
```

### Code Standards
```bash
# Backend
cd backend
npm run lint         # Check linting
npm run lint:fix     # Fix linting issues

# Admin
cd admin
npm run lint         # Check linting
npm run format       # Format code

# Mobile
cd mobile
flutter format lib/  # Format Dart code
```

---

## 7. Database Management

### Backup Database
```bash
# Backup PostgreSQL
pg_dump -U postgres craneconnect_bd > backup.sql
```

### Restore Database
```bash
# Restore PostgreSQL
psql -U postgres craneconnect_bd < backup.sql
```

### Connect to Database CLI
```bash
psql -U postgres -d craneconnect_bd

# In psql CLI:
\dt                  # List tables
SELECT * FROM users; # Query table
\q                   # Exit
```

---

## 8. Troubleshooting

### Backend Won't Start

**Problem:** Port 3000 already in use
```bash
# Windows
netstat -ano | findstr :3000
taskkill /PID <PID> /F

# macOS/Linux
lsof -i :3000
kill -9 <PID>
```

**Problem:** Database connection failed
```bash
# Check PostgreSQL status
psql -U postgres -c "SELECT version();"

# Verify environment variables in .env
```

### Flutter Build Fails

**Problem:** Android SDK not found
```bash
flutter config --android-sdk /path/to/android-sdk
flutter doctor
```

**Problem:** Gradle build error
```bash
cd mobile/android
./gradlew clean
cd ..
flutter clean
flutter pub get
```

### Admin Dashboard Not Loading

**Problem:** API connection error
- Check backend is running: `http://localhost:3000`
- Verify `.env.local` has correct `VITE_API_BASE_URL`
- Check browser console for CORS errors

---

## 9. Next Steps

1. ✅ All services running locally
2. ✅ Manual testing complete
3. ➡️ **Create admin user** (seed data)
4. ➡️ Define user stories for first sprint
5. ➡️ Set up CI/CD pipeline (.github/workflows/)
6. ➡️ Deploy to staging environment
7. ➡️ Beta testing with real users
8. ➡️ Production deployment

---

## 10. Resources

- [Backend README](../backend/README.md)
- [Mobile README](../mobile/README.md)
- [Admin Dashboard README](../admin/README.md)
- [Architecture Documentation](./ARCHITECTURE.md)
- [API Documentation](./API.md)

---

**Need help?** Create an issue on GitHub or contact the development team.
