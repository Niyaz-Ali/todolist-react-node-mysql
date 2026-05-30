-- ============================================
-- Database Schema for TODO App
-- ============================================

-- Create database
CREATE DATABASE IF NOT EXISTS todolist;

-- Use the database
USE todolist;

-- Create todos table
CREATE TABLE IF NOT EXISTS todos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  description TEXT,
  completed BOOLEAN DEFAULT false,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insert sample data
INSERT INTO todos (title, description, completed) VALUES
('Setup Azure Account', 'Create Azure student account and verify access', true),
('Learn Docker Basics', 'Complete Docker tutorial and understand containerization', false),
('Write Dockerfiles', 'Create Dockerfiles for frontend and backend', false),
('Setup Azure Resources', 'Provision ACR, App Service, SQL Database', false),
('Create CI/CD Pipeline', 'Build Azure DevOps YAML pipeline', false),
('Deploy to Azure', 'Deploy full-stack app to Azure cloud', false);

-- Verify data
SELECT * FROM todos;
