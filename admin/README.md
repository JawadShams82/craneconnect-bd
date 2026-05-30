# 🎛️ CraneConnect Admin Dashboard

React.js + Vite + TailwindCSS admin panel for managing the CraneConnect marketplace platform.

## 🛠️ Tech Stack

- **Framework:** React 18.x
- **Build Tool:** Vite 5.x
- **Styling:** TailwindCSS 3.x
- **Routing:** React Router 6.x
- **State Management:** Zustand
- **HTTP Client:** Axios
- **Charts:** Recharts
- **Icons:** Lucide React

## 🚀 Quick Start

### Prerequisites
- Node.js 18+
- npm 9+

### 1. Install Dependencies
```bash
npm install
```

### 2. Environment Setup
```bash
cp .env.example .env.local
```
Configure the `.env.local` file with your API endpoints.

### 3. Start Development Server
```bash
npm run dev
```
Admin panel will be available at `http://localhost:5173`

### 4. Build for Production
```bash
npm run build
npm run preview
```

## 📁 Project Structure

```
src/
├── components/              # Reusable React components
│   ├── Layout/
│   │   ├── Sidebar.jsx     # Navigation sidebar
│   │   ├── Header.jsx      # Top header
│   │   └── MainLayout.jsx  # Layout wrapper
│   ├── Charts/
│   │   ├── UserGrowthChart.jsx
│   │   ├── BookingChart.jsx
│   │   └── RevenueChart.jsx
│   ├── Tables/
│   │   ├── UsersTable.jsx
│   │   ├── CranesTable.jsx
│   │   └── BookingsTable.jsx
│   └── Modals/
│       ├── ApprovalModal.jsx
│       ├── VerificationModal.jsx
│       └── DetailsModal.jsx

├── pages/                   # Page components (routes)
│   ├── Dashboard.jsx        # Main dashboard with KPIs
│   ├── Users.jsx            # User management
│   ├── CraneApprovals.jsx   # Pending crane approvals
│   ├── Bookings.jsx         # Booking monitor
│   ├── OwnerVerification.jsx# Owner verification queue
│   ├── Analytics.jsx        # Platform analytics
│   └── Login.jsx            # Admin login

├── services/
│   └── api.js              # API client with axios

├── hooks/
│   ├── useApi.js           # Custom API hook
│   ├── useAuth.js          # Authentication hook
│   └── useTables.js        # Table pagination hook

├── context/
│   └── AuthContext.jsx     # Global auth state

├── App.jsx                 # Main app component
├── main.jsx                # Vite entry point
└── index.css               # Global styles
```

## 🎨 UI Components

### Features
- Modern dashboard layout
- KPI cards with real-time stats
- Data tables with pagination/sorting
- Charts and analytics
- Modal forms for approvals
- Search and filter functionality
- Responsive design (mobile-ready)

### Dashboard Screens

1. **Dashboard (Home)**
   - KPI cards: Total Users, Cranes, Bookings, Revenue
   - Recent bookings table
   - Platform growth chart
   - Pending approvals widget

2. **Users Management**
   - List all users (customers + owners)
   - Filter by role
   - Suspend/unsuspend users
   - View user details

3. **Crane Approvals**
   - View pending crane listings
   - Preview crane images
   - Approve/reject with notes
   - View owner details

4. **Bookings Monitor**
   - View all bookings
   - Filter by status
   - View booking details
   - Cancel/modify bookings

5. **Owner Verification**
   - View pending owner verification
   - Verify trade license
   - Verify NID
   - Approve/reject verification

6. **Analytics**
   - User growth over time
   - Booking trends
   - Revenue analytics
   - Top performing cranes

## 🔌 API Integration

### Environment Variables
```env
VITE_API_BASE_URL=http://localhost:3000/api/v1
VITE_API_TIMEOUT=30000
```

### API Service
All API calls go through `src/services/api.js`:
```javascript
import { apiClient } from '@/services/api';

// GET request
const response = await apiClient.get('/admin/stats');

// POST request
await apiClient.post('/admin/cranes/:id/approve', { approved: true });

// Error handling is automatic
```

## 🔐 Authentication

- JWT token-based authentication
- Token stored in localStorage
- Auto-logout on token expiration
- API requests automatically include Authorization header

## 🎯 Key Features

✅ Dashboard with real-time KPIs  
✅ User management & suspension  
✅ Crane listing approval workflow  
✅ Booking management  
✅ Owner verification  
✅ Analytics & reporting  
✅ Search & filtering  
✅ Responsive design  
✅ Dark/Light theme ready  

## 🚀 Deployment

### Deploy to Vercel (Recommended)
```bash
npm install -g vercel
vercel
```

### Deploy to Netlify
```bash
npm run build
# Then connect to Netlify
```

### Manual Build
```bash
npm run build
# Files ready in dist/ folder
```

## 📊 Styling with TailwindCSS

The project uses TailwindCSS for styling:
```jsx
// Example component
<button className="bg-primary text-white px-4 py-2 rounded-lg hover:bg-primary-dark">
  Approve
</button>
```

### Custom TailwindCSS Config
Edit `tailwind.config.js` to customize colors, fonts, and spacing.

## 🧪 Testing

```bash
# (Optional) Add Jest + React Testing Library
npm install --save-dev @testing-library/react @testing-library/jest-dom jest
```

## 🐛 Debugging

### Chrome DevTools
1. Open browser DevTools (F12)
2. Go to React tab
3. Inspect components
4. Check Network tab for API calls

### Console Logging
- Enable in `src/services/api.js` for API debugging
- Add `console.log()` for component debugging

## 📈 Performance Optimization

- Code splitting with React.lazy()
- Image optimization
- Lazy load charts
- Debounce search/filter
- Memoize expensive components

## 📝 Coding Standards

- Use functional components
- Implement error boundaries
- Handle loading states
- Add PropTypes or TypeScript
- Follow naming conventions

## 📚 Additional Resources

- [React Docs](https://react.dev)
- [Vite Guide](https://vitejs.dev)
- [TailwindCSS Docs](https://tailwindcss.com)
- [React Router](https://reactrouter.com)

## 👨‍💻 Contributing

1. Create feature branch: `git checkout -b feature/feature-name`
2. Follow coding standards
3. Test your changes
4. Submit PR with description

## 🔄 Git Workflow

```bash
# Create feature branch
git checkout -b feature/crane-approval-improvements

# Make changes
git add .
git commit -m "feat: improve crane approval UX"

# Push to GitHub
git push origin feature/crane-approval-improvements

# Create Pull Request on GitHub
```

## 📄 License

MIT

---

**Built with ❤️ for Bangladesh**
