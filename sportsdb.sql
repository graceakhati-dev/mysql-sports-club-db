-- Week 8 Assignment: Sports Club Management System
-- Author: Grace Akhati
-- Date: 20-09-2025

-- 1. CREATE DATABASE statement
DROP DATABASE IF EXISTS sports_club_db;
CREATE DATABASE sports_club_db;
USE sports_club_db;

-- 2. CREATE TABLE statements with proper constraints
-- Table: players
CREATE TABLE players (
    player_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    position ENUM('Goalkeeper', 'Defender', 'Midfielder', 'Forward'),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15)
);

-- Table: teams
CREATE TABLE teams (
    team_id INT AUTO_INCREMENT PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL UNIQUE,
    coach_name VARCHAR(100) NOT NULL,
    founded_year YEAR
);

-- Table: matches
CREATE TABLE matches (
    match_id INT AUTO_INCREMENT PRIMARY KEY,
    match_date DATETIME NOT NULL,
    location VARCHAR(100),
    team1_id INT NOT NULL,
    team2_id INT NOT NULL,
    team1_score INT DEFAULT 0,
    team2_score INT DEFAULT 0
);

-- Table: player_team (Junction table for many-to-many relationship)
CREATE TABLE player_team (
    player_id INT NOT NULL,
    team_id INT NOT NULL,
    join_date DATE NOT NULL,
    leave_date DATE NULL,
    PRIMARY KEY (player_id, team_id, join_date)
);

-- 3. Relationship constraints (FOREIGN KEY constraints)
-- Add foreign keys to matches table
ALTER TABLE matches
ADD CONSTRAINT fk_matches_team1
    FOREIGN KEY (team1_id)
    REFERENCES teams(team_id)
    ON DELETE CASCADE,
ADD CONSTRAINT fk_matches_team2
    FOREIGN KEY (team2_id)
    REFERENCES teams(team_id)
    ON DELETE CASCADE;

-- Add foreign keys to player_team table
ALTER TABLE player_team
ADD CONSTRAINT fk_player_team_player
    FOREIGN KEY (player_id)
    REFERENCES players(player_id)
    ON DELETE CASCADE,
ADD CONSTRAINT fk_player_team_team
    FOREIGN KEY (team_id)
    REFERENCES teams(team_id)
    ON DELETE CASCADE;