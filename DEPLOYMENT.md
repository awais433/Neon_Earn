# Localhost Deployment Instructions

## Prerequisites
- Node.js 18+ 
- PostgreSQL 14+
- npm or yarn

## Step 1: Clone the Project
```bash
git clone <your-repo-url>
cd earning-platform
```

## Step 2: Install Dependencies
```bash
npm install
```

## Step 3: Set Up PostgreSQL Database

### Option A: Using Local PostgreSQL
1. Install PostgreSQL on your machine
2. Create a new database:
```bash
psql -U postgres
CREATE DATABASE earning_platform;
\q
```

### Option B: Using Free Neon Database
1. Go to https://neon.tech
2. Create a free account
3. Create a new project and database
4. Copy the connection string

## Step 4: Configure Environment Variables
Create a `.env` file in the root directory:
```env
DATABASE_URL=postgresql://username:password@localhost:5432/earning_platform
SESSION_SECRET=your-secret-key-here
JWT_SECRET=your-jwt-secret-here
```

For Neon, use the connection string from your dashboard.

## Step 5: Initialize Database
```bash
npm run db:push
```

## Step 6: Start the Application
```bash
npm run dev
```

The app will be available at http://localhost:5000

## Default Admin Login
- Username: `admin`
- Password: `ADmin_role1122@`

---

# Free Hosting Options

## 1. Replit (Current Platform)
- Already deployed and running
- Free tier available with limitations
- Easy to share via Replit URL

## 2. Railway.app
- Free tier: 500 hours/month
- Built-in PostgreSQL database
- One-click deployment from GitHub
```bash
# Connect GitHub repo and deploy
railway init
railway add postgres
railway up
```

## 3. Render.com
- Free tier for web services (spins down after inactivity)
- Free PostgreSQL for 90 days
- Steps:
  1. Connect GitHub repository
  2. Create a Web Service (select Node.js)
  3. Create a PostgreSQL database
  4. Add DATABASE_URL to environment variables
  5. Build command: `npm install && npm run build`
  6. Start command: `npm start`

## 4. Vercel + Neon
- Vercel: Free for frontend hosting
- Neon: Free PostgreSQL database (always-free tier)
- Requires serverless functions adapter for Express

## 5. Fly.io
- Free tier: 3 shared VMs
- Built-in PostgreSQL
```bash
flyctl launch
flyctl postgres create
flyctl deploy
```

## 6. Cyclic.sh
- Free tier for Node.js apps
- Bring your own database (use Neon free tier)
- Connect GitHub and deploy

---

# Production Recommendations

1. **Change Default Passwords**: Update admin password immediately
2. **Environment Variables**: Use secure, random secrets
3. **HTTPS**: All hosting options above provide free SSL
4. **Database Backups**: Enable automated backups on your database provider
5. **Rate Limiting**: Consider adding express-rate-limit for API protection
