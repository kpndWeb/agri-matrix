-- server/schema.sql

-- 1. Users Table
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255), -- Will implement auth later
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Projects Table (Each Farm/Field)
CREATE TABLE IF NOT EXISTS projects (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    name VARCHAR(150) NOT NULL,
    location VARCHAR(255),
    total_area_sqm DECIMAL(10, 2),
    scale_ratio DECIMAL(10, 4), -- Pixels per Meter
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Land Boundaries (The Shape)
CREATE TABLE IF NOT EXISTS land_boundaries (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id) ON DELETE CASCADE,
    coordinates JSONB NOT NULL, -- Stores [{x, y}, {x, y}...]
    area_sqm DECIMAL(10, 2)
);

-- 4. Planting Plans (Grid Settings)
CREATE TABLE IF NOT EXISTS planting_plans (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id) ON DELETE CASCADE,
    plant_type VARCHAR(100) NOT NULL,
    spacing_row_cm INTEGER NOT NULL,
    spacing_col_cm INTEGER NOT NULL,
    total_seeds INTEGER,
    planted_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 5. Disease Logs (AI Tracking)
CREATE TABLE IF NOT EXISTS disease_logs (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id) ON DELETE CASCADE,
    plant_location_index INTEGER, -- Reference to specific plant in grid
    image_url VARCHAR(255),
    disease_name VARCHAR(100),
    confidence_score DECIMAL(5, 2),
    detected_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert a Dummy User for Testing (Optional)
INSERT INTO users (username, email, password_hash) 
VALUES ('Kusal', 'kusal@agrimatrix.local', 'temp_hash_123')
ON CONFLICT (email) DO NOTHING;