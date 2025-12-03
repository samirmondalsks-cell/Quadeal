#!/bin/bash

# Quadeal Platform - Bash Deployment Script
# For Linux and macOS

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Functions
print_header() {
    echo ""
    echo -e "${CYAN}╔════════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║                                                                ║${NC}"
    echo -e "${CYAN}║       Quadeal Platform - Docker Deployment Startup            ║${NC}"
    echo -e "${CYAN}║                                                                ║${NC}"
    echo -e "${CYAN}╚════════════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

print_section() {
    echo -e "${BLUE}📋 $1${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

print_info() {
    echo -e "${YELLOW}ℹ️  $1${NC}"
}

# Main Script
print_header

# Check Docker
print_section "Checking Docker installation..."
if command -v docker &> /dev/null; then
    DOCKER_VERSION=$(docker --version)
    print_success "Docker found: $DOCKER_VERSION"
else
    print_error "Docker is not installed!"
    print_info "Download Docker Desktop: https://www.docker.com/products/docker-desktop"
    read -p "Press Enter to continue"
    exit 1
fi

# Check Docker daemon
print_section "Checking Docker daemon..."
if docker ps &> /dev/null; then
    print_success "Docker daemon is running"
else
    print_error "Docker daemon is not running!"
    print_info "Please start Docker first"
    read -p "Press Enter to continue"
    exit 1
fi

# Check Docker Compose
print_section "Checking Docker Compose..."
if command -v docker-compose &> /dev/null; then
    COMPOSE_VERSION=$(docker-compose --version)
    print_success "Docker Compose found: $COMPOSE_VERSION"
else
    print_error "Docker Compose is not installed!"
    print_info "Install via: sudo curl -L https://github.com/docker/compose/releases/latest/download/docker-compose-\$(uname -s)-\$(uname -m) -o /usr/local/bin/docker-compose"
    read -p "Press Enter to continue"
    exit 1
fi

# Navigate to project root
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" &> /dev/null && pwd)"
cd "$PROJECT_ROOT"

print_section "Project location: $PROJECT_ROOT"

# Docker Compose operations
print_section "Building and starting services..."
echo ""

# Pull latest images
print_info "Pulling latest Docker images..."
docker-compose pull 2>&1 | tail -5

# Build images
print_info "Building Docker images..."
docker-compose build --no-cache 2>&1 | tail -10

# Start services
print_info "Starting services..."
docker-compose up -d

# Wait for services
echo ""
print_info "Waiting for services to start..."
sleep 5

# Check status
print_section "Service Status"
echo ""
docker-compose ps
echo ""

# Display access information
print_header

print_success "All services are running!"
echo ""

print_section "🌐 Access Your Application"
echo "   Frontend:        http://localhost:3000"
echo "   Backend API:     http://localhost:5000/api"
echo "   Admin Panel:     http://localhost:3000/admin/login"
echo ""

print_section "🔐 Admin Credentials"
echo "   Username:        skspoka1"
echo "   Password:        skspokaadmin"
echo ""

print_section "📊 Database Access (Optional)"
echo "   Host:            localhost"
echo "   Port:            5432"
echo "   Database:        quadeal_db"
echo "   User:            postgres"
echo "   Password:        quadeal_secure_pass"
echo ""

print_section "📋 Useful Commands"
echo "   View backend logs:    docker-compose logs -f backend"
echo "   View frontend logs:   docker-compose logs -f frontend"
echo "   View all logs:        docker-compose logs -f"
echo "   Stop services:        docker-compose down"
echo "   Stop & clean:         docker-compose down -v"
echo ""

print_section "💡 Getting Started"
echo "   1. Open http://localhost:3000 in your browser"
echo "   2. Create a new account or use admin credentials"
echo "   3. Access admin panel at http://localhost:3000/admin"
echo "   4. Explore the dashboard and features"
echo ""

print_info "For more information, see DEPLOY_DOCKER.md"
echo ""

read -p "Press Enter to continue"
