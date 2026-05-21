# RaktSetu - Blood Donation Management System

A production-ready blood bank management platform similar to e-RaktKosh. Connect donors, patients, blood banks, and hospitals in one unified system.

## Features

- **Authentication**: Admin, Blood Bank, Donor, Patient roles with JWT
- **Donor Management**: Registration, profile, donation history, eligibility check
- **Blood Bank Management**: Register, manage inventory (Whole Blood, Plasma, Platelets, RBC)
- **Blood Search**: Search by blood group, city, blood bank (e-RaktKosh style)
- **Blood Request System**: Patient/hospital requests with status tracking
- **Donation Camps**: Create, manage, and register for camps
- **Admin Dashboard**: Full system monitoring and statistics

## Tech Stack

- **Frontend**: React 18, Vite, TailwindCSS, React Router, Axios
- **Backend**: Node.js, Express, MySQL2, JWT, bcrypt
- **Database**: MySQL 8
- **Containerization**: Docker, Docker Compose

## Quick Start (Docker)

```bash
# Clone and enter project
cd Raktsetu

# Copy environment file
cp .env.example .env

# Start all services
docker-compose up -d

# Run database migration (blood_banks, blood_inventory)
docker exec -i raktsetu-mysql mysql -uroot -prootpassword raktsetu < database/schema_complete.sql
```

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5000
- **MySQL**: localhost:3306

### Default Credentials

- **Admin**: admin@raktsetu.in / password: `admin123` (check seed data)
- **Blood Bank**: Register at `/blood-bank/register`

## Local Development

### Prerequisites

- Node.js 18+
- MySQL 8
- npm or yarn

### Backend

```bash
cd backend
cp .env.example .env
# Edit .env with your MySQL credentials
npm install
npm run dev
```

### Frontend

```bash
cd frontend
npm install
npm run dev
```

### Database Setup

```bash
mysql -u root -p < database/raktsetu.sql
mysql -u root -p raktsetu < database/schema_complete.sql
```

## Project Structure

```
Raktsetu/
├── backend/
│   ├── config/         # Database config
│   ├── controllers/    # Route handlers
│   ├── middleware/     # Auth, rate limiting
│   ├── routes/         # API routes
│   ├── services/       # Business logic
│   ├── utils/          # Helpers, logger
│   └── server.js
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   ├── context/
│   │   ├── pages/
│   │   └── main.jsx
│   └── vite.config.js
├── database/
│   ├── raktsetu.sql       # Base schema + seed
│   └── schema_complete.sql # blood_banks, blood_inventory
├── docker-compose.yml
└── README.md
```

## API Endpoints

| Prefix | Description |
|--------|-------------|
| `/api/auth` | Login, register (admin, donor, patient, blood-bank) |
| `/api/admin` | Admin dashboard, donors, requests, stock, camps |
| `/api/donor` | Donor profile, history, camp registration |
| `/api/patient` | Search, request blood, profile |
| `/api/blood-bank` | Blood bank profile, inventory management |
| `/api/public` | Public blood search, camps list |
| `/api/camps` | Donation camps CRUD |
| `/api/hospitals` | Hospital blood requests |

## Environment Variables

| Variable | Description |
|----------|-------------|
| `DB_HOST`, `DB_PORT`, `DB_USER`, `DB_PASS`, `DB_NAME` | MySQL connection |
| `JWT_SECRET` | Secret for JWT signing (change in production) |
| `CORS_ORIGIN` | Allowed frontend origin |
| `VITE_API_URL` | Frontend API base (empty = use proxy) |

## Production Deployment

1. Set `NODE_ENV=production`
2. Use a strong `JWT_SECRET`
3. Configure proper `CORS_ORIGIN`
4. Use managed MySQL or persistent Docker volumes
5. Enable HTTPS (nginx/reverse proxy)
6. Configure SMTP for password reset emails

## License

MIT
