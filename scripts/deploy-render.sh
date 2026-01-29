#!/bin/bash

# Task Manager - Render Deployment Helper Script

echo "🚀 Task Manager - Render Deployment Setup"
echo ""

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}Prerequisites:${NC}"
echo "1. ✅ GitHub account with this repository"
echo "2. ✅ Render account (https://render.com)"
echo "3. ✅ MongoDB Atlas account (https://www.mongodb.com/cloud/atlas)"
echo ""

echo -e "${GREEN}Step 1: MongoDB Atlas Setup${NC}"
echo "1. Create a free cluster on MongoDB Atlas"
echo "2. Create a database user"
echo "3. Whitelist all IPs (0.0.0.0/0) for Render access"
echo "4. Get your connection string"
echo ""

echo -e "${GREEN}Step 2: Push to GitHub${NC}"
echo "cd /Users/vsaladi/Downloads/WorkProjects/task-manager"
echo "git init"
echo "git add ."
echo 'git commit -m "Initial commit - Task Manager"'
echo "git branch -M main"
echo "git remote add origin YOUR_GITHUB_REPO_URL"
echo "git push -u origin main"
echo ""

echo -e "${GREEN}Step 3: Deploy Backend on Render${NC}"
echo "1. Go to https://dashboard.render.com/"
echo "2. Click 'New +' -> 'Web Service'"
echo "3. Connect your GitHub repository"
echo "4. Configure:"
echo "   - Name: taskmanager-backend"
echo "   - Environment: Docker"
echo "   - Docker Context: ./backend"
echo "   - Docker File: ./backend/Dockerfile"
echo "   - Plan: Free"
echo "5. Add Environment Variables:"
echo "   - MONGODB_URI: (your MongoDB Atlas connection string)"
echo "   - JWT_SECRET: (generate a random secret)"
echo "   - NODE_ENV: production"
echo "   - PORT: 5000"
echo "6. Click 'Create Web Service'"
echo ""

echo -e "${GREEN}Step 4: Deploy Frontend on Render${NC}"
echo "1. Click 'New +' -> 'Web Service'"
echo "2. Connect the same GitHub repository"
echo "3. Configure:"
echo "   - Name: taskmanager-frontend"
echo "   - Environment: Docker"
echo "   - Docker Context: ./frontend"
echo "   - Docker File: ./frontend/Dockerfile"
echo "   - Plan: Free"
echo "   Note: Render uses Docker-compatible runtime"
echo "4. Add Environment Variable:"
echo "   - REACT_APP_API_URL: https://taskmanager-backend.onrender.com/api"
echo "   (use your actual backend URL from step 3)"
echo "5. Click 'Create Web Service'"
echo ""

echo -e "${GREEN}Step 5: Update CORS in Backend${NC}"
echo "After frontend is deployed, update backend/server.js CORS origin"
echo "to include your frontend URL"
echo ""

echo -e "${YELLOW}🎉 Deployment Complete!${NC}"
echo ""
echo "Your app will be available at:"
echo "Frontend: https://taskmanager-frontend.onrender.com"
echo "Backend: https://taskmanager-backend.onrender.com"
echo ""
echo "Note: Free tier services may spin down after inactivity."
echo "First request after inactivity may take 30-60 seconds."
