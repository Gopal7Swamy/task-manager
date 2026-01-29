# Task Manager - Full-Stack CRUD Application

A modern, full-stack task management application built with React, Node.js, Express, and MongoDB. Features JWT authentication, CRUD operations, and a beautiful Tailwind CSS interface.

![Task Manager](https://img.shields.io/badge/React-18.2.0-blue) ![Node.js](https://img.shields.io/badge/Node.js-20.x-green) ![MongoDB](https://img.shields.io/badge/MongoDB-Atlas-brightgreen)

## 🚀 Live Demo

- **Frontend**: [Deploy on Vercel](https://vercel.com)
- **Backend**: [Deploy on Render](https://render.com)

## ✨ Features

- ✅ **User Authentication** - Secure JWT-based registration and login
- ✅ **CRUD Operations** - Create, Read, Update, and Delete tasks
- ✅ **Task Management** - Set priority (low, medium, high), status (pending, in-progress, completed), and due dates
- ✅ **Responsive Design** - Beautiful UI with Tailwind CSS, works on all devices
- ✅ **Real-time Updates** - Instant task status changes
- ✅ **Secure API** - Protected routes with JWT middleware
- ✅ **Input Validation** - Client and server-side validation
- ✅ **Podman Support** - Full containerization for easy deployment
- ✅ **Production Ready** - Optimized builds with health checks
- ✅ **One-Click Deploy** - Deploy to Render with containers

## 🛠️ Tech Stack

### Frontend
- **React 18** - Modern UI library with hooks
- **React Router DOM** - Client-side routing
- **Axios** - HTTP client for API calls
- **Tailwind CSS** - Utility-first CSS framework
- **Context API** - State management for authentication
- **Nginx** - Production web server (containers)

### Backend
- **Node.js** - JavaScript runtime
- **Express.js** - Web application framework
- **MongoDB** - NoSQL database
- **Mongoose** - MongoDB object modeling
- **JWT** - JSON Web Tokens for authentication
- **bcryptjs** - Password hashing
- **express-validator** - Request validation

### DevOps & Deployment
- **Podman** - Daemonless container engine
- **Podman Compose** - Multi-container orchestration
- **Render** - Cloud hosting platform
- **GitHub Actions** - CI/CD automation
- **MongoDB Atlas** - Cloud database service

## 📋 Prerequisites

### Option 1: Traditional Setup
- **Node.js** (v18 or higher)
- **npm** or **yarn**
- **MongoDB** (local installation or MongoDB Atlas account)

### Option 2: Podman Setup (Recommended)
- **Podman** (v4.0 or higher)
- **Podman Compose** (v1.0 or higher)

**Install Podman:**
```bash
# macOS
brew install podman podman-compose
podman machine init
podman machine start

# Linux (Ubuntu/Debian)
sudo apt-get update && sudo apt-get install -y podman

# Install podman-compose
pip3 install podman-compose
```

## 🚀 Quick Start

### 1. Clone the Repository

```bash
cd /Users/vsaladi/Downloads/WorkProjects/task-manager
```

### 2. Backend Setup

```bash
cd backend
npm install
```

Create a `.env` file in the `backend` directory:

```env
PORT=5000
MONGODB_URI=mongodb://localhost:27017/taskmanager
# OR for MongoDB Atlas:
# MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/taskmanager?retryWrites=true&w=majority
JWT_SECRET=your_super_secret_jwt_key_change_this_in_production
NODE_ENV=development
```

Start the backend server:

```bash
npm start
# OR for development with auto-reload:
npm run dev
```

Backend will run on `http://localhost:5000`

### 3. Frontend Setup

Open a new terminal:

```bash
cd frontend
npm install
```

Create a `.env` file in the `frontend` directory:

```env
REACT_APP_API_URL=http://localhost:5000/api
```

Start the frontend:

```bash
npm start
```

Frontend will run on `http://localhost:3000`

## 🐳 Podman Setup (Recommended)

### Quick Start with Podman

The easiest way to run the entire application with all dependencies:

```bash
# 1. Navigate to project directory
cd /Users/vsaladi/Downloads/WorkProjects/task-manager

# 2. Copy environment variables
cp .env.docker .env

# 3. Start all services (MongoDB, Backend, Frontend)
podman-compose up --build

# Or use the helper script
./scripts/build-and-run.sh
```

**Access the application:**
- Frontend: `http://localhost:3000`
- Backend API: `http://localhost:5000`
- MongoDB: `mongodb://localhost:27017/taskmanager`

**Manage Podman containers:**
```bash
# Stop all services
podman-compose down

# View logs
podman-compose logs -f

# View logs for specific service
podman-compose logs -f backend
podman-compose logs -f frontend

# Rebuild after code changes
podman-compose up --build

# Stop and remove all containers, networks, and volumes
podman-compose down -v
```

### Container Architecture

- **Backend**: Node.js Alpine image, production-ready with health checks
- **Frontend**: Multi-stage build (Node.js for build, Nginx for serving)
- **MongoDB**: Official MongoDB 7.0 image with persistent volume
- **Networking**: All services communicate via Podman network

### Production Podman Setup

For production deployment without local MongoDB:

```bash
# Use production compose file (requires external MongoDB like Atlas)
podman-compose -f docker-compose.prod.yml up --build
```

## 📁 Project Structure

```
task-manager/
├── backend/
│   ├── config/
│   │   └── db.js              # MongoDB connection
│   ├── middleware/
│   │   └── auth.js            # JWT authentication middleware
│   ├── models/
│   │   ├── User.js            # User model
│   │   └── Task.js            # Task model
│   ├── routes/
│   │   ├── auth.js            # Authentication routes
│   │   └── tasks.js           # Task CRUD routes
│   ├── .dockerignore          # Container ignore file
│   ├── .env.example
│   ├── .gitignore
│   ├── Dockerfile             # Backend container image
│   ├── package.json
│   └── server.js              # Express server entry point
│
├── frontend/
│   ├── public/
│   │   └── index.html
│   ├── src/
│   │   ├── components/
│   │   │   ├── Navbar.js      # Navigation component
│   │   │   ├── TaskForm.js    # Create/Edit task form
│   │   │   ├── TaskList.js    # Display list of tasks
│   │   │   └── TaskItem.js    # Individual task card
│   │   ├── context/
│   │   │   └── AuthContext.js # Authentication context
│   │   ├── pages/
│   │   │   ├── Login.js       # Login page
│   │   │   ├── Register.js    # Registration page
│   │   │   └── Dashboard.js   # Main dashboard
│   │   ├── utils/
│   │   │   └── api.js         # Axios configuration
│   │   ├── App.js             # Main app component
│   │   ├── index.css          # Tailwind CSS imports
│   │   └── index.js           # React entry point
│   ├── .dockerignore          # Container ignore file
│   ├── .env
│   ├── .gitignore
│   ├── Dockerfile             # Frontend container image (multi-stage)
│   ├── nginx.conf             # Nginx configuration
│   ├── package.json
│   ├── postcss.config.js
│   └── tailwind.config.js
│
├── scripts/
│   ├── build-and-run.sh       # Podman build & run helper
│   └── deploy-render.sh       # Render deployment guide
├── .env.docker                # Container environment variables
├── .github/
│   └── workflows/
│       └── deploy.yml         # GitHub Actions workflow
├── docker-compose.yml         # Development container setup
├── docker-compose.prod.yml    # Production container setup
├── render.yaml                # Render.com blueprint
└── README.md
```

## 🔌 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/me` - Get current user (protected)

### Tasks
- `GET /api/tasks` - Get all tasks for logged-in user (protected)
- `GET /api/tasks/:id` - Get single task (protected)
- `POST /api/tasks` - Create new task (protected)
- `PUT /api/tasks/:id` - Update task (protected)
- `DELETE /api/tasks/:id` - Delete task (protected)

## 🎨 Features Walkthrough

### 1. User Registration & Login
- Secure password hashing with bcrypt
- JWT token generation on successful authentication
- Persistent login with localStorage

### 2. Task Management
- **Create**: Add new tasks with title, description, priority, status, and due date
- **Read**: View all your tasks in a clean, organized list
- **Update**: Edit task details or quickly change status with dropdown
- **Delete**: Remove tasks with confirmation dialog

### 3. Task Properties
- **Title**: Required field for task name
- **Description**: Optional detailed description
- **Status**: Pending, In Progress, or Completed
- **Priority**: Low, Medium, or High (with color coding)
- **Due Date**: Optional deadline for task completion

## 🚢 Deployment

### 🐳 Method 1: Container Deployment on Render (Recommended)

This is the easiest way to deploy your application using containers.

#### Step 1: Setup MongoDB Atlas (Required)

1. Create account on [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
2. Create a **free M0 cluster** (512MB storage)
3. Create database user with password
4. **Network Access**: Whitelist all IPs (`0.0.0.0/0`) for Render
5. Get connection string:
   ```
   mongodb+srv://username:password@cluster.mongodb.net/taskmanager?retryWrites=true&w=majority
   ```

#### Step 2: Push to GitHub

```bash
cd /Users/vsaladi/Downloads/WorkProjects/task-manager
git init
git add .
git commit -m "Initial commit - Task Manager"
git branch -M main
git remote add origin YOUR_GITHUB_REPO_URL
git push -u origin main
```

#### Step 3: Deploy Backend on Render

1. Go to [Render Dashboard](https://dashboard.render.com/)
2. Click **"New +"** → **"Web Service"**
3. Connect your GitHub repository
4. **Configure Service:**
   - **Name**: `taskmanager-backend`
   - **Environment**: `Docker`
   - **Region**: Choose closest to you
   - **Branch**: `main`
   - **Root Directory**: `backend`
   - **Dockerfile Path**: `backend/Dockerfile`
5. **Add Environment Variables:**
   ```
   MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/taskmanager
   JWT_SECRET=generate_a_random_32_character_secret_key_here
   NODE_ENV=production
   PORT=5000
   ```
6. **Instance Type**: Select **Free**
7. Click **"Create Web Service"**
8. Wait for deployment (5-10 minutes)
9. **Copy your backend URL**: `https://taskmanager-backend-xxxx.onrender.com`

#### Step 4: Deploy Frontend on Render

1. Click **"New +"** → **"Web Service"**
2. Connect the same GitHub repository
3. **Configure Service:**
   - **Name**: `taskmanager-frontend`
   - **Environment**: `Docker`
   - **Region**: Same as backend
   - **Branch**: `main`
   - **Root Directory**: `frontend`
   - **Dockerfile Path**: `frontend/Dockerfile`
4. **Build Arguments** (Advanced → Build):
   ```
   REACT_APP_API_URL=https://taskmanager-backend-xxxx.onrender.com/api
   ```
   *(Replace with your actual backend URL from Step 3)*
5. **Instance Type**: Select **Free**
6. Click **"Create Web Service"**
7. Wait for deployment (5-10 minutes)

#### Step 5: Update CORS (Important!)

After frontend is deployed, update `backend/server.js`:

```javascript
app.use(cors({
  origin: [
    'http://localhost:3000',
    'https://taskmanager-frontend-xxxx.onrender.com'  // Add your frontend URL
  ],
  credentials: true
}));
```

Commit and push changes:
```bash
git add backend/server.js
git commit -m "Update CORS for production"
git push
```

Render will auto-deploy the changes.

#### 🎉 Deployment Complete!

Your app is now live:
- **Frontend**: `https://taskmanager-frontend-xxxx.onrender.com`
- **Backend API**: `https://taskmanager-backend-xxxx.onrender.com`

**⚠️ Free Tier Notes:**
- Services spin down after 15 minutes of inactivity
- First request may take 30-60 seconds to wake up
- Upgrade to paid plan ($7/month) for always-on services

---

### Method 2: Traditional Deployment (Without Containers)

#### Deploy Backend to Render

1. Create account on [Render](https://render.com)
2. Create new Web Service
3. Connect your GitHub repository
4. **Configure:**
   - **Root Directory**: `backend`
   - **Build Command**: `npm install`
   - **Start Command**: `node server.js`
5. Set environment variables:
   - `MONGODB_URI` (MongoDB Atlas connection string)
   - `JWT_SECRET` (random secret key)
   - `NODE_ENV=production`
   - `PORT=5000`

#### Deploy Frontend to Vercel

1. Create account on [Vercel](https://vercel.com)
2. Import your GitHub repository
3. **Configure:**
   - **Framework Preset**: Create React App
   - **Root Directory**: `frontend`
4. **Environment Variables:**
   - `REACT_APP_API_URL=https://your-render-backend-url.com/api`
5. Deploy!

---

### Using the Deployment Helper Script

Run the interactive deployment guide:

```bash
./scripts/deploy-render.sh
```

This script provides step-by-step instructions for deploying to Render.

## 🧪 Testing

### Test Backend API with Postman/Thunder Client

1. Register a user:
```json
POST http://localhost:5000/api/auth/register
{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password123"
}
```

2. Create a task (use token from registration):
```json
POST http://localhost:5000/api/tasks
Headers: { "Authorization": "Bearer YOUR_JWT_TOKEN" }
{
  "title": "Complete project",
  "description": "Finish the task manager app",
  "priority": "high",
  "status": "in-progress",
  "dueDate": "2024-12-31"
}
```

## 🐛 Troubleshooting

**MongoDB Connection Error**
- Ensure MongoDB is running locally or check MongoDB Atlas connection string
- Verify network access settings in MongoDB Atlas

**JWT Authentication Issues**
- Make sure JWT_SECRET is set in backend `.env`
- Check if token is being sent in Authorization header

**CORS Errors**
- Verify CORS is enabled in backend `server.js`
- Check API URL in frontend `.env`

## 📝 Future Enhancements

- [ ] Task categories/tags
- [ ] Task search and filtering
- [ ] Task sorting (by date, priority, status)
- [ ] Email notifications for due dates
- [ ] Task sharing between users
- [ ] Dark mode toggle
- [ ] Drag-and-drop task reordering
- [ ] Task analytics and statistics

## 💡 Challenges Solved

1. **JWT Authentication**: Implemented secure token-based authentication with automatic token refresh
2. **Protected Routes**: Created middleware to secure API endpoints and frontend routes
3. **State Management**: Used Context API for global authentication state
4. **CRUD Operations**: Full implementation of Create, Read, Update, Delete functionality
5. **Responsive Design**: Tailwind CSS for mobile-first, responsive interface
6. **Error Handling**: Comprehensive client and server-side error handling
7. **Container Orchestration**: Multi-stage builds for optimized production images using Podman
8. **Cloud Deployment**: Seamless deployment to Render with container support
9. **Production Optimization**: Nginx serving, health checks, and resource management

## 👤 Author

**Your Name**
- Portfolio: [your-portfolio.com](https://your-portfolio.com)
- GitHub: [@yourusername](https://github.com/yourusername)
- LinkedIn: [Your Name](https://linkedin.com/in/yourprofile)

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

## 🙏 Acknowledgments

- Built as a portfolio project for Upwork
- Inspired by modern task management applications
- Thanks to the React and Node.js communities

---

⭐ **Star this repository if you found it helpful!**

Built with ❤️ by [Your Name]
