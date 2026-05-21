# RaktSetu - Project Structure

```
raktsetu/
├── 📁 database/
│   └── 📄 raktsetu.sql              # MySQL database schema
│
├── 📁 backend/
│   ├── 📁 config/
│   │   └── 📄 database.js           # Database configuration
│   ├── 📁 controllers/
│   │   ├── 📄 authController.js       # Authentication logic
│   │   ├── 📄 adminController.js      # Dashboard, donors, stock, patient requests
│   │   ├── 📄 donorController.js      # Donor profile & history
│   │   ├── 📄 patientController.js    # Patient search/requests
│   │   ├── 📄 campController.js       # Public/admin camp APIs
│   │   └── 📄 hospitalController.js   # Hospital registration & requests
│   ├── 📁 middleware/
│   │   └── 📄 auth.js              # JWT authentication middleware
│   ├── 📁 routes/
│   │   ├── 📄 auth.js                # Authentication routes
│   │   ├── 📄 admin.js               # Admin routes
│   │   ├── 📄 donor.js               # Donor routes
│   │   ├── 📄 patient.js             # Patient routes
│   │   ├── 📄 camps.js               # Public camp listing + admin CRUD
│   │   └── 📄 hospitals.js           # Hospital request intake + admin views
│   ├── 📁 services/
│   │   └── 📄 campService.js         # Reusable camp queries & stats
│   ├── 📁 utils/
│   │   └── 📄 notifications.js       # Notification helper
│   ├── 📄 package.json             # Backend dependencies
│   ├── 📄 server.js                # Express server entry point
│   ├── 📄 env.example              # Environment variables template
│   └── 📄 .env                     # Environment variables (created during setup)
│
├── 📁 frontend/
│   ├── 📁 public/
│   │   └── 📄 index.html           # Main HTML file
│   ├── 📁 src/
│   │   ├── 📁 components/
│   │   │   ├── 📄 Navbar.jsx         # Navigation component
│   │   │   ├── 📄 ProtectedRoute.jsx # Route protection component
│   │   │   ├── 📄 Loader.jsx         # Shared loading indicator
│   │   │   ├── 📄 CampCard.jsx       # Camp card
│   │   │   └── 📄 CampFilterBar.jsx  # Camp filtering UI
│   │   ├── 📁 context/
│   │   │   └── 📄 AuthContext.jsx  # Authentication context
│   │   ├── 📁 pages/
│   │   │   ├── 📄 Home.jsx         # Home page
│   │   │   ├── 📄 About.jsx        # About page
│   │   │   ├── 📄 Contact.jsx      # Contact page
│   │   │   ├── 📄 FAQ.jsx          # FAQ page
│   │   │   ├── 📄 SearchBlood.jsx  # Blood search page
│   │   │   ├── 📄 AdminDashboard.jsx # Admin dashboard
│   │   │   ├── 📄 ManageCamps.jsx    # Admin camp management
│   │   │   ├── 📄 AddCamp.jsx        # Admin create camp
│   │   │   ├── 📄 UpcomingCamps.jsx  # Public camp explorer
│   │   │   ├── 📄 PastCamps.jsx      # Past camps archive
│   │   │   ├── 📄 DonorLogin.jsx   # Donor login
│   │   │   ├── 📄 PatientLogin.jsx # Patient login
│   │   │   └── 📄 [Other pages...] # Additional pages
│   │   ├── 📄 App.jsx              # Main React component
│   │   ├── 📄 App.css              # Main CSS file
│   │   ├── 📄 index.js             # React entry point
│   │   └── 📄 index.css            # Global CSS
│   ├── 📄 package.json             # Frontend dependencies
│   └── 📄 tailwind.config.js       # Tailwind CSS configuration
│
├── 📄 README.md                    # Project documentation
├── 📄 setup.sh                     # Linux/Mac setup script
├── 📄 setup.bat                    # Windows setup script
└── 📄 PROJECT_STRUCTURE.md         # This file
```

## 🗂️ Database Schema

### Tables:
- **admins** – Admin accounts
- **donors** – Blood donor information (eligibility logic)
- **patients** – Patient registration data
- **requests** – Patient blood requests
- **hospitals** – Registered hospitals
- **hospital_requests** – Hospital level blood requests
- **stock** – Blood inventory
- **camps** – Blood donation camps (camp_name/date/timing/location/organizer)
- **donation_history** – Donor donation records
- **notifications** – System notifications for patients/hospitals/admins

## 🔧 Backend API Endpoints

### Authentication:
- `POST /api/auth/admin/login`
- `POST /api/auth/donor/login`
- `POST /api/auth/donor/register`
- `POST /api/auth/patient/login`
- `POST /api/auth/patient/register`

