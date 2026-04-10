-- Create tables for the universe database

-- Galaxy type table
CREATE TABLE galaxy_type (
    galaxy_type_id SERIAL PRIMARY KEY,
    name VARCHAR NOT NULL UNIQUE,
    description TEXT
);

-- Planet type table
CREATE TABLE planet_type (
    planet_type_id SERIAL PRIMARY KEY,
    name VARCHAR NOT NULL UNIQUE,
    description TEXT
);

-- Galaxy table
CREATE TABLE galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR NOT NULL UNIQUE,
    galaxy_type_id INT REFERENCES galaxy_type(galaxy_type_id),
    age_in_millions_of_years NUMERIC,
    has_life BOOLEAN DEFAULT FALSE,
    distance_from_earth NUMERIC
);

-- Star table
CREATE TABLE star (
    star_id SERIAL PRIMARY KEY,
    name VARCHAR NOT NULL UNIQUE,
    galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
    is_spherical BOOLEAN DEFAULT TRUE,
    age_in_millions_of_years NUMERIC,
    temperature INT,
    mass NUMERIC
);

-- Planet table
CREATE TABLE planet (
    planet_id SERIAL PRIMARY KEY,
    name VARCHAR NOT NULL UNIQUE,
    star_id INT NOT NULL REFERENCES star(star_id),
    planet_type_id INT REFERENCES planet_type(planet_type_id),
    has_life BOOLEAN DEFAULT FALSE,
    is_spherical BOOLEAN DEFAULT TRUE,
    age_in_millions_of_years NUMERIC,
    distance_from_earth NUMERIC,
    orbital_period INT
);

-- Moon table
CREATE TABLE moon (
    moon_id SERIAL PRIMARY KEY,
    name VARCHAR NOT NULL UNIQUE,
    planet_id INT NOT NULL REFERENCES planet(planet_id),
    is_spherical BOOLEAN DEFAULT FALSE,
    age_in_millions_of_years NUMERIC,
    diameter INT,
    has_atmosphere BOOLEAN DEFAULT FALSE,
    description TEXT
);

-- Insert data

-- Galaxy types
INSERT INTO galaxy_type (name, description) VALUES
('Spiral', 'Galaxies with spiral arms'),
('Elliptical', 'Egg-shaped galaxies'),
('Irregular', 'Galaxies without a regular shape');

-- Planet types
INSERT INTO planet_type (name, description) VALUES
('Terrestrial', 'Rocky planets like Earth'),
('Gas Giant', 'Large planets made of gas'),
('Ice Giant', 'Planets with icy compositions');

-- Galaxies
INSERT INTO galaxy (name, galaxy_type_id, age_in_millions_of_years, has_life, distance_from_earth) VALUES
('Milky Way', 1, 13600, TRUE, 0),
('Andromeda', 1, 10000, FALSE, 2537000),
('Triangulum', 1, 12000, FALSE, 3000000),
('Whirlpool', 1, 400, FALSE, 23000000),
('Sombrero', 2, 13250, FALSE, 29350000),
('Centaurus A', 2, 13250, FALSE, 13700000);

-- Stars
INSERT INTO star (name, galaxy_id, is_spherical, age_in_millions_of_years, temperature, mass) VALUES
('Sun', 1, TRUE, 4600, 5778, 1.0),
('Sirius', 1, TRUE, 242, 9940, 2.02),
('Vega', 1, TRUE, 455, 10000, 2.1),
('Betelgeuse', 1, TRUE, 10, 3500, 11.6),
('Rigel', 1, TRUE, 8, 11000, 21),
('Altair', 1, TRUE, 1200, 7550, 1.8);

-- Planets
INSERT INTO planet (name, star_id, planet_type_id, has_life, is_spherical, age_in_millions_of_years, distance_from_earth, orbital_period) VALUES
('Mercury', 1, 1, FALSE, TRUE, 4500, 77, 88),
('Venus', 1, 1, FALSE, TRUE, 4500, 41, 225),
('Earth', 1, 1, TRUE, TRUE, 4540, 0, 365),
('Mars', 1, 1, FALSE, TRUE, 4600, 54, 687),
('Jupiter', 1, 2, FALSE, TRUE, 4600, 588, 4333),
('Saturn', 1, 2, FALSE, TRUE, 4500, 1200, 10759),
('Uranus', 1, 3, FALSE, TRUE, 4500, 2600, 30687),
('Neptune', 1, 3, FALSE, TRUE, 4500, 4300, 60190),
('Proxima b', 2, 1, FALSE, TRUE, 4850, 4.2, 11),
('Kepler-186f', 3, 1, FALSE, TRUE, 4000, 500, 130),
('HD 209458 b', 4, 2, FALSE, TRUE, 5000, 150, 3),
('Gliese 581 c', 5, 1, FALSE, TRUE, 8000, 20, 13);

-- Moons
INSERT INTO moon (name, planet_id, is_spherical, age_in_millions_of_years, diameter, has_atmosphere, description) VALUES
('Moon', 3, TRUE, 4530, 3474, FALSE, 'Earth''s natural satellite'),
('Phobos', 4, FALSE, 4500, 22, FALSE, 'Mars''s inner moon'),
('Deimos', 4, FALSE, 4500, 12, FALSE, 'Mars''s outer moon'),
('Io', 5, TRUE, 4500, 3643, TRUE, 'Volcanic moon of Jupiter'),
('Europa', 5, TRUE, 4500, 3122, TRUE, 'Icy moon with subsurface ocean'),
('Ganymede', 5, TRUE, 4500, 5268, TRUE, 'Largest moon in the solar system'),
('Callisto', 5, TRUE, 4500, 4821, FALSE, 'Heavily cratered moon'),
('Titan', 6, TRUE, 4500, 5150, TRUE, 'Largest moon of Saturn'),
('Rhea', 6, TRUE, 4500, 1528, FALSE, 'Second largest moon of Saturn'),
('Iapetus', 6, TRUE, 4500, 1469, FALSE, 'Moon with two-tone coloration'),
('Mimas', 6, TRUE, 4500, 396, FALSE, 'Death Star-like moon'),
('Enceladus', 6, TRUE, 4500, 504, TRUE, 'Geysers on surface'),
('Tethys', 6, TRUE, 4500, 1062, FALSE, 'Wispy terrain moon'),
('Dione', 6, TRUE, 4500, 1123, FALSE, 'Heavily cratered moon'),
('Hyperion', 6, FALSE, 4500, 270, FALSE, 'Sponge-like moon'),
('Phoebe', 6, FALSE, 4500, 213, FALSE, 'Irregular moon'),
('Ariel', 7, TRUE, 4500, 1158, FALSE, 'Brightest moon of Uranus'),
('Umbriel', 7, TRUE, 4500, 1169, FALSE, 'Darkest moon of Uranus'),
('Titania', 7, TRUE, 4500, 1578, FALSE, 'Largest moon of Uranus'),
('Oberon', 7, TRUE, 4500, 1523, FALSE, 'Second largest moon of Uranus'),
('Miranda', 7, TRUE, 4500, 472, FALSE, 'Chevrons on surface'),
('Triton', 8, TRUE, 4500, 2707, TRUE, 'Largest moon of Neptune'),
('Nereid', 8, FALSE, 4500, 340, FALSE, 'Irregular moon of Neptune'),
('Proteus', 8, FALSE, 4500, 420, FALSE, 'Largest irregular moon of Neptune');