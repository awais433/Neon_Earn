# ProfitWave Deployment Guide

Complete step-by-step instructions to deploy ProfitWave on free hosting platforms.

---

## Table of Contents
1. [Install on Local PC (Windows/Mac/Linux)](#install-on-local-pc-windowsmaclinux)
2. [Option 1: Oracle Cloud VPS (Recommended)](#option-1-oracle-cloud-vps-recommended)
3. [Option 2: Vercel + External Cron](#option-2-vercel--external-cron)
4. [Free Domain Setup](#free-domain-setup)
5. [Free SSL Certificate](#free-ssl-certificate)
6. [Environment Variables](#environment-variables)

---

## Install on Local PC (Windows/Mac/Linux)

This section explains how to run ProfitWave on your personal computer for development and testing.

### Prerequisites

Before starting, install these tools on your computer:

| Tool | Download Link | Purpose |
|------|---------------|---------|
| **Node.js 20 LTS** | https://nodejs.org | JavaScript runtime |
| **Git** | https://git-scm.com | Version control |
| **VS Code** | https://code.visualstudio.com | Code editor |
| **PostgreSQL** (Optional) | https://postgresql.org | Local database |

---

### Step 1: Install Node.js

**Windows:**
1. Go to https://nodejs.org
2. Download "LTS" version (20.x)
3. Run installer, click Next through all steps
4. Restart your computer

**Mac:**
```bash
# Using Homebrew
brew install node@20
```

**Linux (Ubuntu/Debian):**
```bash
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs
```

**Verify installation:**
```bash
node -v    # Should show v20.x.x
npm -v     # Should show 10.x.x
```

---

### Step 2: Install Git

**Windows:**
1. Go to https://git-scm.com
2. Download and install
3. Use default options

**Mac:**
```bash
brew install git
```

**Linux:**
```bash
sudo apt install git -y
```

---

### Step 3: Download Project Files

**Option A: Download from Replit (before account closes)**
1. In Replit, click the 3 dots menu (⋮)
2. Click "Download as zip"
3. Extract to a folder like `C:\Projects\profitwave`

**Option B: Clone from GitHub (if uploaded)**
```bash
git clone https://github.com/your-username/profitwave.git
cd profitwave
```

---

### Step 4: Install Dependencies

Open terminal/command prompt in the project folder:

**Windows (Command Prompt):**
```cmd
cd C:\Projects\profitwave
npm install
```

**Mac/Linux:**
```bash
cd ~/Projects/profitwave
npm install
```

This installs all required packages (takes 2-5 minutes).

---

### Step 5: Create Environment File

Create a file named `.env` in the project root folder:

**Windows (using Notepad):**
1. Open Notepad
2. Add the content below
3. Save as `.env` (not `.env.txt`)
4. Make sure "Save as type" is "All Files"

**Mac/Linux:**
```bash
nano .env
```

**Content of .env file:**
```env
# Database (use your Neon cloud database)
NEON_DATABASE_URL=postgresql://neondb_owner:npg_XbH3gZVoe5yu@ep-shy-bird-aht9288u-pooler.c-3.us-east-1.aws.neon.tech/neondb?sslmode=require

# Or use local PostgreSQL (see Step 6 for setup)
# DATABASE_URL=postgresql://postgres:password@localhost:5432/profitwave

# Security Keys (change these!)
JWT_SECRET=your-super-secret-jwt-key-change-this-123
SESSION_SECRET=your-session-secret-key-change-this-456

# Environment
NODE_ENV=development
```

**Important:** Replace the database URL with your actual Neon database URL.

---

### Step 6: Local Database Setup (Optional)

Skip this if you're using Neon cloud database.

**Install PostgreSQL:**

**Windows:**
1. Download from https://postgresql.org/download/windows/
2. Install with default options
3. Set password for postgres user (remember it!)

**Mac:**
```bash
brew install postgresql@15
brew services start postgresql@15
```

**Linux:**
```bash
sudo apt install postgresql postgresql-contrib -y
sudo systemctl start postgresql
```

**Create Database:**
```bash
# Login to PostgreSQL
psql -U postgres

# Create database
CREATE DATABASE profitwave;

# Exit
\q
```

**Update .env file:**
```env
DATABASE_URL=postgresql://postgres:your-password@localhost:5432/profitwave
```

**Push schema to database:**
```bash
npm run db:push
```

---

### Step 7: Run the Application

**Development mode (with hot reload):**
```bash
npm run dev
```

**Production mode:**
```bash
npm run build
npm start
```

**Access the app:**
- Open browser: http://localhost:5000
- Admin login: username `admin`, password `ADmin_role1122@`

---

### Step 8: VS Code Setup (Recommended)

1. Open VS Code
2. File → Open Folder → Select profitwave folder
3. Install recommended extensions when prompted

**Useful VS Code Extensions:**
- ESLint
- Prettier
- Tailwind CSS IntelliSense
- TypeScript + JavaScript

---

### Project Structure

```
profitwave/
├── client/                 # Frontend (React)
│   ├── src/
│   │   ├── components/    # UI components
│   │   ├── pages/         # Page components
│   │   ├── hooks/         # Custom React hooks
│   │   └── lib/           # Utilities
│   └── index.html
├── server/                 # Backend (Express)
│   ├── routes.ts          # API endpoints
│   ├── storage.ts         # Database operations
│   ├── cron.ts            # Scheduled tasks
│   └── index.ts           # Server entry
├── shared/                 # Shared code
│   └── schema.ts          # Database schema
├── .env                    # Environment variables
├── package.json            # Dependencies
└── DEPLOYMENT_GUIDE.md     # This file
```

---

### Common Commands

| Command | Purpose |
|---------|---------|
| `npm install` | Install dependencies |
| `npm run dev` | Start development server |
| `npm run build` | Build for production |
| `npm start` | Start production server |
| `npm run db:push` | Push schema to database |

---

### File Changes for Local Development

**No changes required!** The app works on local PC with the same code.

Just make sure:
1. `.env` file has correct database URL
2. Node.js 20+ is installed
3. All npm packages are installed

---

### Troubleshooting Local Setup

**Error: "Cannot find module"**
```bash
rm -rf node_modules
npm install
```

**Error: "EACCES permission denied"**
```bash
# Mac/Linux
sudo chown -R $(whoami) ~/.npm
npm install
```

**Error: "Port 5000 already in use"**
```bash
# Windows
netstat -ano | findstr :5000
taskkill /PID <PID> /F

# Mac/Linux
lsof -i :5000
kill -9 <PID>
```

**Error: "Database connection failed"**
- Check .env file has correct DATABASE_URL
- Make sure PostgreSQL is running
- Verify database name and password

**Error: "TypeScript errors"**
```bash
npm run build
# If errors persist, check the error messages
```

---

### Testing the App Locally

1. **Start the app:** `npm run dev`
2. **Open browser:** http://localhost:5000
3. **Login as admin:** admin / ADmin_role1122@
4. **Create test user:** Register a new account
5. **Test features:**
   - Create packages (Admin → Packages)
   - Add payment methods (Admin → Payments)
   - Make a test payment
   - Check daily rewards

---

## Option 1: Oracle Cloud VPS (Recommended)

**Best for:** 24/7 free hosting with cron jobs support

### What You Get FREE:
- 2 VM instances (1GB RAM each or 24GB ARM)
- 200GB storage
- 10TB bandwidth/month
- Runs forever, no time limit

### Step 1: Create Oracle Cloud Account

1. Go to https://cloud.oracle.com/free
2. Click "Start for free"
3. Fill in your details
4. Add credit card (for verification only - won't charge)
5. Select home region (closest to your users)
6. Complete registration

### Step 2: Create Virtual Machine

1. Login to Oracle Cloud Console
2. Go to **Compute** → **Instances**
3. Click **Create Instance**
4. Configure:
   - **Name:** profitwave-server
   - **Image:** Ubuntu 22.04
   - **Shape:** VM.Standard.E2.1.Micro (Always Free)
   - **Networking:** Create new VCN or use default
5. **Add SSH Keys:**
   - Select "Generate a key pair for me"
   - Download both private and public keys
   - Save them safely!
6. Click **Create**
7. Wait for instance to be "Running"
8. Copy the **Public IP Address**

### Step 3: Connect to Server

**Windows (using PuTTY):**
1. Download PuTTY from https://putty.org
2. Convert private key to .ppk using PuTTYgen
3. Open PuTTY:
   - Host: your-public-ip
   - Port: 22
   - Connection → SSH → Auth → Browse for .ppk file
4. Click Open

**Mac/Linux (Terminal):**
```bash
chmod 400 your-private-key.key
ssh -i your-private-key.key ubuntu@your-public-ip
```

### Step 4: Install Node.js

```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install Node.js 20
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs

# Verify installation
node -v
npm -v
```

### Step 5: Install PM2 (Process Manager)

```bash
sudo npm install -g pm2
```

### Step 6: Install Git

```bash
sudo apt install git -y
```

### Step 7: Clone Your Project

**Option A: From GitHub**
```bash
cd ~
git clone https://github.com/your-username/profitwave.git
cd profitwave
```

**Option B: Upload via SCP (from your local computer)**
```bash
# Run this on your LOCAL computer, not the server
scp -i your-private-key.key -r ./your-project-folder/* ubuntu@your-public-ip:~/profitwave/
```

### Step 8: Configure Environment Variables

```bash
cd ~/profitwave
nano .env
```

Add these lines:
```env
NEON_DATABASE_URL=postgresql://neondb_owner:your-password@your-host.neon.tech/neondb?sslmode=require
JWT_SECRET=your-secret-key-here
SESSION_SECRET=your-session-secret-here
NODE_ENV=production
```

Press `Ctrl+X`, then `Y`, then `Enter` to save.

### Step 9: Install Dependencies & Build

```bash
npm install
npm run build
```

### Step 10: Start Application with PM2

```bash
# Start the application
pm2 start npm --name "profitwave" -- start

# Save PM2 configuration
pm2 save

# Setup auto-start on server reboot
pm2 startup
# Copy and run the command it shows you
```

### Step 11: Open Firewall Ports

**In Oracle Cloud Console:**
1. Go to **Networking** → **Virtual Cloud Networks**
2. Click your VCN
3. Click **Security Lists** → **Default Security List**
4. Click **Add Ingress Rules**
5. Add these rules:

| Source CIDR | Protocol | Port | Description |
|-------------|----------|------|-------------|
| 0.0.0.0/0 | TCP | 80 | HTTP |
| 0.0.0.0/0 | TCP | 443 | HTTPS |
| 0.0.0.0/0 | TCP | 5000 | App Port |

**On the server (iptables):**
```bash
sudo iptables -I INPUT 6 -m state --state NEW -p tcp --dport 80 -j ACCEPT
sudo iptables -I INPUT 6 -m state --state NEW -p tcp --dport 443 -j ACCEPT
sudo iptables -I INPUT 6 -m state --state NEW -p tcp --dport 5000 -j ACCEPT
sudo netfilter-persistent save
```

### Step 12: Install Nginx (Reverse Proxy)

```bash
sudo apt install nginx -y
```

Configure Nginx:
```bash
sudo nano /etc/nginx/sites-available/profitwave
```

Add this configuration:
```nginx
server {
    listen 80;
    server_name your-domain.com;  # or your IP address

    location / {
        proxy_pass http://localhost:5000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_cache_bypass $http_upgrade;
    }
}
```

Enable the site:
```bash
sudo ln -s /etc/nginx/sites-available/profitwave /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl restart nginx
```

### Step 13: Access Your App

Your app is now live at:
- `http://your-public-ip` (via Nginx)
- `http://your-public-ip:5000` (direct)

---

## Option 2: Vercel + External Cron

**Best for:** Easy deployment, but requires external cron service

### Limitations:
- Serverless functions (10 second timeout)
- Cron jobs need external service
- Good for low-traffic apps

### Step 1: Prepare Project for Vercel

Create `vercel.json` in project root:
```json
{
  "version": 2,
  "builds": [
    {
      "src": "dist/index.js",
      "use": "@vercel/node"
    }
  ],
  "routes": [
    {
      "src": "/(.*)",
      "dest": "dist/index.js"
    }
  ]
}
```

### Step 2: Deploy to Vercel

1. Push code to GitHub
2. Go to https://vercel.com
3. Sign up with GitHub
4. Click "New Project"
5. Import your repository
6. Add Environment Variables:
   - `NEON_DATABASE_URL`
   - `JWT_SECRET`
   - `SESSION_SECRET`
7. Deploy

### Step 3: Setup External Cron (cron-job.org)

1. Go to https://cron-job.org
2. Create free account
3. Create new cron job:
   - **URL:** `https://your-app.vercel.app/api/cron/rewards`
   - **Schedule:** Every day at 00:00
4. Create another for reward release:
   - **URL:** `https://your-app.vercel.app/api/cron/release`
   - **Schedule:** Every hour

---

## Free Domain Setup

### Option 1: DuckDNS (Recommended)

1. Go to https://www.duckdns.org
2. Login with Google/GitHub
3. Create subdomain: `yourapp.duckdns.org`
4. Point to your server IP
5. Setup auto-update on server:

```bash
# Create update script
mkdir -p ~/duckdns
nano ~/duckdns/duck.sh
```

Add:
```bash
echo url="https://www.duckdns.org/update?domains=yourapp&token=YOUR-TOKEN&ip=" | curl -k -o ~/duckdns/duck.log -K -
```

Make executable and schedule:
```bash
chmod 700 ~/duckdns/duck.sh
crontab -e
# Add this line:
*/5 * * * * ~/duckdns/duck.sh >/dev/null 2>&1
```

### Option 2: No-IP

1. Go to https://www.noip.com
2. Create free account
3. Create hostname: `yourapp.ddns.net`
4. Download and install DUC client on server

### Option 3: Freenom (Free .tk/.ml domains)

1. Go to https://www.freenom.com
2. Search for available domain
3. Register for free (12 months)
4. Point to your server IP in DNS settings

---

## Free SSL Certificate

### Using Let's Encrypt (Recommended)

```bash
# Install Certbot
sudo apt install certbot python3-certbot-nginx -y

# Get SSL certificate
sudo certbot --nginx -d yourdomain.duckdns.org

# Auto-renewal test
sudo certbot renew --dry-run
```

Certificate auto-renews every 90 days.

---

## Environment Variables

### Required Variables:

| Variable | Description | Example |
|----------|-------------|---------|
| `NEON_DATABASE_URL` | Neon PostgreSQL connection string | `postgresql://user:pass@host/db` |
| `JWT_SECRET` | Secret for JWT tokens | Random 32+ character string |
| `SESSION_SECRET` | Secret for sessions | Random 32+ character string |
| `NODE_ENV` | Environment mode | `production` |

### Get Your Neon Database URL:

1. Go to https://console.neon.tech
2. Select your project
3. Click "Connection Details"
4. Copy the connection string

---

## Useful Commands

### PM2 Commands:
```bash
pm2 list              # Show all processes
pm2 logs profitwave   # View logs
pm2 restart profitwave # Restart app
pm2 stop profitwave   # Stop app
pm2 delete profitwave # Remove app
```

### Nginx Commands:
```bash
sudo systemctl status nginx   # Check status
sudo systemctl restart nginx  # Restart
sudo nginx -t                 # Test config
```

### Update Application:
```bash
cd ~/profitwave
git pull origin main
npm install
npm run build
pm2 restart profitwave
```

---

## Troubleshooting

### App not starting:
```bash
pm2 logs profitwave --lines 50
```

### Port already in use:
```bash
sudo lsof -i :5000
sudo kill -9 <PID>
```

### Nginx not working:
```bash
sudo nginx -t
sudo tail -f /var/log/nginx/error.log
```

### Database connection failed:
- Check NEON_DATABASE_URL is correct
- Verify Neon project is active
- Check SSL mode in connection string

---

## Summary

| Platform | Cost | 24/7 | Cron Jobs | Difficulty |
|----------|------|------|-----------|------------|
| Oracle Cloud VPS | FREE | Yes | Yes | Medium |
| Vercel + cron-job.org | FREE | Yes | External | Easy |
| Render.com | FREE | 750h/mo | Yes | Easy |
| Railway.app | FREE | 500h/mo | Yes | Easy |

**Recommended:** Oracle Cloud VPS for full 24/7 free hosting with all features working.

---

## How to Make Changes After Deployment (Without Replit)

**Important:** You don't need Replit after deployment. Here are ways to edit your app:

---

### Method 1: Edit Directly on Server (Easiest)

**Best for:** Quick fixes, text changes, small updates

**Step 1:** Connect to your server
```bash
# Windows: Use PuTTY
# Mac/Linux:
ssh -i your-key.key ubuntu@your-server-ip
```

**Step 2:** Navigate to project
```bash
cd ~/profitwave
```

**Step 3:** Edit files using nano editor
```bash
# Example: Edit dashboard page
nano client/src/pages/dashboard.tsx

# Navigation in nano:
# - Arrow keys to move
# - Type to edit
# - Ctrl+O to save
# - Ctrl+X to exit
```

**Step 4:** Rebuild and restart
```bash
npm run build
pm2 restart profitwave
```

---

### Method 2: Edit on Your Local Computer (Windows/Mac)

**Best for:** Major changes, new features

**Step 1:** Download project from server to your computer

**On Windows (using WinSCP):**
1. Download WinSCP: https://winscp.net
2. Connect: Host=your-ip, Username=ubuntu, Key=your-key.ppk
3. Navigate to `/home/ubuntu/profitwave`
4. Drag files to your computer

**On Mac/Linux:**
```bash
scp -i your-key.key -r ubuntu@your-server-ip:~/profitwave ./profitwave-local
```

**Step 2:** Install VS Code on your computer
1. Download: https://code.visualstudio.com
2. Install and open
3. Open the profitwave folder

**Step 3:** Install Node.js on your computer
1. Download: https://nodejs.org (LTS version)
2. Install it

**Step 4:** Test changes locally
```bash
cd profitwave-local
npm install
npm run dev
```
Open http://localhost:5000 in browser

**Step 5:** Upload changes back to server

**Using WinSCP:** Drag files back to server

**Using SCP:**
```bash
scp -i your-key.key -r ./profitwave-local/* ubuntu@your-server-ip:~/profitwave/
```

**Step 6:** Rebuild on server
```bash
ssh -i your-key.key ubuntu@your-server-ip
cd ~/profitwave
npm run build
pm2 restart profitwave
```

---

### Method 3: Use VS Code Remote SSH (Best Experience)

**Best for:** Professional editing directly on server

**Step 1:** Install VS Code on your computer
Download: https://code.visualstudio.com

**Step 2:** Install "Remote - SSH" extension
1. Open VS Code
2. Press Ctrl+Shift+X (Extensions)
3. Search "Remote - SSH"
4. Install it

**Step 3:** Connect to your server
1. Press Ctrl+Shift+P
2. Type "Remote-SSH: Connect to Host"
3. Enter: `ubuntu@your-server-ip`
4. Select your SSH key when prompted

**Step 4:** Open project folder
1. File → Open Folder
2. Navigate to `/home/ubuntu/profitwave`
3. Click OK

**Step 5:** Edit files with full VS Code features
- Syntax highlighting
- Auto-complete
- File explorer
- Terminal

**Step 6:** After editing, open terminal in VS Code
```bash
npm run build
pm2 restart profitwave
```

---

### Method 4: Use GitHub (For Version Control)

**Best for:** Team work, backup, version history

**Step 1:** Create GitHub account
Go to https://github.com and sign up (free)

**Step 2:** Create new repository
1. Click "New Repository"
2. Name: profitwave
3. Private (recommended)
4. Create

**Step 3:** Push your code from server to GitHub
```bash
ssh -i your-key.key ubuntu@your-server-ip
cd ~/profitwave

git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/your-username/profitwave.git
git branch -M main
git push -u origin main
```

**Step 4:** Clone to your local computer
```bash
git clone https://github.com/your-username/profitwave.git
cd profitwave
npm install
```

**Step 5:** Make changes locally, then push
```bash
# After editing
git add .
git commit -m "Your changes"
git push origin main
```

**Step 6:** Pull changes on server
```bash
ssh -i your-key.key ubuntu@your-server-ip
cd ~/profitwave
git pull origin main
npm run build
pm2 restart profitwave
```

---

### Quick Reference Commands

| Task | Command |
|------|---------|
| Connect to server | `ssh -i key.key ubuntu@ip` |
| Go to project | `cd ~/profitwave` |
| Pull updates | `git pull origin main` |
| Install packages | `npm install` |
| Build app | `npm run build` |
| Restart app | `pm2 restart profitwave` |
| View logs | `pm2 logs profitwave` |
| Check status | `pm2 status` |

---

### Common Update Scenarios

#### Scenario 1: Change Package Prices
1. Edit in Replit: `client/src/pages/admin/packages.tsx`
2. Or change in Admin Panel directly (no code change needed)

#### Scenario 2: Change Design/Colors
1. Edit: `client/src/index.css`
2. Rebuild: `npm run build`
3. Restart: `pm2 restart profitwave`

#### Scenario 3: Add New Feature
1. Make changes in Replit
2. Test locally
3. Push to GitHub
4. Run update script on server

#### Scenario 4: Fix a Bug
1. SSH to server
2. Check logs: `pm2 logs profitwave`
3. Edit file: `nano path/to/file`
4. Rebuild and restart

#### Scenario 5: Update Environment Variables
```bash
nano ~/profitwave/.env
# Make changes
pm2 restart profitwave
```

---

### Database Changes

**Important:** Database is on Neon cloud, not on your server.

To add/modify database tables:
1. Edit `shared/schema.ts` in Replit
2. Run: `npx drizzle-kit push`
3. Push to GitHub
4. Pull on server

---

### Rollback to Previous Version

If something breaks:
```bash
cd ~/profitwave

# See commit history
git log --oneline

# Rollback to previous version
git checkout <commit-hash>

# Rebuild
npm run build
pm2 restart profitwave
```

---

## Support

If you face any issues:
1. Check PM2 logs: `pm2 logs profitwave`
2. Check Nginx logs: `sudo tail -f /var/log/nginx/error.log`
3. Verify environment variables are set correctly
4. Ensure firewall ports are open
