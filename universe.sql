CREATE DATABASE universe;
\c universe
CREATE TABLE galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    galaxy_type VARCHAR(50) NOT NULL,
    age NUMERIC,
    diameter INT,
    description TEXT
);
CREATE TABLE star (
    star_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    galaxy_id INT REFERENCES galaxy(galaxy_id),
    star_type VARCHAR(50) NOT NULL,
    temperature INT NOT NULL,
    mass NUMERIC,
    is_active BOOLEAN
);
CREATE TABLE planet (
    planet_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    star_id INT REFERENCES star(star_id),
    planet_type VARCHAR(50) NOT NULL,
    diameter INT NOT NULL,
    mass NUMERIC,
    has_life BOOLEAN,
    is_gas_giant BOOLEAN
);
CREATE TABLE moon (
    moon_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    planet_id INT REFERENCES planet(planet_id),
    radius INT NOT NULL,
    distance_from_planet INT,
    orbital_period NUMERIC,
    is_spherical BOOLEAN,
    has_ice BOOLEAN
);
CREATE TABLE asteroid (
    asteroid_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    diameter INT NOT NULL,
    mass NUMERIC,
    is_potentially_hazardous BOOLEAN,
    composition TEXT
);
INSERT INTO galaxy (name, galaxy_type, age, diameter, description) VALUES
('Milky Way', 'Spiral', 13.6, 100000, 'Our home galaxy'),
('Andromeda', 'Spiral', 10.0, 220000, 'Nearest major galaxy'),
('Triangulum', 'Spiral', 12.0, 60000, 'Small spiral galaxy'),
('Whirlpool', 'Spiral', 11.0, 76000, 'Interacting galaxy'),
('Sombrero', 'Elliptical', 9.0, 50000, 'Bright nucleus'),
('Pinwheel', 'Spiral', 14.0, 170000, 'Large face-on spiral');
INSERT INTO star (name, galaxy_id, star_type, temperature, mass, is_active) VALUES
('Sun', 1, 'G-Type', 5778, 1.0, TRUE),
('Sirius A', 1, 'A-Type', 9940, 2.1, TRUE),
('Proxima Centauri', 1, 'M-Type', 3042, 0.12, TRUE),
('Rigel', 2, 'B-Type', 11000, 17.0, TRUE),
('Betelgeuse', 2, 'M-Type', 3500, 20.0, FALSE),
('Alpha Centauri A', 1, 'G-Type', 5790, 1.1, TRUE);
INSERT INTO planet (name, star_id, planet_type, diameter, mass, has_life, is_gas_giant) VALUES
('Earth', 1, 'Terrestrial', 12742, 1.0, TRUE, FALSE),
('Mars', 1, 'Terrestrial', 6779, 0.11, FALSE, FALSE),
('Jupiter', 1, 'Gas Giant', 139820, 317.8, FALSE, TRUE),
('Sirius A1', 2, 'Terrestrial', 15000, 2.1, FALSE, FALSE),
('Sirius A2', 2, 'Terrestrial', 18000, 3.3, FALSE, FALSE),
('Sirius A3', 2, 'Gas Giant', 120000, 200.0, FALSE, TRUE),
('AlphaP1', 6, 'Terrestrial', 13000, 1.1, FALSE, FALSE),
('AlphaP2', 6, 'Terrestrial', 14000, 1.2, FALSE, FALSE),
('AlphaP3', 6, 'Gas Giant', 90000, 150.0, FALSE, TRUE),
('ProximaB', 3, 'Terrestrial', 12000, 1.0, FALSE, FALSE),
('ProximaC', 3, 'Gas Giant', 80000, 50.0, FALSE, TRUE),
('ProximaD', 3, 'Terrestrial', 10000, 0.5, FALSE, FALSE);
INSERT INTO moon (name, planet_id, radius, distance_from_planet, orbital_period, has_ice, is_spherical) VALUES
('Moon', 1, 1737, 384400, 27.3, TRUE, TRUE),
('Phobos', 2, 11, 9376, 0.32, FALSE, FALSE),
('Deimos', 2, 6, 23463, 1.26, FALSE, FALSE),

('Europa', 3, 1560, 671000, 3.55, TRUE, TRUE),
('Ganymede', 3, 2634, 1070000, 7.15, TRUE, TRUE),
('Io', 3, 1821, 421700, 1.77, FALSE, TRUE),
('Callisto', 3, 2410, 1883000, 16.7, FALSE, TRUE),

('Sirius A1 Moon 1', 4, 1000, 50000, 1.5, FALSE, TRUE),
('Sirius A1 Moon 2', 4, 1200, 70000, 2.1, TRUE, TRUE),

('Sirius A2 Moon 1', 5, 900, 40000, 1.0, FALSE, TRUE),
('Sirius A2 Moon 2', 5, 1100, 60000, 1.7, TRUE, TRUE),

('Sirius A3 Moon 1', 6, 950, 45000, 1.3, FALSE, TRUE),

('AlphaP1 Moon 1', 7, 1000, 50000, 1.5, TRUE, TRUE),
('AlphaP1 Moon 2', 7, 1100, 70000, 2.0, FALSE, TRUE),

('AlphaP2 Moon 1', 8, 1050, 60000, 1.4, TRUE, TRUE),
('AlphaP3 Moon 1', 9, 980, 55000, 1.6, FALSE, TRUE),

('ProximaB Moon 1', 10, 950, 30000, 0.9, TRUE, TRUE),
('ProximaC Moon 1', 11, 1000, 40000, 1.2, FALSE, TRUE),
('ProximaC Moon 2', 11, 1050, 45000, 1.3, TRUE, TRUE),
('ProximaD Moon 1', 12, 900, 35000, 1.0, FALSE, TRUE);
INSERT INTO asteroid (name, diameter, mass, is_potentially_hazardous, composition) VALUES
('Ceres', 945, 9.39e20, FALSE, 'rock and ice'),
('Vesta', 525, 2.59e20, FALSE, 'rocky'),
('Pallas', 512, 2.11e20, TRUE, 'rock and metal');
