# 🩸 RaktSetu - Blood Bank Management System

## 📖 What is RaktSetu?

**RaktSetu** is a comprehensive blood bank management system designed to streamline the process of blood donation, inventory management, and patient blood requests. The platform connects donors, patients, hospitals, and administrators in a unified ecosystem to ensure efficient blood supply management.

### Key Objectives:
- Bridge the gap between blood donors and patients in need
- Manage blood inventory efficiently with real-time tracking
- Facilitate hospital blood requests and approvals
- Organize and promote blood donation camps
- Provide a centralized platform for all blood bank operations

---

## ✨ Features

### 🔐 **Authentication & User Management**
- **Three User Roles**: Admin, Donor, and Patient
- Secure JWT-based authentication
- Password hashing with bcrypt
- Role-based access control
- Protected routes and API endpoints

### 👥 **For Donors**
- Registration and profile management
- View donation history
- Track blood group and eligibility
- Update personal information
- See upcoming blood donation camps

### 🏥 **For Patients**
- Search for blood donors by blood group and location
- Request blood with urgency levels
- Track request status (Pending/Approved/Rejected/Completed)
- View blood stock availability
- Access patient dashboard

### 👨‍💼 **For Administrators**
- Comprehensive admin dashboard with statistics
- Manage donors (view, filter, deactivate)
- Approve/reject patient and hospital requests
- Manage blood stock (add, deduct, set quantities)
- Create and manage blood donation camps
- View system-wide statistics and reports
- Low stock alerts and notifications

### 🏥 **For Hospitals**
- Register and submit blood requests
- Track request status
- Receive notifications on request updates

### 🩸 **Blood Stock Management**
- Real-time inventory tracking for all blood groups (A+, A-, B+, B-, AB+, AB-, O+, O-)
- Add, deduct, or set blood units
- Low stock threshold alerts
- Automatic stock deduction on request approval

### 🏕️ **Blood Donation Camps**
- Create and manage donation camps
- View upcoming and past camps
- Filter and search camps by location, date, and organizer
- Public camp explorer page

---

## 🛠️ Technology Stack

### Backend
- **Node.js** - JavaScript runtime
- **Express.js** - Web framework
- **MySQL** - Relational database
- **JWT** - Authentication tokens
- **bcryptjs** - Password hashing
- **CORS** - Cross-origin resource sharing
- **Helmet** - Security headers

### Frontend
- **React.js** - UI framework
- **React Router** - Client-side routing
- **Tailwind CSS** - Utility-first CSS framework
- **Axios** - HTTP client
- **React Hot Toast** - Notification system
- **Lucide React** - Icon library

---

## 📋 Prerequisites

Before you begin, ensure you have the following installed on your system:

