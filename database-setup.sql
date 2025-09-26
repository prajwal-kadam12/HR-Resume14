-- Database Setup for HR Resume Management System
-- This file contains the SQL commands for setting up the database

-- Enable UUID generation extension (required for gen_random_uuid())
CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- Create the resumes table with the correct schema that matches the application
-- Note: This matches the Drizzle ORM schema in shared/schema.ts

CREATE TABLE IF NOT EXISTS resumes (
    id VARCHAR PRIMARY KEY DEFAULT gen_random_uuid(),
    file_name TEXT NOT NULL,
    original_name TEXT NOT NULL,
    file_size INTEGER NOT NULL,
    file_type TEXT NOT NULL,
    candidate_name TEXT,
    email TEXT,
    position TEXT,
    file_path TEXT NOT NULL,
    uploaded_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW() NOT NULL
);

-- Create indexes for better query performance
CREATE INDEX IF NOT EXISTS idx_resumes_candidate_name ON resumes(candidate_name);
CREATE INDEX IF NOT EXISTS idx_resumes_email ON resumes(email);
CREATE INDEX IF NOT EXISTS idx_resumes_file_type ON resumes(file_type);
CREATE INDEX IF NOT EXISTS idx_resumes_uploaded_at ON resumes(uploaded_at);
CREATE INDEX IF NOT EXISTS idx_resumes_position ON resumes(position);

-- Sample queries for testing and data retrieval

-- Get all resumes
SELECT * FROM resumes ORDER BY uploaded_at DESC;

-- Get resume statistics
SELECT 
    COUNT(*) as total_resumes,
    COUNT(DISTINCT candidate_name) as unique_candidates,
    COUNT(DISTINCT email) as unique_emails,
    AVG(file_size) as avg_file_size,
    MAX(uploaded_at) as latest_upload
FROM resumes;

-- Search by candidate name
SELECT * FROM resumes WHERE candidate_name ILIKE '%John%' ORDER BY uploaded_at DESC;

-- Filter by file type
SELECT * FROM resumes WHERE file_type = 'application/pdf' ORDER BY uploaded_at DESC;

-- Get recent uploads (last 7 days)
SELECT * FROM resumes 
WHERE uploaded_at >= NOW() - INTERVAL '7 days' 
ORDER BY uploaded_at DESC;

-- Advanced search example (multiple criteria)
SELECT * FROM resumes 
WHERE candidate_name ILIKE '%engineer%' 
   AND file_type = 'application/pdf' 
   AND uploaded_at >= '2025-01-01'
ORDER BY uploaded_at DESC;

-- Clean up test data (use with caution)
-- DELETE FROM resumes WHERE candidate_name LIKE 'Test%';

-- Drop table if needed (DANGEROUS - will lose all data)
-- DROP TABLE IF EXISTS resumes;