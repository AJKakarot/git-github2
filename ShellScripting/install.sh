#!/bin/bash

echo "Checking backend..."

if [ ! -d "backend/node_modules" ]; then
  echo "Installing backend dependencies..."
  cd backend || exit
  npm install
  cd ..
else
  echo "Backend already installed ✔"
fi

echo "Checking frontend..."

if [ ! -d "frontend/node_modules" ]; then
  echo "Installing frontend dependencies..."
  cd frontend || exit
  npm install
  cd ..
else
  echo "Frontend already installed ✔"
fi

echo "Running backend + frontend..."

npx concurrently \
"cd backend && npm start" \
"cd frontend && npm start"

echo "App stopped."