- **Node.js** (v18 or higher) - [Download here](https://nodejs.org/)
- **npm** (v9 or higher) - Comes with Node.js
- **MySQL** (v8 or higher) - [Download here](https://dev.mysql.com/downloads/mysql/)
- **Git** (optional) - For version control

---

## 🚀 How to Run the Project

### Step 1: Clone or Navigate to the Project

If you have the project in a Git repository:
```bash
git clone <repository-url>
cd om
```

If you already have the project folder, navigate to it:
```bash
cd om
```

### Step 2: Install Dependencies

#### Install Backend Dependencies
```bash
cd backend
npm install
```

#### Install Frontend Dependencies
```bash
cd ../frontend
npm install
```

### Step 3: Set Up the Database

#### Option A: Using the Setup Script (Recommended)
```bash
cd ../backend
node scripts/setupAdmin.js
```

This script will:
- Connect to MySQL
- Create the `raktsetu` database if it doesn't exist
- Set up all required tables
- Create the admin user with username: `admin` and password: `admin`

#### Option B: Manual Database Setup

1. **Start MySQL Server**
   - Ensure MySQL service is running
   - On Windows: MySQL service should be running automatically
   - Check: `mysql --version`

2. **Create Database and Import Schema**
   ```bash
   mysql -u root -p < database/raktsetu.sql
   ```

### Step 4: Configure Environment Variables

#### Backend Configuration

Navigate to `backend` folder and create/update `.env` file:

```env
# Server Configuration
PORT=5000
NODE_ENV=development

# Database Configuration
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=root
DB_NAME=raktsetu

# JWT Configuration
JWT_SECRET=your_jwt_secret_key_here
JWT_EXPIRES_IN=24h

# CORS Configuration
CORS_ORIGIN=http://localhost:3000

# Stock Configuration
LOW_STOCK_THRESHOLD=15

# SMTP Configuration (Optional - for email notifications)
SMTP_HOST=smtp.example.com
SMTP_PORT=587
SMTP_USER=your_smtp_user
SMTP_PASS=your_smtp_password
SMTP_FROM=no-reply@raktsetu.com
```

**Note**: Update `DB_PASSWORD` with your MySQL root password. If your MySQL root user has no password, leave it empty: `DB_PASSWORD=`

#### Frontend Configuration

The frontend is configured to proxy API requests to `http://localhost:5000` by default. No additional configuration needed unless you're running the backend on a different port.

### Step 5: Start the Development Servers

You need to run both the backend and frontend servers simultaneously. Open **two separate terminal windows**.

#### Terminal 1: Start Backend Server
```bash
cd backend
npm start
```

The backend will start on `http://localhost:5000`
- Health check endpoint: `http://localhost:5000/health`
- API base URL: `http://localhost:5000/api`

#### Terminal 2: Start Frontend Server
```bash
cd frontend
npm start
```

The frontend will automatically open in your browser at `http://localhost:3000`

### Step 6: Verify Everything is Working

1. **Check Backend Health**
   - Visit: `http://localhost:5000/health`
   - Should return: `{"success":true,"message":"RaktSetu API is running",...}`

2. **Test Admin Login**
   - Go to: `http://localhost:3000`
   - Navigate to Admin Login
   - Use credentials:
     - **Username**: `admin`
     - **Password**: `admin`

3. **Check Database Connection**
   - Backend console should show: `✅ Database connected successfully`

---

## 🔑 Default Credentials

### Admin Account
- **Username**: `admin`
- **Password**: `admin`
- **Email**: `admin@raktsetu.in`

### Creating Additional Users

#### Donor Account
- Register via: `http://localhost:3000/donor/register`
- Or use the Donor Login page

#### Patient Account
- Register via: `http://localhost:3000/patient/register`
- Or use the Patient Login page

---

## 📱 Application URLs

Once both servers are running:

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5000
- **Backend Health Check**: http://localhost:5000/health
- **API Documentation**: Check `PROJECT_STRUCTURE.md` for full API endpoints

---

## 🗂️ Project Structure

```
om/
├── backend/              # Backend Express API
│   ├── config/          # Database configuration
│   ├── controllers/     # Route handlers
│   ├── middleware/      # Authentication middleware
│   ├── routes/          # API routes
│   ├── services/        # Business logic
│   ├── utils/           # Utility functions
│   ├── scripts/         # Setup scripts
│   ├── server.js        # Server entry point
│   └── .env             # Environment variables
│
├── frontend/            # React frontend application
│   ├── public/          # Static files
│   ├── src/
│   │   ├── components/  # Reusable components
│   │   ├── context/     # React context (Auth)
│   │   ├── pages/       # Page components
│   │   └── api.js       # API configuration
│   └── package.json
│
├── database/            # Database schema
│   └── raktsetu.sql     # MySQL schema file
│
└── starter.md           # This file
```

---

## 🐛 Troubleshooting

### Backend Issues

**Problem**: `Database connection failed`
- **Solution**: 
  1. Check if MySQL service is running
  2. Verify database credentials in `backend/.env`
  3. Ensure database `raktsetu` exists
  4. Run `node backend/scripts/setupAdmin.js` again

**Problem**: `Port 5000 already in use`
- **Solution**: 
  1. Change `PORT` in `backend/.env` to another port (e.g., 5001)
  2. Update frontend proxy in `frontend/package.json` if needed

**Problem**: `Access denied for user 'root'@'localhost'`
- **Solution**: 
  1. Check MySQL root password
  2. Update `DB_PASSWORD` in `backend/.env`
  3. If no password, use: `DB_PASSWORD=`

### Frontend Issues

**Problem**: `Port 3000 already in use`
- **Solution**: 
  1. Press `Y` when prompted to use a different port
  2. Or manually set `PORT=3001` in `frontend/.env`

**Problem**: `Cannot connect to backend API`
- **Solution**: 
  1. Ensure backend server is running on port 5000
  2. Check `CORS_ORIGIN` in `backend/.env` matches frontend URL
  3. Verify network connectivity

### Database Issues

**Problem**: `Database 'raktsetu' doesn't exist`
- **Solution**: Run `node backend/scripts/setupAdmin.js`

**Problem**: `Table doesn't exist`
- **Solution**: 
  1. Run `mysql -u root -p < database/raktsetu.sql`
  2. Or run the setup script again

---

## 📚 Additional Resources

- **Project Structure**: See `PROJECT_STRUCTURE.md` for detailed API documentation
- **README**: See `README.md` for more information about the project
- **API Collection**: Import `postman/RaktSetu.postman_collection.json` into Postman for API testing

---

## 🎯 Quick Commands Reference

```bash
# Install dependencies
cd backend && npm install
cd ../frontend && npm install

# Set up database and admin user
cd backend && node scripts/setupAdmin.js

# Start backend (Terminal 1)
cd backend && npm start

# Start frontend (Terminal 2)
cd frontend && npm start

# Check backend health
curl http://localhost:5000/health

# Access frontend
# Open browser: http://localhost:3000
```

---

## 🔄 Development Workflow

1. **Make Changes**: Edit files in `backend/` or `frontend/`
2. **Backend**: Server will need manual restart (or use `npm run dev` with nodemon)
3. **Frontend**: React will auto-reload on file changes
4. **Database Changes**: Update `database/raktsetu.sql` and re-import if needed

---

## 🎉 Success Indicators

You'll know everything is working correctly when:

✅ Backend shows: `✅ Database connected successfully`  
✅ Backend shows: `🚀 RaktSetu API server running on port 5000`  
✅ Frontend opens automatically in browser  
✅ Admin login works with username: `admin`, password: `admin`  
✅ You can see the admin dashboard after login  

---

## 📞 Need Help?

If you encounter any issues:
1. Check the **Troubleshooting** section above
2. Verify all prerequisites are installed
3. Check server console logs for error messages
4. Ensure MySQL service is running
5. Verify environment variables are correct

---

**Happy Coding! 🚀**

