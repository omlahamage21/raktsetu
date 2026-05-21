# RaktSetu Blood Bank Management System - System Architecture

## Architecture Overview

```
┌─────────────────────────────────────────────────────────────┐
│                        Frontend (React)                       │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐    │
│  │   Pages  │  │Components│  │  Context │  │   API    │    │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘    │
└───────────────────────────┬──────────────────────────────────┘
                            │ HTTP/REST API
┌───────────────────────────▼──────────────────────────────────┐
│                    Backend (Node.js/Express)                   │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐   │
│  │  Routes  │  │Controllers│  │ Services │  │Middleware│   │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘   │
└───────────────────────────┬──────────────────────────────────┘
                            │ SQL Queries
┌───────────────────────────▼──────────────────────────────────┐
│                    Database (MySQL)                            │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐   │
│  │  Admins  │  │  Donors  │  │ Patients │  │  Stock   │   │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘   │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐   │
│  │Requests │  │ Hospitals│  │  Camps   │  │Notifications│  │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘   │
└──────────────────────────────────────────────────────────────┘
```

## Technology Stack

### Frontend
- **Framework**: React 18.3.1
- **Routing**: React Router DOM 6.26.1
- **HTTP Client**: Axios 1.7.4
- **UI**: Tailwind CSS 3.4.17
- **Icons**: Lucide React
- **Notifications**: React Hot Toast

### Backend
- **Runtime**: Node.js
- **Framework**: Express 4.18.2
- **Database**: MySQL 8.0 (mysql2 3.6.5)
- **Authentication**: JWT (jsonwebtoken 9.0.2)
- **Password Hashing**: bcryptjs 2.4.3
- **Validation**: express-validator 7.0.1
- **Security**: Helmet 7.1.0
- **CORS**: cors 2.8.5
- **Logging**: Morgan 1.10.0

### Database
- **RDBMS**: MySQL 8.0
- **Connection Pooling**: mysql2 Promise Pool

## API Endpoints Structure

```
/api
├── /auth
│   ├── POST /admin/login
│   ├── POST /donor/register
│   ├── POST /donor/login
│   ├── POST /patient/register
│   ├── POST /patient/login
│   └── POST /forgot-password
│
├── /admin
│   ├── GET /dashboard
│   ├── GET /donors
│   ├── GET /patients
│   ├── GET /requests
│   ├── PUT /requests/:id
│   ├── GET /stock
│   ├── POST /stock/add
│   ├── POST /stock/deduct
│   └── PUT /stock/set
│
├── /camps
│   ├── GET /
│   ├── GET /stats/summary
│   ├── GET /upcoming
│   ├── GET /past
│   ├── POST /
│   ├── PUT /:id
│   └── DELETE /:id
│
├── /public
│   ├── GET /stock/search
│   └── GET /camps
│
└── /hospitals
    ├── POST /request
    └── GET /requests
```

## Security Features

1. **Authentication**
   - JWT-based token authentication
   - Password hashing with bcrypt (12 rounds)
   - Token expiration (24 hours default)

2. **Authorization**
   - Role-based access control (Admin, Donor, Patient)
   - Protected routes with middleware
   - Token validation on each request

3. **Security Headers**
   - Helmet.js for security headers
   - CORS configuration
   - Input validation and sanitization

4. **Password Reset**
   - OTP-based password reset
   - Time-limited OTP (10 minutes)
   - Secure OTP hashing

## Data Flow

### Authentication Flow
```
User → Frontend → API (/auth/login) → Controller → Database
                                    ↓
                              JWT Token ← Response
                                    ↓
                            Store in localStorage
```

### Request Flow
```
Patient → Create Request → API → Controller → Service
                                              ↓
                                        Database (Insert)
                                              ↓
                                        Notification (Admin)
                                              ↓
                                    Admin Approves → Stock Deduction
```

### Stock Management Flow
```
Admin → Update Stock → API → Controller → Service
                                      ↓
                                Database (Transaction)
                                      ↓
                            Check Low Stock Threshold
                                      ↓
                            Send Notification if Low
```

## Error Handling

- **Frontend**: Try-catch blocks with user-friendly error messages
- **Backend**: Centralized error middleware
- **Database**: Transaction rollback on errors
- **Validation**: Express-validator for input validation

## Deployment Architecture

```
┌─────────────┐
│   Client    │
│  Browser    │
└──────┬──────┘
       │
       │ HTTPS
       │
┌──────▼──────┐
│   Frontend  │
│   (Port 3000)│
└──────┬──────┘
       │
       │ HTTP
       │
┌──────▼──────┐
│   Backend   │
│   (Port 5000)│
└──────┬──────┘
       │
       │ MySQL Protocol
       │
┌──────▼──────┐
│   Database  │
│  (Port 3306)│
└─────────────┘
```

