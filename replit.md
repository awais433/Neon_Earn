# Earning Platform

## Overview
A complete earning web application with user and admin portals, integrated with PostgreSQL database. The platform supports package purchases, payment processing through multiple methods (EasyPaisa, JazzCash, USDT), automatic daily reward distribution with 24-hour holding period, withdrawal management, support ticketing, and comprehensive admin controls.

## Architecture
- **Frontend**: React with Vite, TailwindCSS, Shadcn UI components
- **Backend**: Express.js with JWT authentication
- **Database**: PostgreSQL with Drizzle ORM
- **Routing**: Wouter for client-side routing

## Key Features
- User registration and login with JWT tokens
- Package purchasing with multiple payment methods
- Automated reward distribution (24-hour holding period)
- Withdrawal requests and processing
- Support ticket system
- Complete admin panel with user, package, payment, and withdrawal management

## Default Admin Credentials
- Username: `admin`
- Password: `ADmin_role1122@`

## Project Structure
```
client/src/
  pages/           - All page components
  components/      - Reusable UI components
  hooks/           - Custom React hooks
  lib/             - Utilities and API client
server/
  routes.ts        - API endpoints
  storage.ts       - Database operations
  init-db.ts       - Database initialization
  cron.ts          - Scheduled tasks for reward release
shared/
  schema.ts        - Database schema and types
```

## Database Tables
- users, wallets, packages, user_packages
- payment_methods, payments, rewards
- withdrawals, transactions
- support_tickets, support_replies
- system_logs, password_resets
