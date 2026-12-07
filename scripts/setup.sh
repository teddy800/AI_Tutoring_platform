#!/bin/bash

# AI Tutoring Platform - Quick Setup Script
# This script automates the initial setup process

set -e

echo "🎓 AI Tutoring Platform - Setup Script"
echo "======================================="
echo ""

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Step 1: Check prerequisites
echo "📋 Step 1: Checking prerequisites..."
echo ""

# Check Node.js
if command_exists node; then
    NODE_VERSION=$(node --version)
    echo -e "${GREEN}✓${NC} Node.js ${NODE_VERSION} is installed"
else
    echo -e "${RED}✗${NC} Node.js is not installed"
    echo "   Please install Node.js 20+ from https://nodejs.org/"
    exit 1
fi

# Check npm
if command_exists npm; then
    NPM_VERSION=$(npm --version)
    echo -e "${GREEN}✓${NC} npm ${NPM_VERSION} is installed"
else
    echo -e "${RED}✗${NC} npm is not installed"
    exit 1
fi

# Check PostgreSQL
if command_exists psql; then
    PSQL_VERSION=$(psql --version | awk '{print $3}')
    echo -e "${GREEN}✓${NC} PostgreSQL ${PSQL_VERSION} is installed"
else
    echo -e "${YELLOW}!${NC} PostgreSQL is not found in PATH"
    echo "   Please ensure PostgreSQL 15+ is installed"
fi

# Check Ollama
if command_exists ollama; then
    echo -e "${GREEN}✓${NC} Ollama is installed"
else
    echo -e "${YELLOW}!${NC} Ollama is not installed"
    echo "   Please install Ollama from https://ollama.ai/"
fi

echo ""

# Step 2: Setup database
echo "🗄  Step 2: Database Setup"
echo ""

read -p "Create database 'ai_tutor_db'? (y/n) " -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]]; then
    if createdb ai_tutor_db 2>/dev/null; then
        echo -e "${GREEN}✓${NC} Database 'ai_tutor_db' created"
    else
        echo -e "${YELLOW}!${NC} Database might already exist or PostgreSQL is not running"
    fi
    
    # Run schema
    if psql -d ai_tutor_db -f server/database/schema.sql >/dev/null 2>&1; then
        echo -e "${GREEN}✓${NC} Database schema applied"
    else
        echo -e "${YELLOW}!${NC} Could not apply schema. Please run manually:"
        echo "   psql -d ai_tutor_db -f server/database/schema.sql"
    fi
fi

echo ""

# Step 3: Pull Ollama models
echo "🤖 Step 3: Ollama Models"
echo ""

if command_exists ollama; then
    read -p "Pull Ollama models (llama3.2 and nomic-embed-text)? This may take a while. (y/n) " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "Pulling llama3.2..."
        ollama pull llama3.2
        echo -e "${GREEN}✓${NC} llama3.2 pulled"
        
        echo "Pulling nomic-embed-text..."
        ollama pull nomic-embed-text
        echo -e "${GREEN}✓${NC} nomic-embed-text pulled"
    fi
fi

echo ""

# Step 4: Install dependencies
echo "📦 Step 4: Installing Dependencies"
echo ""

echo "Installing server dependencies..."
cd server
if npm install; then
    echo -e "${GREEN}✓${NC} Server dependencies installed"
else
    echo -e "${RED}✗${NC} Failed to install server dependencies"
    exit 1
fi
cd ..

echo "Installing client dependencies..."
cd client
if npm install; then
    echo -e "${GREEN}✓${NC} Client dependencies installed"
else
    echo -e "${RED}✗${NC} Failed to install client dependencies"
    exit 1
fi
cd ..

echo ""

# Step 5: Setup environment files
echo "⚙️  Step 5: Environment Configuration"
echo ""

# Server .env
if [ ! -f server/.env ]; then
    cp server/.env.example server/.env
    echo -e "${GREEN}✓${NC} Created server/.env"
    echo -e "${YELLOW}!${NC} Please update server/.env with your database password and JWT secret"
else
    echo -e "${YELLOW}!${NC} server/.env already exists (skipping)"
fi

# Client .env
if [ ! -f client/.env ]; then
    cp client/.env.example client/.env
    echo -e "${GREEN}✓${NC} Created client/.env"
else
    echo -e "${YELLOW}!${NC} client/.env already exists (skipping)"
fi

echo ""

# Step 6: Summary
echo "✨ Setup Complete!"
echo ""
echo "Next steps:"
echo "  1. Update server/.env with your database credentials"
echo "  2. Set a strong JWT_SECRET in server/.env"
echo "  3. Start the servers:"
echo ""
echo "     Terminal 1 (Backend):"
echo "     $ cd server"
echo "     $ npm run dev"
echo ""
echo "     Terminal 2 (Frontend):"
echo "     $ cd client"
echo "     $ npm run dev"
echo ""
echo "  4. Open http://localhost:5173 in your browser"
echo ""
echo "📚 Documentation: https://github.com/teddy800/AI_Tutoring_platform"
echo ""
echo "Happy learning! 🎓"
