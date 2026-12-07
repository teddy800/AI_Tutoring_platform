# AI Tutor — Advanced Full-Stack Graduation Project

A runnable learning platform starter with role-based access, course management, enrollment, PDF learning materials, local Ollama RAG tutoring with source citations, AI quiz generation, quiz attempts, and student progress.

## Stack
- React + TypeScript + Vite
- Node.js + Express + TypeScript
- PostgreSQL + pgvector
- Ollama (local chat and embeddings)
- JWT + bcrypt + Zod

## Prerequisites
Node.js 20+, PostgreSQL 15+ with pgvector available, and Ollama.

## 1. Database
Create a database named `ai_tutor_db`, then run `server/database/schema.sql` against it. The schema uses pgvector's 768-dimensional vector type; the default embedding model is `nomic-embed-text` (768 dimensions). If you use another embedding model, change `VECTOR_DIMENSIONS` in `.env` and the vector column in the schema to the model's output dimension.

Example (PowerShell, if psql is in PATH):
```powershell
createdb ai_tutor_db
psql -d ai_tutor_db -f server/database/schema.sql
```

## 2. Ollama
Install Ollama, then run:
```powershell
ollama pull llama3.2
ollama pull nomic-embed-text
ollama serve
```
Chat model and embedding model are configurable in `.env`.

## 3. Backend
```powershell
cd server
Copy-Item .env.example .env
# Edit .env with your PostgreSQL credentials and a long JWT_SECRET
npm install
npm run dev
```
API defaults to `http://localhost:4000`.

## 4. Frontend
Open another PowerShell terminal:
```powershell
cd client
Copy-Item .env.example .env
npm install
npm run dev
```
Open the Vite URL shown in the terminal.

## First lecturer/admin account
Registration intentionally creates **student** accounts only. For local development, register normally, then promote an account using SQL after checking its email:
```sql
UPDATE users SET role = 'lecturer' WHERE email = 'your-email@example.com';
-- Or promote a trusted account to admin:
UPDATE users SET role = 'admin' WHERE email = 'your-email@example.com';
```
Never expose role promotion in a public registration endpoint.

## API overview
- `POST /api/auth/register`, `POST /api/auth/login`, `GET /api/auth/me`
- `GET/POST /api/courses`, `GET/PUT/DELETE /api/courses/:id`
- `POST /api/enrollments/:courseId`, `GET /api/enrollments/mine`
- `POST /api/materials/:courseId` (multipart field `file`, lecturer/admin)
- `GET /api/materials/course/:courseId`
- `POST /api/tutor/:courseId/chat` `{ "question": "..." }`
- `POST /api/quizzes/:courseId/generate` `{ "count": 5 }`
- `GET /api/quizzes/course/:courseId`, `POST /api/quizzes/:quizId/attempt`
- `GET /api/progress/me`

## Important
This is a complete educational project baseline, not a production-certified service. Before public deployment, add HTTPS, rate limiting, email verification/password reset, malware scanning, object storage, audit logging, backups, and stronger operational monitoring. PDF processing and AI calls can be resource-intensive; set upload limits and deploy behind a reverse proxy.
