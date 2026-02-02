#!/bin/bash

echo "Starting MERN setup..."

# check node
if ! command -v node >/dev/null 2>&1; then
  echo "Node not found, installing..."
  sudo apt update
  sudo apt install -y nodejs npm
else
  echo "Node already installed"
fi

# check mongodb
if ! command -v mongod >/dev/null 2>&1; then
  echo "MongoDB not found. Please install MongoDB manually."
else
  echo "MongoDB looks good"
fi

# install backend deps
echo "Installing backend packages..."
cd backend
npm install

# install frontend deps
echo "Installing frontend packages..."
cd ../frontend
npm install

# create env file if missing
cd ..
if [ ! -f .env ]; then
  echo "Creating .env file..."
  echo "PORT=5000" >> .env
  echo "MONGO_URI=mongodb://127.0.0.1:27017/mernapp" >> .env
  echo "JWT_SECRET=mysecretkey" >> .env
fi

# build frontend
echo "Building frontend..."
cd frontend
npm run build
cd ..

# git push
echo "Pushing to GitHub..."
git add .
git commit -m "update project"
git push

# run backend
echo "Starting backend server..."
cd backend
npm start



