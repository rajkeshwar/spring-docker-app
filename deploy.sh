#!/bin/bash

# Deployment Script for Google Compute Engine
# This script automates the deployment process

set -e

echo "========================================="
echo "Web Application Deployment Script"
echo "========================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if running as root
if [ "$EUID" -eq 0 ]; then 
    echo -e "${RED}Please do not run as root${NC}"
    exit 1
fi

# Function to print colored output
print_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    print_error "Docker is not installed. Installing Docker..."
    sudo apt-get update
    sudo apt-get install -y docker.io docker-compose
    sudo systemctl start docker
    sudo systemctl enable docker
    sudo usermod -aG docker $USER
    print_info "Docker installed successfully. Please log out and log back in."
    exit 0
fi

# Check if Docker Compose is installed
if ! command -v docker-compose &> /dev/null; then
    print_error "Docker Compose is not installed. Installing..."
    sudo apt-get install -y docker-compose
fi

# Pull latest changes (if using git)
if [ -d ".git" ]; then
    print_info "Pulling latest changes from git..."
    git pull
fi

# Create .env file from example if it doesn't exist
if [ ! -f ".env" ]; then
    print_warning ".env file not found. Creating from .env.example..."
    cp .env.example .env
    print_warning "Please update .env file with your actual credentials!"
fi

# Build and start services
print_info "Building Docker images..."
docker-compose build

print_info "Starting services..."
docker-compose up -d

# Wait for services to be healthy
print_info "Waiting for services to start..."
sleep 10

# Check service status
print_info "Checking service status..."
docker-compose ps

# Show logs
print_info "Showing recent logs..."
docker-compose logs --tail=50

echo ""
print_info "Deployment completed!"
echo ""
print_info "Access your application at:"
echo "  - Web App: http://$(curl -s ifconfig.me)"
echo "  - Keycloak: http://$(curl -s ifconfig.me)/auth/admin"
echo ""
print_warning "Don't forget to:"
echo "  1. Configure Keycloak (create realm, clients, users)"
echo "  2. Update client secrets in docker-compose.yml"
echo "  3. Setup SSL certificates for production"
echo "  4. Configure firewall rules"
echo ""

# Optional: Run health checks
print_info "Running health checks..."
sleep 5

if curl -f http://localhost/health > /dev/null 2>&1; then
    print_info "NGINX is healthy"
else
    print_error "NGINX health check failed"
fi

if curl -f http://localhost/public/health > /dev/null 2>&1; then
    print_info "Spring API is healthy"
else
    print_error "Spring API health check failed"
fi

echo ""
print_info "To view logs: docker-compose logs -f"
print_info "To stop: docker-compose down"
print_info "To restart: docker-compose restart"
echo ""