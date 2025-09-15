--
-- PostgreSQL database setup for Number Guessing Game
--

-- First, create database if it doesn't exist (run this from postgres database)
-- If database already exists, this will show an error but continue

CREATE DATABASE number_guess;

--
-- Now connect to number_guess database before creating table
-- You MUST run: \c number_guess
-- Or execute this file while connected to number_guess database
--

-- Drop and recreate table to ensure clean state
DROP TABLE IF EXISTS users;

-- Create users table with all constraints
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(22) UNIQUE NOT NULL,
    games_played INTEGER DEFAULT 0 NOT NULL,
    best_game INTEGER
);

-- Verify table was created
SELECT 'Table users created successfully' AS status;