# 🚀 CraneConnect BD — Deployment Guide

## MVP Deployment Architecture

```
GitHub Repository
    ↓
CI/CD Pipeline (.github/workflows)
    ├→ Backend: Railway.app
    ├→ Database: Supabase (PostgreSQL)
    ├→ Cache: Upstash Redis
    ├→ Admin Dashboard: Vercel
    ├→ Images: Cloudinary (free tier)
    └→ Mobile: Google Play Store
```

## Estimated Monthly Costs

| Service | Tier | Cost | Notes |
|---------|------|------|-------|
| **Backend** | Railway | $5–10 | Node.js + Express server |
| **Database** | Supabase | $0–25 | PostgreSQL, free tier 500MB |
| **Redis** | Upstash | Free | 10K requests/day free |
| **Admin Web** | Vercel | Free | React dashboard |
| **Images** | Cloudinary | Free | 25GB storage free tier |
| **SMS** | SSL Wireless BD | $5–15 | Pay-per-use (~1000 SMS) |
| **Auth** | Firebase | Free | Spark plan |
| **Maps** | Google Maps | $0–200 | $200 free monthly credit |
| **Domain** | Namecheap | $12/yr | One-time annual |
| **SSL Certificate** | Let's Encrypt | Free | Auto-renewal |
| **Monitoring** | Sentry | Free | Error tracking |
| **Uptime Monitoring** | UptimeRobot | Free | Status monitoring |
| **TOTAL ESTIMATED** | | **$10–50/mo** | MVP startup cost |

---

## Phase 1: Backend Deployment (Railway)

### 1. Create Railway Account

1. Go to https://railway.app
2. Sign up with GitHub
3. Create new project
4. Select "GitHub repo" provider

### 2. Connect GitHub Repository

1. Grant Railway access to your GitHub
2. Select `craneconnect-bd` repository
3. Railway will auto-detect Node.js project

### 3. Configure Environment Variables

In Railway Dashboard:
1. Go to Variables tab
2. Add all environment variables from `.env.example`:

```env
NODE_ENV=production
PORT=3000
API_URL=https://your-api-domain.com

DB_HOST=your-supabase-host
DB_PORT=5432
DB_NAME=postgres
DB_USER=postgres
DB_PASSWORD=your_supabase_password

REDIS_URL=your_upstash_redis_url

JWT_SECRET=your_32_char_secret_key

FIREBASE_PROJECT_ID=your_firebase_id
FIREBASE_API_KEY=your_key
FIREBASE_PRIVATE_KEY=your_key

CLOUDINARY_CLOUD_NAME=your_name
CLOUDINARY_API_KEY=your_key
CLOUDINARY_API_SECRET=your_secret

SSL_WIRELESS_API_TOKEN=your_token

GOOGLE_MAPS_API_KEY=your_key

CORS_ORIGIN=https://admin-domain.com,https://app-domain.com
```

### 4. Configure Database (Supabase)

1. Go to https://supabase.com
2. Create new project in Bangladesh region (or nearest)
3. Confirm email
4. Note database credentials:
   - Host: `db.xxxxx.supabase.co`
   - Port: `5432`
   - Database: `postgres`
   - Username: `postgres`
   - Password: (saved during creation)

5. Run migrations on Supabase DB:
```bash
# From local machine:
psql -h db.xxxxx.supabase.co -U postgres -d postgres < backend/migrations/000001_initial_schema.sql
```

### 5. Configure Redis (Upstash)

1. Go to https://upstash.com
2. Sign up and create Redis database
3. Copy connection URL
4. Add to Railway environment: `REDIS_URL=redis://...`

### 6. Deploy

1. In Railway dashboard, click "Deploy"
2. Railway builds and deploys automatically
3. Get deployment URL (e.g., `craneconnect-api-prod.up.railway.app`)
4. Test API: `curl https://craneconnect-api-prod.up.railway.app/api/v1/health`

---

## Phase 2: Admin Dashboard Deployment (Vercel)

### 1. Prepare for Vercel

Update `admin/.env.example`:
```env
VITE_API_BASE_URL=https://your-api-domain.com/api/v1
```

### 2. Push to GitHub

```bash
git add .
git commit -m "chore: prepare for deployment"
git push origin develop
```

### 3. Deploy to Vercel

**Option A: Via GitHub (Recommended)**
1. Go to https://vercel.com
2. Import GitHub repository
3. Select `craneconnect-bd` repo
4. Configure:
   - Framework: Vite
   - Root directory: `admin/
   - Build command: `npm run build`
   - Output directory: `dist`

5. Add environment variables:
```
VITE_API_BASE_URL=https://your-api-domain.com/api/v1
```

6. Click Deploy

**Option B: Via CLI**
```bash
npm install -g vercel
cd admin
vercel
# Follow prompts
```

### 4. Configure Custom Domain

1. In Vercel Dashboard:
   - Domains → Add Domain
   - Add CNAME record to your DNS provider
   - Verify domain

2. Enable auto SSL certificate (automatic with Vercel)

---

## Phase 3: Mobile App Deployment (Google Play Store)

### 1. Generate Release APK

```bash
cd mobile

# Build release APK
flutter build apk --release

# Output: build/app/outputs/flutter-apk/app-release.apk
```

### 2. Create Google Play Developer Account

1. Go to https://play.google.com/console
2. Pay $25 one-time developer fee
3. Verify identity

### 3. Create Application on Play Console

1. Create new app: "CraneConnect BD" (English)
2. Select category: "Tools"
3. Note the Bundle ID: `com.craneconnect.app`

### 4. Generate Signed APK/AAB

**Create Keystore:**
```bash
keytool -genkey -v -keystore ~/key.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias craneconnect-key
```

**Sign Release APK:**
```bash
cd mobile/build/app/outputs/flutter-apk

