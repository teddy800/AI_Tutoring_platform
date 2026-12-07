# AI Tutoring Platform - Quick Setup Script (PowerShell)
# This script automates the initial setup process for Windows

$ErrorActionPreference = "Stop"

Write-Host "🎓 AI Tutoring Platform - Setup Script" -ForegroundColor Cyan
Write-Host "=======================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Check prerequisites
Write-Host "📋 Step 1: Checking prerequisites..." -ForegroundColor Yellow
Write-Host ""

# Check Node.js
try {
    $nodeVersion = node --version
    Write-Host "✓ Node.js $nodeVersion is installed" -ForegroundColor Green
} catch {
    Write-Host "✗ Node.js is not installed" -ForegroundColor Red
    Write-Host "   Please install Node.js 20+ from https://nodejs.org/" -ForegroundColor Yellow
    exit 1
}

# Check npm
try {
    $npmVersion = npm --version
    Write-Host "✓ npm $npmVersion is installed" -ForegroundColor Green
} catch {
    Write-Host "✗ npm is not installed" -ForegroundColor Red
    exit 1
}

# Check PostgreSQL
try {
    $psqlVersion = psql --version
    Write-Host "✓ PostgreSQL is installed" -ForegroundColor Green
} catch {
    Write-Host "! PostgreSQL is not found in PATH" -ForegroundColor Yellow
    Write-Host "   Please ensure PostgreSQL 15+ is installed" -ForegroundColor Yellow
}

# Check Ollama
try {
    $ollamaVersion = ollama --version
    Write-Host "✓ Ollama is installed" -ForegroundColor Green
} catch {
    Write-Host "! Ollama is not installed" -ForegroundColor Yellow
    Write-Host "   Please install Ollama from https://ollama.ai/" -ForegroundColor Yellow
}

Write-Host ""

# Step 2: Setup database
Write-Host "🗄  Step 2: Database Setup" -ForegroundColor Yellow
Write-Host ""

$dbSetup = Read-Host "Create database 'ai_tutor_db'? (y/n)"
if ($dbSetup -eq 'y' -or $dbSetup -eq 'Y') {
    try {
        createdb ai_tutor_db 2>$null
        Write-Host "✓ Database 'ai_tutor_db' created" -ForegroundColor Green
    } catch {
        Write-Host "! Database might already exist or PostgreSQL is not running" -ForegroundColor Yellow
    }
    
    # Run schema
    try {
        psql -d ai_tutor_db -f server/database/schema.sql 2>$null | Out-Null
        Write-Host "✓ Database schema applied" -ForegroundColor Green
    } catch {
        Write-Host "! Could not apply schema. Please run manually:" -ForegroundColor Yellow
        Write-Host "   psql -d ai_tutor_db -f server/database/schema.sql" -ForegroundColor Yellow
    }
}

Write-Host ""

# Step 3: Pull Ollama models
Write-Host "🤖 Step 3: Ollama Models" -ForegroundColor Yellow
Write-Host ""

try {
    ollama --version | Out-Null
    $ollamaSetup = Read-Host "Pull Ollama models (llama3.2 and nomic-embed-text)? This may take a while. (y/n)"
    if ($ollamaSetup -eq 'y' -or $ollamaSetup -eq 'Y') {
        Write-Host "Pulling llama3.2..."
        ollama pull llama3.2
        Write-Host "✓ llama3.2 pulled" -ForegroundColor Green
        
        Write-Host "Pulling nomic-embed-text..."
        ollama pull nomic-embed-text
        Write-Host "✓ nomic-embed-text pulled" -ForegroundColor Green
    }
} catch {
    Write-Host "Skipping Ollama setup (not installed)" -ForegroundColor Yellow
}

Write-Host ""

# Step 4: Install dependencies
Write-Host "📦 Step 4: Installing Dependencies" -ForegroundColor Yellow
Write-Host ""

Write-Host "Installing server dependencies..."
Push-Location server
try {
    npm install | Out-Null
    Write-Host "✓ Server dependencies installed" -ForegroundColor Green
} catch {
    Write-Host "✗ Failed to install server dependencies" -ForegroundColor Red
    Pop-Location
    exit 1
}
Pop-Location

Write-Host "Installing client dependencies..."
Push-Location client
try {
    npm install | Out-Null
    Write-Host "✓ Client dependencies installed" -ForegroundColor Green
} catch {
    Write-Host "✗ Failed to install client dependencies" -ForegroundColor Red
    Pop-Location
    exit 1
}
Pop-Location

Write-Host ""

# Step 5: Setup environment files
Write-Host "⚙️  Step 5: Environment Configuration" -ForegroundColor Yellow
Write-Host ""

# Server .env
if (-not (Test-Path "server/.env")) {
    Copy-Item "server/.env.example" "server/.env"
    Write-Host "✓ Created server/.env" -ForegroundColor Green
    Write-Host "! Please update server/.env with your database password and JWT secret" -ForegroundColor Yellow
} else {
    Write-Host "! server/.env already exists (skipping)" -ForegroundColor Yellow
}

# Client .env
if (-not (Test-Path "client/.env")) {
    Copy-Item "client/.env.example" "client/.env"
    Write-Host "✓ Created client/.env" -ForegroundColor Green
} else {
    Write-Host "! client/.env already exists (skipping)" -ForegroundColor Yellow
}

Write-Host ""

# Step 6: Summary
Write-Host "✨ Setup Complete!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "  1. Update server/.env with your database credentials"
Write-Host "  2. Set a strong JWT_SECRET in server/.env"
Write-Host "  3. Start the servers:"
Write-Host ""
Write-Host "     Terminal 1 (Backend):"
Write-Host "     PS> cd server"
Write-Host "     PS> npm run dev"
Write-Host ""
Write-Host "     Terminal 2 (Frontend):"
Write-Host "     PS> cd client"
Write-Host "     PS> npm run dev"
Write-Host ""
Write-Host "  4. Open http://localhost:5173 in your browser"
Write-Host ""
Write-Host "📚 Documentation: https://github.com/teddy800/AI_Tutoring_platform" -ForegroundColor Cyan
Write-Host ""
Write-Host "Happy learning! 🎓" -ForegroundColor Cyan
