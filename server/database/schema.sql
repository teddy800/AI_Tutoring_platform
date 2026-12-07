CREATE EXTENSION IF NOT EXISTS pgcrypto;
CREATE EXTENSION IF NOT EXISTS vector;

CREATE TABLE IF NOT EXISTS users (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), full_name VARCHAR(160) NOT NULL,
 email VARCHAR(255) NOT NULL UNIQUE, password_hash TEXT NOT NULL,
 role VARCHAR(20) NOT NULL DEFAULT 'student' CHECK (role IN ('student','lecturer','admin')),
 created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS courses (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), title VARCHAR(200) NOT NULL,
 course_code VARCHAR(50) NOT NULL UNIQUE, description TEXT NOT NULL DEFAULT '',
 lecturer_id UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
 is_published BOOLEAN NOT NULL DEFAULT FALSE, created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
 updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS enrollments (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), student_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
 course_id UUID NOT NULL REFERENCES courses(id) ON DELETE CASCADE,
 status VARCHAR(20) NOT NULL DEFAULT 'active' CHECK(status IN ('active','completed','dropped')),
 enrolled_at TIMESTAMPTZ NOT NULL DEFAULT NOW(), UNIQUE(student_id,course_id)
);
CREATE TABLE IF NOT EXISTS materials (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), course_id UUID NOT NULL REFERENCES courses(id) ON DELETE CASCADE,
 uploaded_by UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT, filename TEXT NOT NULL, original_name TEXT NOT NULL,
 mime_type TEXT NOT NULL, file_size BIGINT NOT NULL, created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS document_chunks (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), material_id UUID NOT NULL REFERENCES materials(id) ON DELETE CASCADE,
 course_id UUID NOT NULL REFERENCES courses(id) ON DELETE CASCADE, page_number INTEGER NOT NULL DEFAULT 1,
 chunk_index INTEGER NOT NULL, content TEXT NOT NULL, embedding vector(768),
 created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(), UNIQUE(material_id,chunk_index)
);
CREATE INDEX IF NOT EXISTS chunks_course_idx ON document_chunks(course_id);
CREATE INDEX IF NOT EXISTS chunks_material_idx ON document_chunks(material_id);
CREATE TABLE IF NOT EXISTS chat_sessions (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), student_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
 course_id UUID NOT NULL REFERENCES courses(id) ON DELETE CASCADE, title VARCHAR(200) NOT NULL DEFAULT 'AI Tutor Chat',
 created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS chat_messages (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), session_id UUID NOT NULL REFERENCES chat_sessions(id) ON DELETE CASCADE,
 role VARCHAR(20) NOT NULL CHECK(role IN ('user','assistant')), content TEXT NOT NULL,
 sources JSONB NOT NULL DEFAULT '[]'::jsonb, created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS quizzes (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), course_id UUID NOT NULL REFERENCES courses(id) ON DELETE CASCADE,
 created_by UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT, title VARCHAR(200) NOT NULL,
 questions JSONB NOT NULL, created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS quiz_attempts (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), quiz_id UUID NOT NULL REFERENCES quizzes(id) ON DELETE CASCADE,
 student_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE, answers JSONB NOT NULL,
 score INTEGER NOT NULL, total INTEGER NOT NULL, submitted_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
