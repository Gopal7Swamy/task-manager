# 🚀 Task Manager - Complete Deployment Guide

Quick reference guide for deploying your Task Manager application.

## 📋 Deployment Checklist

### ✅ Before You Deploy

- [ ] Code pushed to GitHub repository
- [ ] MongoDB Atlas account created (free tier)
- [ ] Render account created (free tier)
- [ ] All environment variables ready
- [ ] CORS configured for production URLs

---

## 🐳 Option 1: Container Deployment on Render (Recommended)

**Estimated Time**: 30 minutes
**Cost**: Free
**Best For**: Full production deployment with containers

### Step 1: MongoDB Atlas (5 minutes)

1. Go to [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
2. Create free M0 cluster
3. Database Access → Add User → Create username/password
4. Network Access → Add IP → Allow from Anywhere (`0.0.0.0/0`)
5. Copy connection string:
   ```
   mongodb+srv://username:password@cluster.mongodb.net/taskmanager?retryWrites=true&w=majority
   ```

### Step 2: Push to GitHub (2 minutes)

```bash
cd /Users/vsaladi/Downloads/WorkProjects/task-manager
git init
git add .
git commit -m "Task Manager - Container deployment ready"
git branch -M main
git remote add origin YOUR_GITHUB_REPO_URL
git push -u origin main
```

### Step 3: Deploy Backend (10 minutes)

1. **Render Dashboard** → New + → Web Service
2. **Connect Repository** → Select your GitHub repo
3. **Configuration:**
   ```
   Name: taskmanager-backend
   Environment: Docker
   Branch: main
   Root Directory: backend
   Dockerfile Path: backend/Dockerfile
   Region: Oregon (or closest)
   Instance Type: Free
   ```
   Note: Render uses Docker-compatible runtime, so Dockerfiles work seamlessly
4. **Environment Variables:**
   ```
   MONGODB_URI = your_mongodb_atlas_connection_string
   JWT_SECRET = generate_random_32_char_string_here
   NODE_ENV = production
   PORT = 5000
   ```
5. Click **Create Web Service**
6. **Wait** ~5-10 minutes for deployment
7. **Copy Backend URL**: `https://taskmanager-backend-xxxx.onrender.com`

### Step 4: Deploy Frontend (10 minutes)

1. **Render Dashboard** → New + → Web Service
2. **Connect Repository** → Same GitHub repo
3. **Configuration:**
   ```
   Name: taskmanager-frontend
   Environment: Docker
   Branch: main
   Root Directory: frontend
   Dockerfile Path: frontend/Dockerfile
   Region: Oregon (same as backend)
   Instance Type: Free
   ```
4. **Build Arguments** (Advanced section):
   ```
   REACT_APP_API_URL = https://taskmanager-backend-xxxx.onrender.com/api
   ```
   *(Use YOUR backend URL from Step 3)*
5. Click **Create Web Service**
6. **Wait** ~5-10 minutes for deployment

### Step 5: Update CORS (3 minutes)

**Important!** Update `backend/server.js`:

```javascript
app.use(cors({
  origin: [
    'http://localhost:3000',
    'https://taskmanager-frontend-xxxx.onrender.com'  // ← Add your frontend URL
  ],
  credentials: true
}));
```

Commit and push:
```bash
git add backend/server.js
git commit -m "Update CORS for production"
git push
```

Render will auto-deploy in ~2 minutes.

### ✅ Deployment Complete!

**Your Live URLs:**
- **Frontend**: `https://taskmanager-frontend-xxxx.onrender.com`
- **Backend API**: `https://taskmanager-backend-xxxx.onrender.com`

**Test your deployment:**
1. Visit frontend URL
2. Register a new account
3. Create, edit, and delete tasks
4. Logout and login again

---

## 💻 Option 2: Local Podman Development

**Best For**: Local testing before deployment

```bash
# Start everything with one command
podman-compose up -d

# Access:
# Frontend: http://localhost:3000
# Backend: http://localhost:5000
# MongoDB: mongodb://localhost:27017

# Stop everything
podman-compose down
```

**Helper Scripts:**
```bash
# Interactive build and run
./scripts/build-and-run.sh

# Deployment guide
./scripts/deploy-render.sh
```

---

## 🔧 Post-Deployment Configuration

### Custom Domain (Optional)

**On Render:**
1. Go to your service settings
2. Custom Domains → Add Domain
3. Follow DNS configuration instructions

### Environment Updates

Update environment variables on Render:
1. Service Dashboard → Environment
2. Add/Edit variables
3. Save (auto-redeploys)

### Monitoring

**Check Service Health:**
- Render Dashboard shows service status
- View logs: Service → Logs tab
- Monitor usage: Service → Metrics tab

---

## ⚠️ Free Tier Limitations

### Render Free Tier

- **Services spin down** after 15 minutes of inactivity
- **First request** may take 30-60 seconds (cold start)
- **750 hours/month** per service (more than enough)
- **Upgrade to $7/month** for always-on service

### MongoDB Atlas Free Tier

- **512MB storage** (~10,000 tasks)
- **Shared resources**
- **No credit card required**

---

## 🐛 Troubleshooting

### Backend Won't Connect to MongoDB

**Fix:**
- Verify MongoDB Atlas IP whitelist includes `0.0.0.0/0`
- Check connection string format
- Ensure database user has read/write permissions

### CORS Errors

**Fix:**
- Verify frontend URL in backend CORS configuration
- Check exact URL match (no trailing slashes)
- Redeploy backend after CORS update

### Frontend Can't Reach Backend

**Fix:**
- Verify `REACT_APP_API_URL` in frontend build args
- Check backend is deployed and running
- Test backend directly: `https://your-backend.onrender.com/`

### Service Won't Start

**Fix:**
- Check logs in Render dashboard
- Verify all environment variables are set
- Ensure Dockerfile paths are correct

---

## 📊 Cost Breakdown

| Service | Free Tier | Paid Tier |
|---------|-----------|-----------|
| **Render Backend** | Free (with spin-down) | $7/month (always-on) |
| **Render Frontend** | Free (with spin-down) | $7/month (always-on) |
| **MongoDB Atlas** | 512MB free forever | $9/month (10GB) |
| **Domain** | Free subdomain | $12/year (custom) |
| **Total** | **$0/month** | **$14-26/month** |

---

## 🎯 Next Steps After Deployment

1. **Test Thoroughly**: Register, create tasks, test all CRUD operations
2. **Share Links**: Add to your Upwork portfolio
3. **Document**: Update README with live demo links
4. **Monitor**: Check Render dashboard regularly
5. **Optimize**: Consider paid tier if getting traffic
6. **Iterate**: Add features based on user feedback

---

## 📚 Additional Resources

- **Render Documentation**: https://render.com/docs
- **MongoDB Atlas Docs**: https://docs.atlas.mongodb.com/
- **Podman Guide**: See [PODMAN.md](PODMAN.md)
- **Main README**: See [README.md](README.md)

---

## 🆘 Need Help?

**Common Issues:**
- See [Troubleshooting](#troubleshooting) section above
- Check Render service logs
- Review GitHub Actions (if enabled)
- MongoDB Atlas connection status

**Still Stuck?**
- Review Render documentation
- Check Podman logs: `podman-compose logs -f`
- Verify all environment variables match

---

**🎉 Congratulations on deploying your Task Manager!**

Add these live links to your Upwork profile and start getting clients!
