# Contributing to AI Tutoring Platform

First off, thank you for considering contributing to AI Tutoring Platform! It's people like you that make this project such a great tool for education.

## Table of Contents

- [Code of Conduct](#code-of-conduct)
- [How Can I Contribute?](#how-can-i-contribute)
- [Development Setup](#development-setup)
- [Pull Request Process](#pull-request-process)
- [Coding Standards](#coding-standards)
- [Commit Messages](#commit-messages)
- [Testing Guidelines](#testing-guidelines)

## Code of Conduct

### Our Pledge

We are committed to providing a welcoming and inspiring community for all. Please be respectful and constructive in your interactions.

### Our Standards

**Examples of behavior that contributes to a positive environment:**
- Using welcoming and inclusive language
- Being respectful of differing viewpoints and experiences
- Gracefully accepting constructive criticism
- Focusing on what is best for the community
- Showing empathy towards other community members

**Examples of unacceptable behavior:**
- Trolling, insulting/derogatory comments, and personal or political attacks
- Public or private harassment
- Publishing others' private information without explicit permission
- Other conduct which could reasonably be considered inappropriate

## How Can I Contribute?

### Reporting Bugs

Before creating bug reports, please check the existing issues to avoid duplicates.

**When submitting a bug report, include:**
- **Clear descriptive title**
- **Steps to reproduce** the problem
- **Expected behavior** vs **actual behavior**
- **Screenshots** if applicable
- **Environment details** (OS, Node version, browser, etc.)
- **Error messages** or logs

**Bug Report Template:**
```markdown
**Describe the bug**
A clear description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. Go to '...'
2. Click on '...'
3. See error

**Expected behavior**
What you expected to happen.

**Screenshots**
If applicable, add screenshots.

**Environment:**
- OS: [e.g., Windows 11, macOS 13]
- Node Version: [e.g., 20.10.0]
- Browser: [e.g., Chrome 120]

**Additional context**
Any other relevant information.
```

### Suggesting Features

We love feature suggestions! Please create an issue with the `enhancement` label.

**Feature Request Template:**
```markdown
**Is your feature request related to a problem?**
A clear description of the problem.

**Describe the solution you'd like**
What you want to happen.

**Describe alternatives you've considered**
Other solutions or features you've considered.

**Additional context**
Mockups, examples, or references.
```

### Your First Code Contribution

Unsure where to begin? Look for issues labeled:
- `good first issue` - Simple issues perfect for newcomers
- `help wanted` - Issues where we need community help
- `documentation` - Documentation improvements

## Development Setup

### Prerequisites

- Node.js 20+
- PostgreSQL 15+ with pgvector
- Ollama
- Git

### Setup Steps

1. **Fork and Clone**
```bash
git clone https://github.com/YOUR_USERNAME/AI_Tutoring_platform.git
cd AI_Tutoring_platform
```

2. **Install Dependencies**
```bash
# Backend
cd server
npm install

# Frontend
cd ../client
npm install
```

3. **Setup Database**
```bash
createdb ai_tutor_dev
psql -d ai_tutor_dev -f server/database/schema.sql
```

4. **Configure Environment**
```bash
# Copy and edit .env files
cp server/.env.example server/.env
cp client/.env.example client/.env
```

5. **Start Development Servers**
```bash
# Terminal 1 - Backend
cd server
npm run dev

# Terminal 2 - Frontend
cd client
npm run dev
```

## Pull Request Process

### Before Submitting

1. **Create a branch** from `main`:
```bash
git checkout -b feature/your-feature-name
# or
git checkout -b fix/bug-description
```

2. **Make your changes** following our [coding standards](#coding-standards)

3. **Write tests** for new functionality

4. **Run tests** and ensure they pass:
```bash
npm test
npm run lint
npm run build
```

5. **Update documentation** if needed

6. **Commit your changes** with clear messages (see [commit guidelines](#commit-messages))

### Submitting the PR

1. **Push to your fork**:
```bash
git push origin feature/your-feature-name
```

2. **Open a Pull Request** on GitHub

3. **Fill out the PR template**:
```markdown
## Description
Brief description of what this PR does.

## Type of Change
- [ ] Bug fix (non-breaking change fixing an issue)
- [ ] New feature (non-breaking change adding functionality)
- [ ] Breaking change (fix or feature causing existing functionality to change)
- [ ] Documentation update

## How Has This Been Tested?
Describe the tests you ran and their results.

## Checklist
- [ ] My code follows the project's style guidelines
- [ ] I have performed a self-review of my own code
- [ ] I have commented my code, particularly in hard-to-understand areas
- [ ] I have made corresponding changes to the documentation
- [ ] My changes generate no new warnings
- [ ] I have added tests that prove my fix is effective or that my feature works
- [ ] New and existing unit tests pass locally with my changes
- [ ] Any dependent changes have been merged and published

## Screenshots (if applicable)
Add screenshots to demonstrate the changes.
```

4. **Wait for review** - Maintainers will review your PR and may request changes

5. **Address feedback** if requested

6. **Celebrate!** 🎉 Once approved, your PR will be merged

## Coding Standards

### TypeScript/JavaScript

**Style Guide:** We follow the [Airbnb JavaScript Style Guide](https://github.com/airbnb/javascript)

**Key Rules:**
```typescript
// Use TypeScript strict mode
// tsconfig.json: "strict": true

// Use meaningful variable names
const userEnrollments = await getEnrollments(userId); // Good
const data = await getData(id); // Bad

// Use async/await over promises
async function fetchUser(id: string): Promise<User> {
  return await api.get(`/users/${id}`);
}

// Add JSDoc comments for functions
/**
 * Generates an AI-powered quiz for a course
 * @param courseId - UUID of the target course
 * @param questionCount - Number of questions to generate (default: 5)
 * @returns Generated quiz with questions and answers
 */
async function generateQuiz(
  courseId: string,
  questionCount: number = 5
): Promise<Quiz> {
  // Implementation
}

// Use interfaces for type definitions
interface CourseData {
  id: string;
  title: string;
  description: string;
  lecturerId: string;
}

// Prefer const over let, never use var
const MAX_FILE_SIZE = 12 * 1024 * 1024;
let uploadProgress = 0;

// Use template literals
const message = `User ${userName} enrolled in ${courseName}`;

// Use arrow functions for callbacks
courses.map(course => course.title);

// Use destructuring
const { id, title, description } = course;

// Use optional chaining
const lecturerName = course?.lecturer?.name ?? 'Unknown';
```

### React/JSX

```tsx
// Use functional components with hooks
function CourseCard({ course }: { course: Course }) {
  const [enrolled, setEnrolled] = useState(false);
  
  return (
    <div className="course-card">
      <h3>{course.title}</h3>
      <button onClick={() => setEnrolled(true)}>
        Enroll
      </button>
    </div>
  );
}

// Use TypeScript props interface
interface CourseCardProps {
  course: Course;
  onEnroll: (courseId: string) => void;
}

// Avoid inline functions in JSX (performance)
// Bad:
<button onClick={() => handleClick(id)}>Click</button>

// Good:
const handleButtonClick = useCallback(() => {
  handleClick(id);
}, [id]);
<button onClick={handleButtonClick}>Click</button>
```

### CSS

```css
/* Use BEM naming convention */
.course-card { }
.course-card__title { }
.course-card__title--highlighted { }

/* Mobile-first responsive design */
.container {
  width: 100%;
}

@media (min-width: 768px) {
  .container {
    max-width: 720px;
  }
}

/* Use CSS variables for theming */
:root {
  --primary-color: #3b82f6;
  --text-color: #1f2937;
}
```

### File Organization

```
server/
├── src/
│   ├── config/        # Configuration files
│   ├── middleware/    # Express middleware
│   ├── routes/        # API route handlers
│   ├── services/      # Business logic
│   ├── types/         # TypeScript types
│   └── utils/         # Utility functions

client/
├── src/
│   ├── components/    # React components
│   ├── hooks/         # Custom hooks
│   ├── services/      # API services
│   ├── types/         # TypeScript types
│   └── utils/         # Utility functions
```

## Commit Messages

We follow the [Conventional Commits](https://www.conventionalcommits.org/) specification.

### Format

```
<type>(<scope>): <subject>

<body>

<footer>
```

### Types

- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation only changes
- `style`: Code style changes (formatting, semicolons, etc.)
- `refactor`: Code refactoring
- `perf`: Performance improvements
- `test`: Adding or updating tests
- `chore`: Maintenance tasks
- `ci`: CI/CD changes
- `build`: Build system changes

### Examples

```bash
# Simple feature
git commit -m "feat: add quiz timer functionality"

# Bug fix with scope
git commit -m "fix(auth): resolve token expiration issue"

# Feature with detailed description
git commit -m "feat(ai): implement RAG-based context retrieval

- Add vector similarity search
- Implement chunk retrieval with ranking
- Add source citation in responses

Closes #123"

# Breaking change
git commit -m "feat!: update API response format

BREAKING CHANGE: API responses now include metadata object"
```

## Testing Guidelines

### Unit Tests

```typescript
// server/src/services/__tests__/quiz.test.ts
import { generateQuiz } from '../quiz';

describe('Quiz Generation', () => {
  it('should generate specified number of questions', async () => {
    const quiz = await generateQuiz('course-id', 5);
    expect(quiz.questions).toHaveLength(5);
  });
  
  it('should include answer options', async () => {
    const quiz = await generateQuiz('course-id', 1);
    expect(quiz.questions[0].options).toHaveLength(4);
  });
});
```

### Integration Tests

```typescript
// server/src/routes/__tests__/auth.test.ts
import request from 'supertest';
import app from '../../app';

describe('POST /api/auth/register', () => {
  it('should create new user', async () => {
    const response = await request(app)
      .post('/api/auth/register')
      .send({
        full_name: 'Test User',
        email: 'test@example.com',
        password: 'password123'
      });
    
    expect(response.status).toBe(201);
    expect(response.body).toHaveProperty('token');
  });
});
```

### E2E Tests

```typescript
// tests/e2e/enrollment.spec.ts
import { test, expect } from '@playwright/test';

test('student can enroll in course', async ({ page }) => {
  await page.goto('http://localhost:5173');
  
  // Login
  await page.fill('[name="email"]', 'student@example.com');
  await page.fill('[name="password"]', 'password');
  await page.click('button[type="submit"]');
  
  // Enroll
  await page.click('text=Introduction to AI');
  await page.click('button:has-text("Enroll")');
  
  await expect(page.locator('text=Enrolled successfully')).toBeVisible();
});
```

### Test Coverage

Aim for:
- **80%+ overall coverage**
- **90%+ for business logic**
- **100% for critical paths** (auth, payment, data integrity)

```bash
# Run with coverage
npm run test:coverage

# View coverage report
open coverage/lcov-report/index.html
```

## Documentation

### Code Documentation

```typescript
/**
 * Retrieves relevant document chunks using vector similarity search
 * 
 * @param questionEmbedding - Vector embedding of the user's question
 * @param courseId - UUID of the course to search within
 * @param limit - Maximum number of chunks to retrieve (default: 5)
 * @returns Array of relevant document chunks with metadata
 * 
 * @example
 * const chunks = await retrieveContext(embedding, 'course-123', 5);
 * 
 * @throws {DatabaseError} If vector search fails
 */
async function retrieveContext(
  questionEmbedding: number[],
  courseId: string,
  limit: number = 5
): Promise<DocumentChunk[]> {
  // Implementation
}
```

### README Updates

When adding features, update:
- Feature list
- API documentation
- Configuration options
- Usage examples

### API Documentation

Use JSDoc and generate docs with:
```bash
npm run docs:generate
```

## Questions?

Feel free to ask questions by:
- Opening an issue with the `question` label
- Joining our [Discord community](https://discord.gg/ai-tutor)
- Emailing the maintainers

## Recognition

All contributors will be recognized in:
- README Contributors section
- Release notes
- Project website

Thank you for contributing! 🎉
