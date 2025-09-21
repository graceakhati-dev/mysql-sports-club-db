# Sports Club Management Database

## 📋 Assignment Overview
This repository contains my solution for Week 8 Assignment - Building a Complete Database Management System using MySQL. The project implements a Sports Club Management System with proper database design principles.

## 🗃️ Database Schema
The database includes four main tables with appropriate constraints:
- **players**: Stores player information with personal details and positions
- **teams**: Contains team records with coach information  
- **matches**: Tracks match details between teams
- **player_team**: Junction table implementing many-to-many relationships

## 🔗 Relationships Implemented
- One-to-Many: Teams to Matches
- Many-to-Many: Players to Teams (via junction table)
- Proper foreign key constraints ensuring referential integrity

## 🚀 Features
- Primary and Foreign Key constraints
- NOT NULL and UNIQUE constraints
- ENUM data types for validated values
- Complete CREATE statements for all tables
- Proper database normalization

 