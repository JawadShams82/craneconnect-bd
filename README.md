# 🏗️ CraneConnect BD — Crane Rental Marketplace Platform

A two-sided marketplace connecting crane owners with customers/contractors in Bangladesh. 

**Market:** Bangladesh | **Model:** Mobile-first, Android-priority | **Launch:** MVP in 12 weeks

## 📁 Repository Structure (Monorepo)

```
craneconnect-bd/
├── backend/                 # Node.js + Express API server
├── mobile/                  # Flutter mobile app (Android/iOS)
├── admin/                   # React admin dashboard
├── docs/                    # Technical documentation & architecture
├── .github/workflows/       # CI/CD pipeline configurations
└── README.md               # This file
```

## 🚀 Quick Start

### Prerequisites
- **Backend:** Node.js 18+, PostgreSQL 13+
- **Mobile:** Flutter 3.0+, Android SDK 21+
- **Admin:** Node.js 18+

### Setup Backend
```bash
cd backend
npm install
cp .env.example .env          # Configure environment
npm run migrate               # Run database migrations
npm run dev                   # Start development server
```

### Setup Mobile App
```bash
cd mobile
flutter pub get
flutter run                  # Run on connected device/emulator
```

### Setup Admin Dashboard
```bash
cd admin
npm install
npm run dev                  # Start dev server (Vite)
```

## 📋 Tech Stack

| Layer | Technology | Notes |
|-------|-----------|-------|
| **Mobile** | Flutter | Android-first, single codebase |
| **Web/Admin** | React.js + Vite | Fast, component-based |
| **Backend** | Node.js + Express | Stateless REST API |
| **Database** | PostgreSQL | Relational + PostGIS for geospatial |
| **Cache** | Redis | Sessions, OTP, search cache |
| **Auth** | Firebase Auth + JWT | Phone OTP verification |
| **Images** | Cloudinary | Auto-optimization + CDN |
| **Maps** | Google Maps API | Location search |
| **SMS/OTP** | SSL Wireless BD | Local SMS gateway |
| **Deploy** | Railway + Vercel | Affordable scalability |

## 📚 Documentation

- [Architecture Overview](./docs/ARCHITECTURE.md)
- [Database Schema](./docs/DATABASE_SCHEMA.md)
- [API Documentation](./docs/API.md)
- [Setup Instructions](./docs/SETUP.md)
- [Deployment Guide](./docs/DEPLOYMENT.md)

## 🔄 MVP Development Timeline

| Phase | Duration | Focus |
|-------|----------|-------|
| **Phase 0** | Week 1 | Setup & Planning |
| **Phase 1** | Weeks 2–4 | Backend Foundation |
| **Phase 2** | Weeks 5–8 | Flutter Mobile App |
| **Phase 3** | Weeks 9–10 | Admin Dashboard |
| **Phase 4** | Week 11 | Testing & QA |
| **Phase 5** | Week 12 | Deployment & Launch |

**Total MVP Timeline: 12 Weeks**

## 💰 Estimated MVP Costs

**Monthly Infrastructure:**
- Backend (Railway): $5–10
- Database (Supabase): $0–25
- Redis (Upstash): Free
- Images (Cloudinary): Free
- SMS (SSL Wireless): ~$5–15
- Others (Firebase, Maps): Free

**Total: ~$10–50/month**

## 🔐 Key Features (MVP)

✅ Phone OTP authentication  
✅ Crane search with filters (type, capacity, price)  
✅ Geolocation-based search (nearby cranes)  
✅ Crane listing management (owners)  
✅ Booking request & acceptance flow  
✅ Customer & owner dashboards  
✅ Admin approval for listings  
✅ Push notifications (Firebase)  
✅ Image upload (Cloudinary)  

## 🔮 Future Features Architecture Ready

- Payments (bKash/Nagad integration)
- Commission & subscription tiers
- User reviews & ratings
- Real-time notifications (Socket.io)
- Live GPS tracking for cranes
- Operator booking system
- PDF invoice generation
- AI recommendations

## 🛠️ Contribution Guidelines

1. Clone the repository
2. Create feature branch: `git checkout -b feature/feature-name`
3. Commit changes: `git commit -m "feat: description"`
4. Push to branch: `git push origin feature/feature-name`
5. Open Pull Request

## 📞 Contact & Support

**Project Lead:** [Your Name]  
**Email:** [Your Email]  
**WhatsApp:** +880...  

## 📄 License

MIT License — See LICENSE file for details

---

**Built with ❤️ for Bangladesh**
