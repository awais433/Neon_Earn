#!/bin/bash
set -e

# Unzip project if not already done
if [ ! -f .unzipped ]; then
  echo "Unzipping project..."
  unzip -o attached_assets/Neon-Earn-1_1767512500967.zip
  touch .unzipped
fi

# Install dependencies if node_modules is missing
if [ ! -d node_modules ]; then
  echo "Installing dependencies..."
  npm install
fi

# Run the application with environment variables
export DATABASE_URL='postgresql://neondb_owner:npg_XbH3gZVoe5yu@ep-shy-bird-aht9288u-pooler.c-3.us-east-1.aws.neon.tech/neondb?sslmode=require'
export SESSION_SECRET='nebghdsskrtvdsea3dress'
export PGSSLMODE='require'

echo "Starting application..."
npm run dev
