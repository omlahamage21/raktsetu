# RaktSetu Blood Bank Management System - Documentation

## 📋 Overview

RaktSetu is a comprehensive blood bank management system that facilitates blood donation, stock management, and blood requests between donors, patients, hospitals, and administrators.

## 📁 Documentation Files

1. **[ERD_Diagram.md](./ERD_Diagram.md)** - Entity Relationship Diagram showing database schema and relationships
2. **[UseCase_Diagram.md](./UseCase_Diagram.md)** - Use case diagrams for all system actors
3. **[System_Architecture.md](./System_Architecture.md)** - System architecture and technology stack

## 🚀 Quick Start

### Prerequisites
- Node.js ≥ 18
- MySQL ≥ 8
- npm ≥ 9

### Running the Project

1. **Start Backend**:
   ```bash
   cd backend
   npm run dev
   ```
   Backend runs on: `http://localhost:5000`

2. **Start Frontend**:
   ```bash
   cd frontend
   npm start
   ```
   Frontend runs on: `http://localhost:3000`

## 🔐 Default Credentials

- **Admin**: 
  - Username: `admin`
  - Password: `admin123`
  - Email: `admin@raktsetu.in`

## 📊 System Features

### Admin Features
- Dashboard with statistics
- Manage donors, patients, hospitals
- Stock management (add, deduct, set)
- Approve/reject blood requests
- Manage blood donation camps
- View notifications

### Donor Features
- Register and login
- View donation history
- Browse upcoming camps
- Check blood availability
- Update profile

### Patient Features
- Register and login
- Request blood
- Track request status
- Search blood availability
- View camps

### Hospital Features
- Submit blood requests
- Track request status
- Receive notifications

### Public Features
- Search blood stock
- View upcoming/past camps
- Access information pages

## 🗄️ Database Schema

The system uses MySQL with the following main tables:
- `admins` - Administrator accounts
- `donors` - Blood donor information
- `patients` - Patient information
- `hospitals` - Hospital details
- `stock` - Blood inventory
- `requests` - Patient blood requests
- `hospital_requests` - Hospital blood requests
- `camps` - Blood donation camps
- `donation_history` - Donor donation records
- `notifications` - System notifications
- `admin_otps` - Password reset OTPs

## 🔧 Recent Fixes

1. ✅ Fixed admin login password hash
2. ✅ Fixed camps date comparison logic
3. ✅ Fixed past camps status filter
4. ✅ Improved error handling
5. ✅ Enhanced date formatting in camp service

## 📝 API Documentation

See the Postman collection: `postman/RaktSetu.postman_collection.json`

## 🎨 UI/UX

- Modern React interface with Tailwind CSS
- Responsive design
- Toast notifications
- Loading states
- Error handling

## 🔒 Security

- JWT authentication
- Password hashing (bcrypt)
- Role-based access control
- Input validation
- SQL injection protection
- CORS configuration

## 📞 Support

For issues or questions, refer to the main [README.md](../README.md) file.

