-- Create database
CREATE DATABASE universe;

-- Connect to database
\c universe


-- ======================
-- TABLE: galaxy
-- ======================
CREATE TABLE galaxy (
  galaxy_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  description TEXT,
  age_million_years INT,
  has_life BOOLEAN
);


-- ======================
-- TABLE: star
-- ======================
CREATE TABLE star (
  star_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  galaxy_id INT REFERENCES galaxy(galaxy_id),
  temperature INT,
  is_spherical BOOLEAN
);


-- ======================
-- TABLE: planet
-- ======================
CREATE TABLE planet (
  planet_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  star_id INT REFERENCES star(star_id),
  has_life BOOLEAN,
  distance_from_star NUMERIC
);


-- ======================
-- TABLE: moon
-- ======================
CREATE TABLE moon (
  moon_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  planet_id INT REFERENCES planet(planet_id),
  radius INT,
  is_spherical BOOLEAN
);


-- ======================
-- TABLE: asteroid (extra table)
-- ======================
CREATE TABLE asteroid (
  asteroid_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  size_km INT,
  dangerous BOOLEAN
);


-- ======================
-- SAMPLE DATA
-- ======================

INSERT INTO galaxy (name, description, age_million_years, has_life) VALUES
('Milky Way', 'Our home galaxy', 13000, TRUE),
('Andromeda', 'Nearest big galaxy', 10000, FALSE),
('Triangulum', 'Small spiral galaxy', 9000, FALSE),
('Whirlpool', 'Interacting galaxy', 8000, FALSE),
('Sombrero', 'Bright core galaxy', 11000, FALSE),
('Pinwheel', 'Large spiral galaxy', 12000, FALSE);


INSERT INTO star (name, galaxy_id, temperature, is_spherical) VALUES
('Sun', 1, 5500, TRUE),
('Proxima Centauri', 1, 3000, TRUE),
('Sirius', 1, 10000, TRUE),
('Andromeda Star 1', 2, 6000, TRUE),
('Andromeda Star 2', 2, 7000, TRUE),
('Triangulum Star', 3, 5000, TRUE);


INSERT INTO planet (name, star_id, has_life, distance_from_star) VALUES
('Earth', 1, TRUE, 1),
('Mars', 1, FALSE, 1.5),
('Venus', 1, FALSE, 0.7),
('Mercury', 1, FALSE, 0.4),
('Planet X', 2, FALSE, 2),
('Oceanus', 3, FALSE, 3),
('Aqua', 4, FALSE, 4),
('Rocky', 5, FALSE, 5),
('Iceball', 6, FALSE, 6),
('Zeta', 2, FALSE, 7),
('Nova', 3, FALSE, 8),
('Terra2', 4, FALSE, 9);


INSERT INTO moon (name, planet_id, radius, is_spherical) VALUES
('Moon', 1, 1700, TRUE),
('Phobos', 2, 11, FALSE),
('Deimos', 2, 6, FALSE),
('Europa', 6, 1500, TRUE),
('Ganymede', 6, 2600, TRUE),
('Titan', 7, 2500, TRUE),
('Luna2', 8, 1000, TRUE),
('IceMoon', 9, 800, TRUE),
('RockMoon', 10, 900, TRUE),
('DarkMoon', 11, 700, TRUE),
('BlueMoon', 12, 600, TRUE),
('RedMoon', 12, 650, TRUE);


INSERT INTO asteroid (name, size_km, dangerous) VALUES
('Ceres', 900, FALSE),
('Vesta', 500, FALSE),
('Apophis', 300, TRUE);