### Admin Routes:
- `GET /api/admin/dashboard` – Dashboard statistics
- `GET /api/admin/donors` – List/filter donors
- `DELETE /api/admin/donors/:id` – Deactivate donor
- `GET /api/admin/requests` – Patient requests
- `PUT /api/admin/requests/:id/status` – Update patient request + auto stock
- `GET /api/admin/hospital-requests` – Hospital requests
- `PUT /api/admin/hospital-requests/:id/status` – Update hospital request (auto stock)
- `GET /api/admin/stock` / `PUT /api/admin/stock` – Stock summary & adjustments
- `GET /api/hospitals/requests` / `POST /api/hospitals/requests` – Public hospital intake
- `GET|POST|PUT|DELETE /api/camps` – Shared public/admin camp endpoints

### Donor Routes:
- `GET /api/donor/profile` - Get donor profile
- `PUT /api/donor/profile` - Update donor profile
- `GET /api/donor/history` - Get donation history

### Patient Routes:
- `GET /api/patient/search` - Search for blood donors
- `POST /api/patient/request` - Request blood
- `GET /api/patient/requests` - Get patient requests
- `GET /api/patient/profile` - Get patient profile
- `PUT /api/patient/profile` - Update patient profile
- `GET /api/patient/stock` - Get blood stock info
- `GET /api/patient/camps` - Get upcoming camps

## 🎨 Frontend Features

### Public Pages:
- **Home** - Landing page with hero section
- **About** - Company information and mission
- **Contact** - Contact form and information
- **FAQ** - Frequently asked questions
- **Search Blood** - Blood donor search functionality

### Protected Pages:
- **Admin Dashboard** – Statistics and management
- **Donor Dashboard** – Donor profile and history
- **Patient Dashboard** – Patient profile and requests
- **Manage Donors** – Admin donor management
- **Manage Requests** – Patient + Hospital approval console
- **Manage Stock** – Blood inventory management
- **Manage Camps & Add Camp** – Admin camp creation + editing

## 🔐 Authentication & Security

- **JWT Tokens** - Secure authentication
- **bcrypt** - Password hashing
- **Role-based Access** - Admin, Donor, Patient roles
- **Protected Routes** - Route-level security
- **CORS** - Cross-origin resource sharing
- **Helmet** - Security headers

## 🛠️ Technology Stack

### Backend:
- **Node.js** - Runtime environment
- **Express.js** - Web framework
- **MySQL** - Database
- **JWT** - Authentication
- **bcrypt** - Password hashing
- **CORS** - Cross-origin requests
- **Helmet** - Security middleware

### Frontend:
- **React.js** - UI framework
- **React Router** - Client-side routing
- **Tailwind CSS** - Styling framework
- **Axios** - HTTP client
- **React Hot Toast** - Notifications
- **Lucide React** - Icons

## 🚀 Getting Started

1. **Clone the repository**
2. **Run setup script**: `./setup.sh` (Linux/Mac) or `setup.bat` (Windows)
3. **Import database**: `mysql -u root -p < database/raktsetu.sql`
4. **Configure environment**: Edit `backend/.env`
5. **Start backend**: `cd backend && npm start`
6. **Start frontend**: `cd frontend && npm start`

## 📊 Default Credentials

- **Admin**: username: `admin`, password: `admin123`
- **Sample Donors**: Check database schema for test data
- **Sample Patients**: Check database schema for test data

## 🔧 Development

### Backend Development:
```bash
cd backend
npm run dev  # Start with nodemon
```

### Frontend Development:
```bash
cd frontend
npm start    # Start development server
```

### Database Management:
```bash
mysql -u root -p raktsetu_db
```

## 📝 Environment Variables

### Backend (.env):
```
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_password
DB_NAME=raktsetu_db
DB_PORT=3306
JWT_SECRET=your_jwt_secret_key_here
JWT_EXPIRES_IN=24h
PORT=5000
NODE_ENV=development
CORS_ORIGIN=http://localhost:3000
```

## 🎯 Key Features

### For Donors:
- Registration and profile management
- Donation history tracking
- Blood group information

### For Patients:
- Blood donor search
- Blood request submission
- Request status tracking
- Blood stock information

### For Admins:
- Dashboard with statistics
- Donor management
- Request approval/rejection
- Blood stock management
- Camp management

## 🔄 API Response Format

```json
{
  "success": true/false,
  "message": "Response message",
  "data": {},
  "token": "JWT token (for auth responses)"
}
```

## 🚨 Error Handling

- **400** - Bad Request (validation errors)
- **401** - Unauthorized (authentication required)
- **403** - Forbidden (insufficient permissions)
- **404** - Not Found
- **500** - Internal Server Error

## 📱 Responsive Design

- Mobile-first approach
- Tailwind CSS responsive utilities
- Touch-friendly interface
- Cross-browser compatibility

## 🔒 Security Features

- JWT token authentication
- Password hashing with bcrypt
- Input validation (express-validator)
- CORS protection
- Security headers with Helmet
- Protected API routes
- Role-based access control 