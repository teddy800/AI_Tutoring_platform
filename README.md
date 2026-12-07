# 🎓 AI Tutoring Platform

<div align="center">

![AI Tutoring Platform](https://img.shields.io/badge/AI-Tutoring%20Platform-blue?style=for-the-badge&logo=openai)
[![React](https://img.shields.io/badge/React-18.3.1-61DAFB?style=for-the-badge&logo=react&logoColor=white)](https://reactjs.org/)
[![TypeScript](https://img.shields.io/badge/TypeScript-5.7.2-3178C6?style=for-the-badge&logo=typescript&logoColor=white)](https://www.typescriptlang.org/)
[![Node.js](https://img.shields.io/badge/Node.js-20+-339933?style=for-the-badge&logo=node.js&logoColor=white)](https://nodejs.org/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15+-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)](https://www.postgresql.org/)
[![License](https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge)](LICENSE)

**An advanced, full-stack AI-powered learning management system with RAG-based tutoring, intelligent quiz generation, and comprehensive student progress tracking.**

[Features](#-features) • [Demo](#-demo) • [Installation](#-installation) • [Documentation](#-documentation) • [Architecture](#-architecture) • [Contributing](#-contributing)

</div>

---

## 📋 Table of Contents

- [Overview](#-overview)
- [Features](#-features)
- [Technology Stack](#-technology-stack)
- [Architecture](#-architecture)
- [Prerequisites](#-prerequisites)
- [Installation](#-installation)
- [Configuration](#-configuration)
- [Usage](#-usage)
- [API Documentation](#-api-documentation)
- [Database Schema](#-database-schema)
- [Security](#-security)
- [Testing](#-testing)
- [Deployment](#-deployment)
- [Troubleshooting](#-troubleshooting)
- [Contributing](#-contributing)
- [License](#-license)
- [Acknowledgments](#-acknowledgments)

---

## 🌟 Overview

The **AI Tutoring Platform** is a cutting-edge educational technology solution that combines modern web development with artificial intelligence to create an intelligent, adaptive learning environment. Built with scalability and user experience in mind, this platform enables:

- **Students** to learn at their own pace with AI-powered assistance
- **Lecturers** to manage courses, upload materials, and track student progress
- **Administrators** to oversee the entire platform ecosystem

### 🎯 Key Highlights

- 🤖 **RAG-Powered AI Tutor**: Retrieval-Augmented Generation using local Ollama models
- 📚 **PDF Document Processing**: Automatic text extraction, chunking, and vector embedding
- 🧠 **Intelligent Quiz Generation**: AI-generated quizzes based on course materials
- 📊 **Progress Analytics**: Comprehensive student performance tracking
- 🔒 **Role-Based Access Control**: Secure authentication with JWT tokens
- 🎨 **Modern UI/UX**: Responsive React interface with Lucide icons
- ⚡ **Real-time Learning**: WebSocket-ready architecture for live interactions

---

## ✨ Features

### 🎓 For Students

| Feature | Description |
|---------|-------------|
| **Course Enrollment** | Browse and enroll in published courses |
| **AI Tutoring Sessions** | Ask questions and get AI-powered answers with source citations |
| **Interactive Quizzes** | Take AI-generated quizzes with instant feedback |
| **Progress Tracking** | Monitor your learning journey with detailed analytics |
| **PDF Learning Materials** | Access course materials with intelligent search |

### 👨‍🏫 For Lecturers

| Feature | Description |
|---------|-------------|
| **Course Management** | Create, update, and publish courses |
| **Material Upload** | Upload PDF documents with automatic indexing |
| **Quiz Generation** | Generate quizzes automatically from course content |
| **Student Monitoring** | Track student enrollments and progress |
| **Content Organization** | Organize materials by course and module |

### 👨‍💼 For Administrators

| Feature | Description |
|---------|-------------|
| **User Management** | Full control over user roles and permissions |
| **Platform Analytics** | System-wide statistics and insights |
| **Course Oversight** | Monitor all courses and activities |
| **System Configuration** | Manage platform settings and integrations |

---

## 🛠 Technology Stack

### Frontend

```
React 18.3.1          → Modern UI library with hooks
TypeScript 5.7.2      → Type-safe JavaScript
Vite 6.0.7            → Lightning-fast build tool
Lucide React 0.468.0  → Beautiful icon library
CSS3                  → Modern styling with animations
```

### Backend

```
Node.js 20+           → JavaScript runtime
Express 4.21.2        → Web application framework
TypeScript 5.7.2      → Type-safe backend development
PostgreSQL 15+        → Relational database
pgvector              → Vector similarity search
```

### AI & ML

```
Ollama                → Local LLM hosting
llama3.2              → Chat model for tutoring
nomic-embed-text      → Text embedding model (768d)
pdf-parse 1.1.1       → PDF text extraction
```

### Authentication & Security

```
jsonwebtoken 9.0.2    → JWT authentication
bcryptjs 2.4.3        → Password hashing
express-rate-limit    → API rate limiting
Zod 3.24.1            → Runtime validation
```

### DevOps & Tooling

```
tsx 4.19.2            → TypeScript execution
Git                   → Version control
npm                   → Package management
```

---

## 🏗 Architecture

### System Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                         Client Layer                             │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │   React SPA (Vite)                                       │  │
│  │   - Authentication UI    - Course Dashboard              │  │
│  │   - AI Chat Interface    - Quiz Interface                │  │
│  │   - Progress Analytics   - Material Viewer               │  │
│  └──────────────────────────────────────────────────────────┘  │
└───────────────────────────┬─────────────────────────────────────┘
                            │ HTTPS/REST API
┌───────────────────────────▼─────────────────────────────────────┐
│                      Application Layer                           │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │   Express.js API Server                                  │  │
│  │   - Auth Middleware      - Course Routes                 │  │
│  │   - RAG Service          - Quiz Routes                   │  │
│  │   - Ollama Service       - Material Routes               │  │
│  └──────────────────────────────────────────────────────────┘  │
└───────────────────────────┬─────────────────────────────────────┘
                            │
        ┌───────────────────┼───────────────────┐
        │                   │                   │
┌───────▼────────┐  ┌──────▼─────────┐  ┌─────▼──────────┐
│   PostgreSQL   │  │     Ollama     │  │  File System   │
│   + pgvector   │  │   (Local LLM)  │  │   (Uploads)    │
│                │  │                │  │                │
│  - User Data   │  │  - Chat Model  │  │  - PDF Files   │
│  - Courses     │  │  - Embeddings  │  │  - Materials   │
│  - Vectors     │  │  - RAG Engine  │  │                │
└────────────────┘  └────────────────┘  └────────────────┘
```

### Data Flow: RAG-Powered AI Tutoring

```
┌─────────────┐
│   Student   │
│   Question  │
└──────┬──────┘
       │
       ▼
┌─────────────────────────────────────┐
│  1. Question Embedding              │
│     (nomic-embed-text)              │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  2. Vector Similarity Search        │
│     (pgvector cosine distance)      │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  3. Context Retrieval               │
│     (Top-k relevant chunks)         │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  4. Prompt Construction             │
│     (Question + Context)            │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  5. LLM Generation                  │
│     (llama3.2)                      │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  6. Response + Source Citations     │
│     (Answer with page references)   │
└─────────────────────────────────────┘
```

---

## 📦 Prerequisites

### Required Software

| Software | Version | Purpose | Installation |
|----------|---------|---------|--------------|
| **Node.js** | 20+ | JavaScript runtime | [Download](https://nodejs.org/) |
| **PostgreSQL** | 15+ | Database server | [Download](https://www.postgresql.org/download/) |
| **pgvector** | Latest | Vector extension | [Install Guide](https://github.com/pgvector/pgvector#installation) |
| **Ollama** | Latest | Local LLM hosting | [Download](https://ollama.ai/) |
| **Git** | Latest | Version control | [Download](https://git-scm.com/) |

### System Requirements

```
Minimum:
- CPU: 4 cores
- RAM: 8 GB
- Storage: 20 GB free space
- OS: Windows 10+, macOS 10.15+, Linux (Ubuntu 20.04+)

Recommended:
- CPU: 8+ cores
- RAM: 16+ GB
- Storage: 50+ GB SSD
- GPU: Optional (for faster Ollama inference)
```

---

## 🚀 Installation

### 1️⃣ Clone the Repository

```bash
git clone https://github.com/teddy800/AI_Tutoring_platform.git
cd AI_Tutoring_platform
```

### 2️⃣ Database Setup

#### Install pgvector Extension

```bash
# macOS (via Homebrew)
brew install pgvector

# Ubuntu/Debian
sudo apt install postgresql-contrib-15

# Windows
# Download from: https://github.com/pgvector/pgvector/releases
```

#### Create Database

```bash
# Create database
createdb ai_tutor_db

# Run schema
psql -d ai_tutor_db -f server/database/schema.sql

# Verify tables
psql -d ai_tutor_db -c "\dt"
```

### 3️⃣ Ollama Setup

```bash
# Install Ollama (visit https://ollama.ai for your OS)

# Pull required models
ollama pull llama3.2
ollama pull nomic-embed-text

# Start Ollama server (runs in background)
ollama serve

# Verify models
ollama list
```

### 4️⃣ Backend Setup

```bash
cd server

# Copy environment file
cp .env.example .env

# Edit .env with your configurations
# REQUIRED: Update DATABASE_URL with your PostgreSQL password
# REQUIRED: Set a strong JWT_SECRET (32+ characters)

# Install dependencies
npm install

# Start development server
npm run dev
```

**Expected Output:**
```
AI Tutor API listening on http://localhost:4000
```

### 5️⃣ Frontend Setup

**Open a new terminal:**

```bash
cd client

# Copy environment file
cp .env.example .env

# Install dependencies
npm install

# Start development server
npm run dev
```

**Expected Output:**
```
  VITE v6.0.7  ready in 500 ms
  ➜  Local:   http://localhost:5173/
  ➜  Network: http://192.168.1.x:5173/
```

### 6️⃣ Access the Application

🌐 **Open your browser:** http://localhost:5173

---

## ⚙️ Configuration

### Backend Environment Variables

Create `server/.env` with the following configuration:

```bash
# Server Configuration
PORT=4000
CLIENT_ORIGIN=http://localhost:5173

# Database Configuration (PostgreSQL + pgvector)
DATABASE_URL=postgresql://postgres:YOUR_PASSWORD@localhost:5432/ai_tutor_db

# Authentication (JWT)
JWT_SECRET=your-super-secret-jwt-key-minimum-32-characters-required
JWT_EXPIRES_IN=7d

# File Upload Configuration
UPLOAD_DIR=uploads
MAX_FILE_MB=12

# Ollama Configuration
OLLAMA_URL=http://localhost:11434
OLLAMA_CHAT_MODEL=llama3.2
OLLAMA_EMBED_MODEL=nomic-embed-text
VECTOR_DIMENSIONS=768
```

### Frontend Environment Variables

Create `client/.env` with:

```bash
VITE_API_URL=http://localhost:4000/api
```

### Advanced Configuration Options

#### Using Different Ollama Models

```bash
# For better performance (requires more RAM)
OLLAMA_CHAT_MODEL=llama3:70b

# For multilingual support
OLLAMA_CHAT_MODEL=mistral

# For different embedding dimensions
OLLAMA_EMBED_MODEL=mxbai-embed-large
VECTOR_DIMENSIONS=1024  # Must match model output
```

**⚠️ Important:** If changing embedding models, update the database schema:

```sql
ALTER TABLE document_chunks 
ALTER COLUMN embedding TYPE vector(1024);
```

---

## 📖 Usage

### First-Time Setup

#### 1. Create Your Account

Navigate to http://localhost:5173 and click **"New student? Create account"**

- All new registrations default to **Student** role
- Provide full name, email, and password (8+ characters)

#### 2. Promote to Lecturer/Admin (Development Only)

```sql
-- Connect to database
psql -d ai_tutor_db

-- Promote user to lecturer
UPDATE users 
SET role = 'lecturer' 
WHERE email = 'your-email@example.com';

-- Or promote to admin
UPDATE users 
SET role = 'admin' 
WHERE email = 'admin@example.com';
```

**🔒 Security Note:** Never expose role promotion in production APIs.

### Common Workflows

#### 📚 For Lecturers: Creating a Course

1. **Sign in** as lecturer
2. Navigate to **"Create a course"** section
3. Fill in:
   - Course title: `"Introduction to AI"`
   - Course code: `"CS401"`
   - Description: `"Learn AI fundamentals"`
4. Click **"Create course"** (auto-published)

#### 📄 Uploading Course Materials

1. **Select** your course from the dashboard
2. Click **"Upload PDF"** button
3. Choose a PDF file (max 12 MB)
4. Click **"Upload and index"**
5. Wait for processing (shown in notification)

**Processing includes:**
- Text extraction from PDF
- Chunking into 1100-character segments
- Generating embeddings for each chunk
- Storing vectors in PostgreSQL

#### 🎓 For Students: Enrolling and Learning

1. **Browse** available courses
2. Click **"Enroll"** on desired course
3. Access **AI Tutor** chat interface
4. Ask questions about course materials
5. Take **AI-generated quizzes**
6. Track your **progress**

#### 🤖 Using the AI Tutor

```
Example Questions:
- "Explain the concept of gradient descent"
- "What are the main types of machine learning?"
- "How does backpropagation work?"
- "Summarize chapter 3 of the uploaded PDF"
```

**Responses include:**
- Detailed answers based on course materials
- Source citations (filename + page number)
- Context from relevant document chunks

---

## 🔌 API Documentation

### Base URL

```
http://localhost:4000/api
```

### Authentication

All protected routes require JWT token in header:

```http
Authorization: Bearer <your_jwt_token>
```

### Endpoints Overview

#### 🔐 Authentication

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/auth/register` | Create student account | ❌ |
| POST | `/auth/login` | Login and get JWT | ❌ |
| GET | `/auth/me` | Get current user | ✅ |

#### 📚 Courses

| Method | Endpoint | Description | Auth Required | Roles |
|--------|----------|-------------|---------------|-------|
| GET | `/courses` | List all courses | ✅ | All |
| POST | `/courses` | Create course | ✅ | Lecturer, Admin |
| GET | `/courses/:id` | Get course details | ✅ | All |
| PUT | `/courses/:id` | Update course | ✅ | Owner, Admin |
| DELETE | `/courses/:id` | Delete course | ✅ | Owner, Admin |

#### 📝 Enrollments

| Method | Endpoint | Description | Auth Required | Roles |
|--------|----------|-------------|---------------|-------|
| POST | `/enrollments/:courseId` | Enroll in course | ✅ | Student |
| GET | `/enrollments/mine` | My enrollments | ✅ | Student |

#### 📄 Materials

| Method | Endpoint | Description | Auth Required | Roles |
|--------|----------|-------------|---------------|-------|
| POST | `/materials/:courseId` | Upload PDF | ✅ | Lecturer, Admin |
| GET | `/materials/course/:courseId` | List materials | ✅ | All enrolled |

#### 🤖 AI Tutor

| Method | Endpoint | Description | Auth Required | Roles |
|--------|----------|-------------|---------------|-------|
| POST | `/tutor/:courseId/chat` | Ask AI tutor | ✅ | Enrolled students |

**Request Body:**
```json
{
  "question": "What is machine learning?"
}
```

**Response:**
```json
{
  "answer": "Machine learning is...",
  "sources": [
    {
      "filename": "ml-basics.pdf",
      "page": 5,
      "content": "..."
    }
  ]
}
```

#### 🧪 Quizzes

| Method | Endpoint | Description | Auth Required | Roles |
|--------|----------|-------------|---------------|-------|
| POST | `/quizzes/:courseId/generate` | Generate quiz | ✅ | Lecturer, Admin |
| GET | `/quizzes/course/:courseId` | List quizzes | ✅ | All enrolled |
| POST | `/quizzes/:quizId/attempt` | Submit quiz | ✅ | Student |

**Generate Quiz Request:**
```json
{
  "count": 5
}
```

**Submit Quiz Request:**
```json
{
  "answers": [0, 2, 1, 3, 0]
}
```

**Submit Quiz Response:**
```json
{
  "score": 4,
  "total": 5,
  "percentage": 80,
  "review": [
    {
      "correct": true,
      "correct_index": 0,
      "explanation": "Correct! Because..."
    }
  ]
}
```

#### 📊 Progress

| Method | Endpoint | Description | Auth Required | Roles |
|--------|----------|-------------|---------------|-------|
| GET | `/progress/me` | My progress | ✅ | Student |

**Response:**
```json
{
  "courses": [
    {
      "course_id": "uuid",
      "title": "Introduction to AI",
      "attempts": 5,
      "average_percent": 85
    }
  ]
}
```

### API Response Format

#### Success Response

```json
{
  "data": { ... },
  "message": "Operation successful"
}
```

#### Error Response

```json
{
  "message": "Error description",
  "error": "Detailed error (dev mode only)"
}
```

### Rate Limiting

```
Default: 100 requests per 15 minutes per IP
Adjust in: server/src/app.ts
```

---

## 🗄 Database Schema

### Entity Relationship Diagram

```
┌─────────────┐         ┌─────────────┐         ┌─────────────┐
│    users    │────┬───▶│   courses   │◀───┬────│ enrollments │
└─────────────┘    │    └─────────────┘    │    └─────────────┘
       │           │           │            │
       │           │           │            │
       ▼           │           ▼            │
┌─────────────┐   │    ┌─────────────┐    │
│   quizzes   │   │    │  materials  │    │
└─────────────┘   │    └─────────────┘    │
       │           │           │            │
       ▼           │           ▼            │
┌─────────────┐   │    ┌─────────────┐    │
│quiz_attempts│   │    │document_    │    │
└─────────────┘   │    │  chunks     │    │
                  │    └─────────────┘    │
                  │           │            │
                  │           │            │
                  └───────────┴────────────┘
```

### Core Tables

#### users

```sql
CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  full_name VARCHAR(160) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  password_hash TEXT NOT NULL,
  role VARCHAR(20) DEFAULT 'student' CHECK (role IN ('student','lecturer','admin')),
  created_at TIMESTAMPTZ DEFAULT NOW()
);
```

#### courses

```sql
CREATE TABLE courses (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title VARCHAR(200) NOT NULL,
  course_code VARCHAR(50) UNIQUE NOT NULL,
  description TEXT DEFAULT '',
  lecturer_id UUID REFERENCES users(id),
  is_published BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);
```

#### document_chunks (Vector Storage)

```sql
CREATE TABLE document_chunks (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  material_id UUID REFERENCES materials(id) ON DELETE CASCADE,
  course_id UUID REFERENCES courses(id) ON DELETE CASCADE,
  page_number INTEGER DEFAULT 1,
  chunk_index INTEGER NOT NULL,
  content TEXT NOT NULL,
  embedding vector(768),  -- pgvector type
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(material_id, chunk_index)
);

CREATE INDEX chunks_course_idx ON document_chunks(course_id);
CREATE INDEX chunks_material_idx ON document_chunks(material_id);
```

### Vector Search Query

```sql
-- Find most relevant chunks for a question
SELECT 
  content,
  page_number,
  materials.original_name as filename,
  1 - (embedding <=> $1::vector) as similarity
FROM document_chunks
JOIN materials ON materials.id = material_id
WHERE course_id = $2
ORDER BY embedding <=> $1::vector
LIMIT 5;
```

---

## 🔒 Security

### Implemented Security Measures

✅ **Authentication & Authorization**
- JWT-based stateless authentication
- Role-based access control (RBAC)
- Password hashing with bcrypt (10 rounds)
- Token expiration and refresh

✅ **Input Validation**
- Zod schema validation on all inputs
- SQL injection prevention (parameterized queries)
- File type validation (PDF only)
- File size limits (12 MB default)

✅ **API Security**
- CORS configuration
- Rate limiting (100 req/15min)
- Helmet.js security headers
- Request sanitization

✅ **Data Protection**
- Environment variable isolation
- Secure password storage
- Database connection pooling
- Error message sanitization (no stack traces in production)

### Security Best Practices

#### 🔐 Production Deployment Checklist

```bash
# 1. Use strong JWT secret
JWT_SECRET=$(openssl rand -base64 32)

# 2. Enable HTTPS
# Use reverse proxy (nginx/Apache) with SSL certificates

# 3. Update CORS origins
CLIENT_ORIGIN=https://yourdomain.com

# 4. Set secure database credentials
DATABASE_URL=postgresql://user:strongpass@host:5432/db?ssl=true

# 5. Enable PostgreSQL SSL
# In postgresql.conf: ssl = on

# 6. Restrict file uploads
MAX_FILE_MB=10
ALLOWED_FILE_TYPES=application/pdf

# 7. Add malware scanning
# Integrate ClamAV or similar

# 8. Enable audit logging
# Log all authentication attempts and sensitive operations

# 9. Regular security updates
npm audit fix
npm outdated

# 10. Backup strategy
# Regular PostgreSQL backups + disaster recovery plan
```

#### 🚨 Known Security Considerations

⚠️ **Current Status**: Development/Educational Project

**Before Production:**
1. Add email verification
2. Implement password reset flow
3. Add multi-factor authentication (MFA)
4. Implement session management
5. Add CAPTCHA to prevent bots
6. Set up monitoring and alerting
7. Implement database encryption at rest
8. Add Content Security Policy (CSP)
9. Implement API versioning
10. Add comprehensive audit logging

---

## 🧪 Testing

### Running Tests

```bash
# Backend tests
cd server
npm test

# Frontend tests
cd client
npm test

# End-to-end tests
npm run test:e2e

# Coverage report
npm run test:coverage
```

### Manual Testing Checklist

#### ✅ Authentication Flow
- [ ] Register new student account
- [ ] Login with valid credentials
- [ ] Login with invalid credentials
- [ ] Access protected route without token
- [ ] Token expiration handling

#### ✅ Course Management
- [ ] Create course as lecturer
- [ ] Update course details
- [ ] Delete course
- [ ] Publish/unpublish course
- [ ] View course list

#### ✅ Material Upload
- [ ] Upload valid PDF
- [ ] Upload invalid file type
- [ ] Upload oversized file
- [ ] View uploaded materials
- [ ] Delete material

#### ✅ AI Tutor
- [ ] Ask question before material upload
- [ ] Ask question after material upload
- [ ] Verify source citations
- [ ] Test with various question types
- [ ] Check response quality

#### ✅ Quiz Functionality
- [ ] Generate quiz
- [ ] Take quiz
- [ ] Submit answers
- [ ] View results
- [ ] Check explanations

#### ✅ Progress Tracking
- [ ] View student progress
- [ ] Check quiz attempt history
- [ ] Verify average calculations

---

## 🚢 Deployment

### Docker Deployment (Recommended)

#### 1. Create Dockerfile

```dockerfile
# Backend Dockerfile (server/Dockerfile)
FROM node:20-alpine

WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production
COPY . .
RUN npm run build

EXPOSE 4000
CMD ["npm", "start"]
```

#### 2. Create docker-compose.yml

```yaml
version: '3.8'

services:
  postgres:
    image: pgvector/pgvector:pg15
    environment:
      POSTGRES_DB: ai_tutor_db
      POSTGRES_PASSWORD: ${DB_PASSWORD}
    volumes:
      - postgres_data:/var/lib/postgresql/data
      - ./server/database/schema.sql:/docker-entrypoint-initdb.d/schema.sql
    ports:
      - "5432:5432"

  backend:
    build: ./server
    environment:
      DATABASE_URL: postgresql://postgres:${DB_PASSWORD}@postgres:5432/ai_tutor_db
      JWT_SECRET: ${JWT_SECRET}
      OLLAMA_URL: http://ollama:11434
    depends_on:
      - postgres
      - ollama
    ports:
      - "4000:4000"

  frontend:
    build: ./client
    environment:
      VITE_API_URL: http://localhost:4000/api
    ports:
      - "5173:5173"
    depends_on:
      - backend

  ollama:
    image: ollama/ollama:latest
    volumes:
      - ollama_data:/root/.ollama
    ports:
      - "11434:11434"

volumes:
  postgres_data:
  ollama_data:
```

#### 3. Deploy

```bash
# Build and start
docker-compose up -d

# Pull Ollama models
docker exec -it ai-tutor-ollama ollama pull llama3.2
docker exec -it ai-tutor-ollama ollama pull nomic-embed-text

# View logs
docker-compose logs -f

# Stop
docker-compose down
```

### Cloud Deployment Options

#### ☁️ AWS Deployment

```
EC2 Instance:
- t3.large or larger (8GB+ RAM for Ollama)
- Ubuntu 22.04 LTS

RDS PostgreSQL:
- PostgreSQL 15+ with pgvector extension
- Multi-AZ for production

S3:
- Store uploaded PDF files
- Configure CORS

CloudFront:
- CDN for frontend assets

Application Load Balancer:
- SSL termination
- Health checks
```

#### ☁️ Heroku Deployment

```bash
# Create apps
heroku create ai-tutor-backend
heroku create ai-tutor-frontend

# Add PostgreSQL
heroku addons:create heroku-postgresql:standard-0 --app ai-tutor-backend

# Deploy backend
git subtree push --prefix server heroku main

# Deploy frontend
git subtree push --prefix client heroku main
```

**Note:** Ollama requires dedicated compute instance; consider external AI API.

#### ☁️ DigitalOcean App Platform

```yaml
# app.yaml
name: ai-tutor-platform
services:
  - name: backend
    source_dir: server
    run_command: npm start
    envs:
      - key: DATABASE_URL
        type: SECRET
  
  - name: frontend
    source_dir: client
    build_command: npm run build
    
databases:
  - name: postgres
    engine: PG
    version: "15"
```

### Environment-Specific Configuration

#### Production

```bash
NODE_ENV=production
PORT=4000
DATABASE_URL=<production-db-url>
JWT_SECRET=<strong-random-secret>
CORS_ORIGIN=https://yourdomain.com
RATE_LIMIT_MAX=50
RATE_LIMIT_WINDOW=900000
```

#### Staging

```bash
NODE_ENV=staging
PORT=4000
DATABASE_URL=<staging-db-url>
JWT_SECRET=<staging-secret>
CORS_ORIGIN=https://staging.yourdomain.com
```

---

## 🐛 Troubleshooting

### Common Issues

#### 1. Database Connection Failed

**Error:** `Connection refused at localhost:5432`

**Solutions:**
```bash
# Check if PostgreSQL is running
sudo systemctl status postgresql

# Start PostgreSQL
sudo systemctl start postgresql

# Verify connection
psql -U postgres -d ai_tutor_db

# Check DATABASE_URL in .env
# Ensure password matches PostgreSQL user
```

#### 2. Ollama Models Not Found

**Error:** `Model llama3.2 not found`

**Solutions:**
```bash
# Check if Ollama is running
curl http://localhost:11434/api/tags

# Pull models
ollama pull llama3.2
ollama pull nomic-embed-text

# Verify models
ollama list

# Restart Ollama
ollama serve
```

#### 3. PDF Upload Fails

**Error:** `Could not extract text from PDF`

**Solutions:**
- Ensure PDF is not scanned/image-based (needs OCR)
- Check file size (max 12 MB by default)
- Verify UPLOAD_DIR exists and has write permissions
- Check disk space

```bash
# Create upload directory
mkdir -p server/uploads
chmod 755 server/uploads
```

#### 4. Frontend Cannot Connect to Backend

**Error:** `Network Error / CORS`

**Solutions:**
```bash
# Check backend is running
curl http://localhost:4000/api/health

# Verify VITE_API_URL in client/.env
# Check CLIENT_ORIGIN in server/.env

# Clear browser cache
# Restart both servers
```

#### 5. JWT Token Invalid

**Error:** `Invalid token or jwt malformed`

**Solutions:**
```bash
# Clear localStorage in browser
localStorage.removeItem('ai_tutor_token')

# Ensure JWT_SECRET is consistent
# Check token expiration (default 7 days)
# Verify server time is correct
```

### Debug Mode

Enable detailed logging:

```bash
# Backend debug
DEBUG=express:* npm run dev

# Frontend debug (browser console)
localStorage.setItem('debug', 'ai-tutor:*')
```

### Performance Issues

#### Slow AI Responses

**Solutions:**
1. Use smaller Ollama models (llama3:8b)
2. Increase hardware resources
3. Reduce chunk retrieval count
4. Optimize vector search queries
5. Add response caching

#### High Memory Usage

**Solutions:**
```bash
# Limit Ollama memory
export OLLAMA_MAX_LOADED_MODELS=1
export OLLAMA_NUM_PARALLEL=1

# Increase Node.js memory
node --max-old-space-size=4096 dist/server.js
```

### Getting Help

📧 **Email:** support@ai-tutor-platform.com
🐛 **Issues:** [GitHub Issues](https://github.com/teddy800/AI_Tutoring_platform/issues)
💬 **Discussions:** [GitHub Discussions](https://github.com/teddy800/AI_Tutoring_platform/discussions)
📚 **Wiki:** [Project Wiki](https://github.com/teddy800/AI_Tutoring_platform/wiki)

---

## 🤝 Contributing

We welcome contributions from the community! Whether it's bug fixes, new features, documentation improvements, or translations, every contribution helps.

### How to Contribute

#### 1. Fork the Repository

```bash
# Fork on GitHub, then clone
git clone https://github.com/YOUR_USERNAME/AI_Tutoring_platform.git
cd AI_Tutoring_platform
```

#### 2. Create a Branch

```bash
# Create feature branch
git checkout -b feature/amazing-feature

# Or bug fix branch
git checkout -b fix/bug-description
```

#### 3. Make Changes

```bash
# Make your changes
# Add tests
# Update documentation
```

#### 4. Test Your Changes

```bash
# Run tests
npm test

# Run linter
npm run lint

# Build to verify
npm run build
```

#### 5. Commit Changes

```bash
# Stage changes
git add .

# Commit with descriptive message
git commit -m "feat: add amazing feature

- Detailed description
- What changed
- Why it changed"
```

**Commit Message Convention:**
```
feat: new feature
fix: bug fix
docs: documentation changes
style: code style changes
refactor: code refactoring
test: test additions/changes
chore: maintenance tasks
```

#### 6. Push and Create PR

```bash
# Push to your fork
git push origin feature/amazing-feature

# Create Pull Request on GitHub
```

### Development Guidelines

#### Code Style

```typescript
// Use TypeScript strict mode
// Follow Airbnb style guide
// Use meaningful variable names
// Add JSDoc comments for functions

/**
 * Generates AI-powered quiz questions from course materials
 * @param courseId - UUID of the course
 * @param count - Number of questions to generate
 * @returns Array of quiz questions with options
 */
async function generateQuiz(courseId: string, count: number): Promise<Question[]> {
  // Implementation
}
```

#### Testing Requirements

- Unit tests for business logic
- Integration tests for API endpoints
- E2E tests for critical user flows
- Minimum 80% code coverage

#### Documentation

- Update README for new features
- Add JSDoc comments
- Update API documentation
- Include examples

### Areas for Contribution

#### 🌟 High Priority

- [ ] Mobile responsive UI improvements
- [ ] Real-time chat with WebSockets
- [ ] Multi-language support (i18n)
- [ ] Advanced analytics dashboard
- [ ] Email notifications
- [ ] OAuth integration (Google, GitHub)

#### 🚀 Feature Requests

- [ ] Video lecture support
- [ ] Discussion forums
- [ ] Assignment submission system
- [ ] Calendar/scheduling
- [ ] Gamification (badges, leaderboards)
- [ ] Dark mode theme

#### 🐛 Known Bugs

- [ ] Quiz review UI overflow on mobile
- [ ] Progress chart animation glitch
- [ ] File upload progress indicator
- [ ] Session timeout handling

#### 📚 Documentation

- [ ] API reference with examples
- [ ] Deployment guide for various platforms
- [ ] Video tutorials
- [ ] Translation to other languages

### Recognition

Contributors will be acknowledged in:
- README Contributors section
- Release notes
- Project website (coming soon)

---

## 📄 License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

```
MIT License

Copyright (c) 2024 AI Tutoring Platform

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## 🙏 Acknowledgments

### Technologies

- **React Team** - For the amazing UI library
- **Vercel** - For Vite and Next.js
- **PostgreSQL Global Development Group** - For the robust database
- **pgvector Team** - For vector similarity search
- **Ollama** - For local LLM hosting
- **Meta AI** - For Llama models
- **Express.js Team** - For the web framework

### Inspiration

This project was inspired by the need for accessible, AI-powered education platforms that respect student privacy and can run locally.

### Special Thanks

- All contributors who have helped improve this project
- The open-source community for tools and libraries
- Beta testers for valuable feedback

---

## 📞 Contact & Support

### Project Links

- 🌐 **Website:** Coming soon
- 📂 **Repository:** [GitHub](https://github.com/teddy800/AI_Tutoring_platform)
- 📧 **Email:** teddy800@example.com
- 🐦 **Twitter:** [@ai_tutor_platform](https://twitter.com/ai_tutor_platform)
- 💼 **LinkedIn:** [AI Tutoring Platform](https://linkedin.com/company/ai-tutor)

### Community

- 💬 **Discord:** [Join our server](https://discord.gg/ai-tutor)
- 📱 **Telegram:** [AI Tutor Community](https://t.me/ai_tutor)
- 📺 **YouTube:** [Tutorial Videos](https://youtube.com/@ai-tutor)

---

## 📊 Project Status

![GitHub Stars](https://img.shields.io/github/stars/teddy800/AI_Tutoring_platform?style=social)
![GitHub Forks](https://img.shields.io/github/forks/teddy800/AI_Tutoring_platform?style=social)
![GitHub Issues](https://img.shields.io/github/issues/teddy800/AI_Tutoring_platform)
![GitHub Pull Requests](https://img.shields.io/github/issues-pr/teddy800/AI_Tutoring_platform)
![Last Commit](https://img.shields.io/github/last-commit/teddy800/AI_Tutoring_platform)

### Roadmap

#### Q1 2025
- [ ] Mobile app (React Native)
- [ ] Advanced analytics
- [ ] Real-time collaboration
- [ ] Video integration

#### Q2 2025
- [ ] Multi-tenant support
- [ ] White-label solution
- [ ] API marketplace
- [ ] Plugin system

#### Q3 2025
- [ ] Enterprise features
- [ ] SSO integration
- [ ] Advanced reporting
- [ ] Compliance certifications

---

<div align="center">

### ⭐ Star this repository if you find it helpful!

Made with ❤️ by [Teddy](https://github.com/teddy800)

**Happy Learning! 🎓**

</div>
