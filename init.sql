-- Create database if not exists
-- CREATE DATABASE notes_db;

-- Use the database
-- \c notes_db;

-- Create notes table
CREATE TABLE IF NOT EXISTS notes (
  id SERIAL PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  content TEXT,
  tags JSONB
);