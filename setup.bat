@echo off
echo 🚀 Setting up RaktSetu Blood Bank Management System
echo ==================================================

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed. Please install Node.js first.
    pause
    exit /b 1
)

REM Check if MySQL is installed
mysql --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ MySQL is not installed. Please install MySQL first.
    pause
    exit /b 1
)

echo ✅ Prerequisites check passed

REM Create .env file for backend
echo 📝 Creating backend environment file...
if not exist "backend\.env" (
    copy "backend\env.example" "backend\.env"
    echo ✅ Created backend\.env file
    echo ⚠️  Please edit backend\.env with your database credentials
) else (
    echo ✅ backend\.env already exists
)

REM Install backend dependencies
echo 📦 Installing backend dependencies...
cd backend
call npm install
if %errorlevel% neq 0 (
    echo ❌ Failed to install backend dependencies
    pause
    exit /b 1
)
echo ✅ Backend dependencies installed
cd ..

REM Install frontend dependencies
echo 📦 Installing frontend dependencies...
cd frontend
call npm install
if %errorlevel% neq 0 (
    echo ❌ Failed to install frontend dependencies
    pause
    exit /b 1
)
echo ✅ Frontend dependencies installed
cd ..

echo.
echo 🎉 Setup completed successfully!
echo.
echo 📋 Next steps:
echo 1. Import the database schema:
echo    mysql -u root -p ^< database\raktsetu.sql
echo.
echo 2. Configure your database credentials in backend\.env
echo.
echo 3. Start the backend server:
echo    cd backend ^&^& npm start
echo.
echo 4. Start the frontend development server:
echo    cd frontend ^&^& npm start
echo.
echo 🌐 The application will be available at:
echo    Frontend: http://localhost:3000
echo    Backend API: http://localhost:5000
echo.
echo 🔐 Default admin credentials:
echo    Username: admin
echo    Password: admin123
echo.
echo 📞 For support, contact: support@raktsetu.com
pause 