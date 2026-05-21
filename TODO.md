# RaktSetu Local Development Setup &amp; Improvements (Docker Removed)

## Current Progress
Updated after each step.

## Phase 1: Environment Setup (Local Node + MySQL)
- [ ] Step 1: Verify Node.js/npm installed (`node --version`, `npm --version`)
- [ ] Step 2: Install MySQL 8 locally if needed, create DB &#39;raktsetu&#39;
- [x] Step 3: Base schema ✓
- [ ] Step 3.2: **BLOOD BANK FIX** `mysql -u root -p raktsetu < database/schema_complete.sql` then `rs` backend
- [ ] Step 4: Copy backend/.env.example to backend/.env, edit DB creds
- [ ] Step 5: `cd backend &amp;&amp; npm i &amp;&amp; npm run dev` (localhost:5000)
- [ ] Step 6: `cd frontend &amp;&amp; npm i &amp;&amp; npm run dev` (localhost:5173 or 3000)
- [ ] Step 7: Test admin login localhost:3000/admin/login (admin@raktsetu.in / admin123)

## Phase 2: Cleanup Docker Files
- [ ] Remove docker-compose*.yml, DOCKER*.md/.dockerignore, backend/frontend/*Dockerfile*
- [ ] Remove frontend/build/

Phase 3: Perfect Navbar/UI
- [x] Update Navbar.jsx sticky + dark mode ready
- [ ] tailwind.config.js (darkMode, custom colors)
- [ ] App.jsx theme toggle
- [ ] Consistent loaders/polish pages

## Phase 4: Test Workflow
- [ ] Donor reg/search/request/camps
- [ ] Patient/hospital/bloodbank/admin flows
- [ ] Fix broken routes

## Phase 5: Final Optimizations
- [ ] PWA, accessibility
- [ ] Complete!

**Progress:**
Phase 1:
- [x] Step 1 ✓
- [ ] Step 2: **MySQL MISSING** Download/install MySQL 8 or XAMPP from https://www.apachefriends.org (easy)
  Run: mysql.exe -u root -p
  CREATE DATABASE raktsetu;
  mysql -u root -p raktsetu < database/raktsetu.sql
  Update backend/.env DB_PASS=yourpassword
- [ ] Steps 3-7

