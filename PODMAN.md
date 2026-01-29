# Podman Documentation

Complete guide for running Task Manager with Podman.

## Table of Contents

1. [Prerequisites](#prerequisites)
2. [Quick Start](#quick-start)
3. [Container Architecture](#container-architecture)
4. [Development with Podman](#development-with-podman)
5. [Production Deployment](#production-deployment)
6. [Troubleshooting](#troubleshooting)

## Prerequisites

- Podman (v4.0+)
- Podman Compose (v1.0+)

### Install Podman

**macOS:**
```bash
# Using Homebrew
brew install podman podman-compose

# Initialize and start Podman machine
podman machine init
podman machine start

# Verify installation
podman --version
podman-compose --version
```

**Windows:**
```bash
# Download Podman from GitHub releases
https://github.com/containers/podman/releases

# Or use Windows Package Manager
winget install RedHat.Podman

# Initialize Podman
podman machine init
podman machine start
```

**Linux:**
```bash
# Ubuntu/Debian
sudo apt-get update
sudo apt-get install podman podman-compose

# Fedora/RHEL
sudo dnf install podman podman-compose

# Arch Linux
sudo pacman -S podman podman-compose

# Verify installation
podman --version
```

## Quick Start

### 1. Start with Podman Compose

```bash
# Navigate to project directory
cd /Users/vsaladi/Downloads/WorkProjects/task-manager

# Start all services (MongoDB, Backend, Frontend)
podman-compose up -d

# View logs
podman-compose logs -f
```

### 2. Access the Application

- Frontend: http://localhost:3000
- Backend API: http://localhost:5000
- MongoDB: mongodb://localhost:27017/taskmanager

### 3. Stop Services

```bash
podman-compose down

# Or stop and remove volumes
podman-compose down -v
```

## Container Architecture

### Services Overview

```
┌─────────────────────────────────────────────┐
│           Podman Network                     │
│  ┌──────────────────────────────────────┐  │
│  │  Frontend (React + Nginx)            │  │
│  │  Port: 3000:80                       │  │
│  │  Image: node:18-alpine + nginx:alpine│  │
│  └──────────────────────────────────────┘  │
│                    ↓                         │
│  ┌──────────────────────────────────────┐  │
│  │  Backend (Node.js + Express)         │  │
│  │  Port: 5000:5000                     │  │
│  │  Image: node:18-alpine               │  │
│  └──────────────────────────────────────┘  │
│                    ↓                         │
│  ┌──────────────────────────────────────┐  │
│  │  MongoDB                             │  │
│  │  Port: 27017:27017                   │  │
│  │  Image: mongo:7.0                    │  │
│  │  Volume: mongo-data:/data/db         │  │
│  └──────────────────────────────────────┘  │
└─────────────────────────────────────────────┘
```

## Development with Podman

### Live Reload Development

For development with hot-reload:

```bash
# Start with development configuration
podman-compose up

# Backend has volume mount for live reload
# Frontend needs rebuild for changes
```

### View Logs

```bash
# All services
podman-compose logs -f

# Specific service
podman-compose logs -f backend
podman-compose logs -f frontend
podman-compose logs -f mongodb
```

### Podman Advantages

**Key advantages of Podman:**
- **Daemonless**: No background daemon required
- **Rootless**: Runs without root privileges by default
- **Secure**: Better security model without daemon
- **Systemd Integration**: Native systemd support for service management
- **Pod Support**: Kubernetes-style pod management
- **Docker-compatible**: Uses OCI container format and similar CLI commands

## Production Deployment

See main README for comprehensive deployment instructions to Render with containers.

## Troubleshooting

### Port Already in Use

```bash
# Check what's using the port
lsof -i :3000
lsof -i :5000
lsof -i :27017

# Or use podman to check
podman ps
```

### Container Won't Start

```bash
# Check logs
podman-compose logs backend

# Check container status
podman-compose ps

# Restart specific service
podman-compose restart backend
```

### MongoDB Connection Issues

```bash
# Check MongoDB is running
podman-compose ps mongodb

# Check MongoDB logs
podman-compose logs mongodb

# Verify network connectivity
podman network ls
```

### Build Cache Issues

```bash
# Clean rebuild
podman-compose down
podman system prune -a
podman-compose build --no-cache
podman-compose up
```

### Podman Machine Issues (macOS/Windows)

```bash
# Check machine status
podman machine list

# Restart machine
podman machine stop
podman machine start

# Reset machine (if needed)
podman machine rm
podman machine init
podman machine start
```

### Permission Issues

Podman runs rootless by default, which is more secure but may cause permission issues:

```bash
# Check user namespace mapping
podman unshare cat /proc/self/uid_map

# If issues persist, try with sudo (not recommended)
sudo podman-compose up
```

## Podman Commands Reference

### Essential Commands

```bash
# Start services
podman-compose up -d

# Stop services
podman-compose down

# Restart services
podman-compose restart

# View running containers
podman-compose ps

# View all pods
podman pod ps

# View logs
podman-compose logs -f

# Build images
podman-compose build

# Remove volumes
podman-compose down -v

# Prune unused resources
podman system prune -a
```

### Podman-specific Commands

```bash
# List all containers
podman ps -a

# Inspect a container
podman inspect <container-name>

# Execute command in container
podman exec -it <container-name> /bin/sh

# View container resource usage
podman stats

# Generate Kubernetes YAML
podman generate kube <container-name>

# Play Kubernetes YAML
podman play kube deployment.yaml
```

---

For deployment instructions, see the main [README.md](README.md)
