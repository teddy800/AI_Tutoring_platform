# Changelog

All notable changes to the AI Tutoring Platform will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Planned
- Mobile responsive UI improvements
- Real-time chat with WebSockets
- Multi-language support (i18n)
- Email notifications
- OAuth integration (Google, GitHub)
- Video lecture support
- Discussion forums
- Advanced analytics dashboard

## [1.0.0] - 2024-12-07

### Added - Initial Release

#### Core Features
- **User Authentication System**
  - JWT-based authentication
  - Role-based access control (Student, Lecturer, Admin)
  - Secure password hashing with bcrypt
  - Session management

- **Course Management**
  - Create, read, update, delete courses
  - Course publishing system
  - Course code and description management
  - Lecturer assignment

- **Enrollment System**
  - Student course enrollment
  - Enrollment status tracking (active, completed, dropped)
  - Enrollment history

- **Material Management**
  - PDF upload functionality (max 12 MB)
  - Automatic text extraction from PDFs
  - Document chunking for RAG
  - File type validation
  - Material association with courses

- **AI-Powered Tutoring**
  - RAG (Retrieval-Augmented Generation) implementation
  - Vector similarity search using pgvector
  - Local LLM integration with Ollama
  - Source citation in AI responses
  - Context-aware question answering
  - 768-dimensional vector embeddings (nomic-embed-text)

- **Quiz System**
  - AI-generated quiz questions
  - Multiple choice questions
  - Automatic grading
  - Quiz attempt tracking
  - Detailed explanations for answers
  - Score calculation and display

- **Progress Tracking**
  - Student quiz attempt history
  - Average score calculation
  - Course-wise progress analytics
  - Performance visualization

#### Technical Stack

**Frontend**
- React 18.3.1 with TypeScript
- Vite 6.0.7 build tool
- Lucide React icons
- Modern CSS3 with animations
- Responsive design

**Backend**
- Node.js 20+ with TypeScript
- Express 4.21.2 web framework
- PostgreSQL 15+ database
- pgvector extension for vector search
- JWT authentication
- File upload with multer
- PDF parsing with pdf-parse

**AI & ML**
- Ollama integration
- llama3.2 chat model
- nomic-embed-text embedding model
- RAG pipeline implementation
- Vector similarity search

#### Security Features
- Password hashing with bcrypt (10 rounds)
- JWT token expiration (7 days default)
- Role-based access control
- Input validation with Zod
- SQL injection prevention
- File type validation
- File size limits
- CORS configuration
- Rate limiting (100 req/15min)

#### Database Schema
- Users table with role management
- Courses table with lecturer relationships
- Enrollments table with status tracking
- Materials table for file metadata
- document_chunks table with vector embeddings
- Quiz tables (quizzes, quiz_attempts)
- Chat session management tables
- Proper indexing for performance

#### API Endpoints
- Authentication (`/api/auth/*`)
  - POST /register
  - POST /login
  - GET /me

- Courses (`/api/courses/*`)
  - GET / (list all)
  - POST / (create)
  - GET /:id (details)
  - PUT /:id (update)
  - DELETE /:id (delete)

- Enrollments (`/api/enrollments/*`)
  - POST /:courseId (enroll)
  - GET /mine (my enrollments)

- Materials (`/api/materials/*`)
  - POST /:courseId (upload)
  - GET /course/:courseId (list)

- AI Tutor (`/api/tutor/*`)
  - POST /:courseId/chat (ask question)

- Quizzes (`/api/quizzes/*`)
  - POST /:courseId/generate (create quiz)
  - GET /course/:courseId (list)
  - POST /:quizId/attempt (submit)

- Progress (`/api/progress/*`)
  - GET /me (student progress)

#### Documentation
- Comprehensive README with setup instructions
- API documentation
- Database schema documentation
- Architecture diagrams
- Deployment guides
- Troubleshooting section
- Contributing guidelines
- Security best practices

#### Development Tools
- TypeScript strict mode
- TSX for development
- Hot reload for both frontend and backend
- Environment variable management
- Git ignore configuration

### Fixed
- Material upload file filter syntax error
- JSX rendering issue in progress section
- CORS configuration
- Database connection pooling

### Security
- Implemented secure password hashing
- Added JWT token validation
- File type validation for uploads
- SQL injection prevention
- Rate limiting on API endpoints
- Environment variable protection (.gitignore)

## [0.1.0] - 2024-12-01

### Added
- Project initialization
- Basic file structure
- Development environment setup

---

## Version Guidelines

### Version Format
Given a version number MAJOR.MINOR.PATCH:

1. **MAJOR** version - incompatible API changes
2. **MINOR** version - new functionality (backwards compatible)
3. **PATCH** version - bug fixes (backwards compatible)

### Release Process

1. Update version in `package.json`
2. Update CHANGELOG.md
3. Create git tag: `git tag -a v1.0.0 -m "Release v1.0.0"`
4. Push tag: `git push origin v1.0.0`
5. Create GitHub release with notes

### Change Categories

- **Added** - New features
- **Changed** - Changes to existing functionality
- **Deprecated** - Soon-to-be removed features
- **Removed** - Removed features
- **Fixed** - Bug fixes
- **Security** - Security improvements

---

## Links

- [Repository](https://github.com/teddy800/AI_Tutoring_platform)
- [Issues](https://github.com/teddy800/AI_Tutoring_platform/issues)
- [Pull Requests](https://github.com/teddy800/AI_Tutoring_platform/pulls)
- [Releases](https://github.com/teddy800/AI_Tutoring_platform/releases)