jarsigner -verbose -sigalg SHA1withRSA \
  -digestalg SHA1 \
  -keystore ~/key.jks \
  app-release.apk craneconnect-key

zipalign -v 4 app-release.apk app-release-aligned.apk
```

### 5. Upload to Play Store

1. In Play Console → Your app
2. Testing → Internal testing
3. Upload APK/AAB
4. Add screenshots, description, privacy policy
5. Submit for review

**Review Time:** 2–24 hours typically

### 6. Beta Testing (Before Release)

1. Create closed testing track
2. Add 10–20 beta testers
3. Collect feedback via Firebase Crashlytics
4. Fix bugs found during beta
5. Promote to production

---

## Phase 4: Custom Domain & SSL Setup

### 1. Purchase Domain

- Go to https://namecheap.com or https://domain.com
- Search "craneconnectbd.com" or similar
- Purchase annual registration (~$12/year)

### 2. Configure DNS

**For API (Railway):**
1. In DNS provider settings:
   - Create CNAME: `api` → `your-railway-app.up.railway.app`
   - Or get Railway's IP and create A record

**For Admin (Vercel):**
1. Create CNAME: `admin` → `vercel-domain.vercel.app`
   - Vercel provides exact CNAME in dashboard

**For Root Domain:**
1. A record → Your IP or Railway IP
   - Or keep as redirect to www

### 3. Enable HTTPS/SSL

- **Railway:** Auto SSL (included)
- **Vercel:** Auto SSL (included)
- **Cloudinary:** HTTPS enabled by default

### 4. Verify SSL Certificate

```bash
# Test API endpoint
curl -I https://api.craneconnectbd.com/api/v1/health

# Should show: HTTP/2 200
```

---

## Phase 5: Monitoring & Logging

### 1. Setup Sentry for Error Tracking

**Backend:**
```bash
npm install @sentry/node
```

In `backend/src/app.js`:
```javascript
const Sentry = require("@sentry/node");

Sentry.init({
  dsn: process.env.SENTRY_DSN,
  environment: process.env.NODE_ENV,
});

app.use(Sentry.Handlers.requestHandler());
// ... middleware ...
app.use(Sentry.Handlers.errorHandler());
```

**Mobile (Flutter):**
```bash
flutter pub add sentry_flutter
```

### 2. Setup Monitoring

1. Go to https://uptimerobot.com
2. Create free account
3. Add monitor: `https://api.craneconnectbd.com/api/v1/health`
4. Set check interval: Every 5 minutes
5. Get notifications if API goes down

### 3. Setup Logs

**Backend logs → Railway Dashboard**
- Automatically collected
- View in Railway dashboard

**Frontend logs → Browser Console**
- Enable remote logging (optional)

---

## Phase 6: CI/CD Pipeline (.github/workflows)

Create file: `.github/workflows/deploy.yml`

```yaml
name: Deploy to Production

on:
  push:
    branches: [main, production]

jobs:
  deploy-backend:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Deploy to Railway
        run: railway deploy
        env:
          RAILWAY_TOKEN: ${{ secrets.RAILWAY_TOKEN }}

  deploy-admin:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Deploy to Vercel
        run: vercel deploy --prod
        env:
          VERCEL_TOKEN: ${{ secrets.VERCEL_TOKEN }}
```

---

## Scaling Path

### When You Reach 100 Users
- Monitor performance
- Check database query times
- Enable Redis caching on frequently accessed endpoints

### When You Reach 1,000 Users
- Add database read replicas (Supabase)
- Implement CDN for images (already using Cloudinary)
- Consider backend auto-scaling

### When You Reach 10,000 Users
- Migrate to AWS or multi-region setup
- Implement GraphQL for efficient queries
- Setup analytics infrastructure

---

## Post-Deployment Checklist

- [ ] Backend API responding on custom domain
- [ ] Admin dashboard accessible with login
- [ ] Mobile app beta testing on Google Play
- [ ] Database backups automated (Supabase auto-backup)
- [ ] Error tracking (Sentry) running
- [ ] Uptime monitoring (UptimeRobot) configured
- [ ] SSL certificates valid
- [ ] All environment variables set correctly
- [ ] Rate limiting active to prevent abuse
- [ ] CORS properly configured
- [ ] Logging enabled for debugging
- [ ] Database migrations backed up
- [ ] Email/SMS notifications working

---

## Rollback Procedure

If deployment fails:

**Backend (Railway):**
1. Go to Railway dashboard
2. Deployments tab
3. Click previous successful deployment
4. Click "Redeploy"

**Admin (Vercel):**
1. Go to Vercel dashboard
2. Deployments tab
3. Select previous successful deployment
4. Click "Redeploy"

**Mobile:**
1. Create new release on Play Store
2. Upload previous APK
3. Update version number
4. Submit as hotfix

---

## Support & Troubleshooting

**API not responding:**
- Check Railway dashboard for errors
- Verify database connection
- Check Redis connectivity

**Admin dashboard loading slowly:**
- Check API response times
- Enable caching in Redis
- Check Vercel performance tab

**Mobile app crashing:**
- Check Sentry for errors
- Review Firebase Crashlytics
- Check API compatibility version

---

**Deployment complete! 🎉**
