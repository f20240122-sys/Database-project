-- AeroReserve Private Jet Charter & Crew Management ERP
-- Standalone SQL Reference File

-- =========================================================================
-- SECTION 1: RELATIONAL SCHEMA DEFINITIONS
-- =========================================================================

-- 1. Airports Table
CREATE TABLE airports (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    code VARCHAR(3) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(2) NOT NULL,
    runway_length INTEGER NOT NULL, -- in feet
    lat DECIMAL(9,6) NOT NULL,
    lng DECIMAL(9,6) NOT NULL
);

-- 2. Aircraft Table (Fleet)
CREATE TABLE aircraft (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    tail_number VARCHAR(10) UNIQUE NOT NULL,
    model VARCHAR(50) NOT NULL,
    capacity INTEGER NOT NULL, -- Passenger capacity
    hourly_rate DECIMAL(10,2) NOT NULL,
    req_landing_distance INTEGER NOT NULL, -- in feet
    total_flight_hours DECIMAL(10,2) DEFAULT 0.00,
    last_inspection_hours DECIMAL(10,2) DEFAULT 0.00,
    status VARCHAR(20) DEFAULT 'Available' CHECK (status IN ('Available', 'Maintenance', 'Booked'))
);

-- 3. Pilots Table (Crew)
CREATE TABLE pilots (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(100) NOT NULL,
    type_rating VARCHAR(100) NOT NULL, -- Matches aircraft model
    flight_hours_30d DECIMAL(5,2) DEFAULT 0.00, -- Past 30 days duty hours
    total_flight_hours DECIMAL(10,2) DEFAULT 0.00,
    status VARCHAR(20) DEFAULT 'Active' CHECK (status IN ('Active', 'On Duty', 'Off Duty'))
);

-- 3b. Crew Table (Cabin & Support Crew)
CREATE TABLE crew (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(100) NOT NULL,
    role VARCHAR(50) NOT NULL, -- e.g. Flight Attendant, Purser, Flight Engineer
    total_hours DECIMAL(10,2) DEFAULT 0.00,
    status VARCHAR(20) DEFAULT 'Active' CHECK (status IN ('Active', 'On Duty', 'Off Duty'))
);

-- 4. Bookings Table (Charter)
CREATE TABLE bookings (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    client_name VARCHAR(100) NOT NULL,
    route_from VARCHAR(3) NOT NULL,
    route_to VARCHAR(3) NOT NULL,
    aircraft_id INTEGER NOT NULL,
    pilot_id INTEGER NOT NULL,
    departure_date DATE NOT NULL,
    return_date DATE NOT NULL,
    passenger_count INTEGER NOT NULL,
    total_price DECIMAL(12,2) NOT NULL,
    status VARCHAR(20) DEFAULT 'Quoted' CHECK (status IN ('Quoted', 'Booked', 'Completed', 'Cancelled')),
    FOREIGN KEY (route_from) REFERENCES airports(code),
    FOREIGN KEY (route_to) REFERENCES airports(code),
    FOREIGN KEY (aircraft_id) REFERENCES aircraft(id),
    FOREIGN KEY (pilot_id) REFERENCES pilots(id)
);

-- 5. Flight Logs Table (FAA Logbook Records)
CREATE TABLE flight_logs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    booking_id INTEGER UNIQUE NOT NULL,
    flight_hours DECIMAL(5,2) NOT NULL,
    passenger_records TEXT,
    crew_records TEXT NOT NULL,
    date DATE NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES bookings(id)
);


-- =========================================================================
-- SECTION 2: INITIAL DATA SEEDING (RANDOMIZED AVIATION DATA)
-- =========================================================================

INSERT INTO airports (code, name, city, state, runway_length, lat, lng) VALUES
('JFK', 'John F. Kennedy Intl', 'New York', 'NY', 14511, 40.6397, -73.7789),
('LAX', 'Los Angeles Intl', 'Los Angeles', 'CA', 12091, 33.9416, -118.4085),
('ORD', 'O''Hare Intl', 'Chicago', 'IL', 13000, 41.9742, -87.9073),
('MIA', 'Miami Intl', 'Miami', 'FL', 13016, 25.7933, -80.2906),
('DFW', 'Dallas/Fort Worth Intl', 'Dallas', 'TX', 13401, 32.8959, -97.0372),
('SFO', 'San Francisco Intl', 'San Francisco', 'CA', 11870, 37.6189, -122.3749),
('ASE', 'Aspen/Pitkin County', 'Aspen', 'CO', 8006, 39.2232, -106.8688),
('SMO', 'Santa Monica Municipal', 'Santa Monica', 'CA', 3500, 34.0158, -118.4513);

INSERT INTO aircraft (tail_number, model, capacity, hourly_rate, req_landing_distance, total_flight_hours, last_inspection_hours, status) VALUES
('N700AF', 'Gulfstream G700', 19, 9500.00, 6250, 450.0, 410.0, 'Available'),
('N350AF', 'Challenger 350', 9, 5200.00, 4800, 780.0, 750.0, 'Available'),
('N800AF', 'Hawker 800XP', 8, 3800.00, 4300, 1220.0, 1130.0, 'Available'),
('N525AF', 'Citation CJ3', 7, 2900.00, 3180, 320.0, 300.0, 'Available'),
('N600AF', 'Global 6000', 16, 8500.00, 6100, 890.0, 860.0, 'Available'),
('N100AF', 'Phenom 100', 4, 1900.00, 3150, 150.0, 80.0, 'Available');

INSERT INTO pilots (name, type_rating, flight_hours_30d, total_flight_hours, status) VALUES
('Capt. Marcus Vance', 'Gulfstream G700', 85.0, 8400.0, 'Active'),
('F/O Sarah Jenkins', 'Gulfstream G700', 98.0, 2100.0, 'Active'),
('Capt. David Chen', 'Challenger 350', 45.0, 6200.0, 'Active'),
('Capt. Elena Rostova', 'Hawker 800XP', 105.0, 5400.0, 'Active'),
('F/O James Patel', 'Citation CJ3', 60.0, 1800.0, 'Active'),
('Capt. Robert Miller', 'Global 6000', 35.0, 11200.0, 'Active'),
('Capt. Linda Thompson', 'Phenom 100', 12.0, 4100.0, 'Active'),
('F/O Alan Wright', 'Challenger 350', 25.0, 950.0, 'Active');

INSERT INTO crew (name, role, total_hours, status) VALUES
('Ava Montgomery', 'Flight Attendant', 1200.0, 'Active'),
('Liam Sterling', 'Flight Attendant', 850.0, 'Active'),
('Sophia Dubois', 'Purser', 3100.0, 'Active'),
('Jackson Brooks', 'Flight Engineer', 4500.0, 'Active');

INSERT INTO bookings (client_name, route_from, route_to, aircraft_id, pilot_id, departure_date, return_date, passenger_count, total_price, status) VALUES
('AeroCorp Holdings', 'JFK', 'LAX', 1, 1, '2026-05-10', '2026-05-12', 12, 47025.00, 'Completed'),
('Geneva Wealth Management', 'LAX', 'MIA', 2, 3, '2026-05-14', '2026-05-16', 6, 24232.00, 'Completed'),
('Apex Innovations', 'ORD', 'DFW', 3, 4, '2026-05-18', '2026-05-20', 5, 12160.00, 'Booked'),
('Sovereign Capital', 'SFO', 'JFK', 5, 6, '2026-05-22', '2026-05-25', 14, 43945.00, 'Booked'),
('Nouveau Estates LLC', 'MIA', 'ASE', 4, 5, '2026-05-26', '2026-05-28', 4, 10440.00, 'Quoted');

INSERT INTO flight_logs (booking_id, flight_hours, passenger_records, crew_records, date) VALUES
(1, 4.95, 'CEO, CFO, and Executive Team', 'Capt. Marcus Vance, F/O Sarah Jenkins', '2026-05-12'),
(2, 4.66, 'VIP Client + 3 Guests', 'Capt. David Chen', '2026-05-16');


-- =========================================================================
-- SECTION 3: CORE COMPLIANCE AND OPERATIONAL SQL QUERIES
-- =========================================================================

-- 1. Direct Pricing Calculation
-- Calculated as: (Route Distance in miles / 500 mph Speed) * Aircraft Hourly Rate
-- Example for a specific aircraft (ID: 1) and distance (e.g. 2475 miles JFK -> LAX)
SELECT 
    a.tail_number, 
    a.hourly_rate, 
    2475 AS distance_miles,
    (2475 / 500.0) AS estimated_flight_hours,
    (2475 / 500.0) * a.hourly_rate AS calculated_total_price
FROM aircraft a 
WHERE a.id = 1;

-- 2. Runway Safety Checks
-- Filters aircraft whose required landing distance is less than or equal to the minimum runway length of the routes
-- Example for routing between LAX and SMO (Santa Monica) where SMO's runway is 3500 ft
SELECT * 
FROM aircraft 
WHERE req_landing_distance <= (
    SELECT MIN(runway_length) 
    FROM airports 
    WHERE code IN ('LAX', 'SMO')
);

-- 3. Pilot Duty Limit Check
-- Finds all pilots who have flown 90 or more hours in the past 30 days (FAA safety threshold limit is 100)
SELECT * 
FROM pilots 
WHERE flight_hours_30d >= 90;

-- 4. Maintenance Inspection Alert
-- Identifies aircraft that have flown 50 or more hours since their last 100-hour inspection
SELECT 
    *, 
    (total_flight_hours - last_inspection_hours) AS hours_since_last_inspection 
FROM aircraft 
WHERE (total_flight_hours - last_inspection_hours) >= 50;

-- 5. Fleet Availability Checks (Overlap Date Range Audit)
-- Identifies aircraft that are NOT booked for the date range '2026-06-01' to '2026-06-04'
SELECT * 
FROM aircraft a
WHERE a.capacity >= 4 -- Passenger Fit Check
  AND a.req_landing_distance <= (
    SELECT MIN(runway_length) FROM airports WHERE code IN ('JFK', 'LAX')
  )
  AND a.id NOT IN (
    SELECT aircraft_id FROM bookings 
    WHERE departure_date <= '2026-06-04' 
      AND return_date >= '2026-06-01'
      AND status != 'Cancelled'
  );

-- 6. Certified Pilot Search
-- Finds active pilots rated for a specific model (e.g. Challenger 350) and who are within duty limits
SELECT * 
FROM pilots 
WHERE type_rating LIKE '%Challenger 350%'
  AND flight_hours_30d < 100
  AND status = 'Active';

-- 7. Analytics: Revenue by Route
SELECT 
    route_from, 
    route_to, 
    SUM(total_price) AS revenue 
FROM bookings 
WHERE status != 'Cancelled' 
GROUP BY route_from, route_to 
ORDER BY revenue DESC;

-- 8. Analytics: Top Revenue Jet
SELECT 
    a.tail_number, 
    a.model, 
    SUM(b.total_price) AS revenue 
FROM bookings b 
JOIN aircraft a ON b.aircraft_id = a.id 
WHERE b.status != 'Cancelled' 
GROUP BY a.id 
ORDER BY revenue DESC;

-- 9. Analytics: Quote-to-Booking Conversion Rate
SELECT 
    COUNT(CASE WHEN status IN ('Booked', 'Completed') THEN 1 END) * 100.0 / COUNT(*) AS conversion_rate 
FROM bookings;


-- =========================================================================
-- SECTION 4: REAL-TIME COMPLIANCE LOGGING TRANSACTIONS
-- =========================================================================

-- Transaction when posting a post-flight log
-- Updates the aircraft flight time, pilot's 30d duty cycles, and booking status in one unit
BEGIN TRANSACTION;

-- Insert log record
INSERT INTO flight_logs (booking_id, flight_hours, passenger_records, crew_records, date) 
VALUES (3, 2.50, 'Exec VP and 3 clients', 'Capt. David Chen', '2026-05-20');

-- Update aircraft flight log clock
UPDATE aircraft 
SET total_flight_hours = total_flight_hours + 2.50 
WHERE id = 3;

-- Update pilot duty cycle and total times
UPDATE pilots 
SET flight_hours_30d = flight_hours_30d + 2.50,
    total_flight_hours = total_flight_hours + 2.50
WHERE id = 4;

-- Complete charter booking
UPDATE bookings 
SET status = 'Completed' 
WHERE id = 3;

COMMIT;


-- =========================================================================
-- SECTION 5: NEW ENTITY CRUD REFERENCE QUERIES (PILOT, AIRPLANE, AIRPORT, CREW)
-- =========================================================================

-- 1. Pilot CRUD Operations
-- Create: Add a new pilot
INSERT INTO pilots (name, type_rating, flight_hours_30d, total_flight_hours, status)
VALUES ('Capt. Alexander Mercer', 'Gulfstream G700', 0.00, 4800.00, 'Active');

-- Read: Select all pilots
SELECT * FROM pilots;

-- Delete: Remove a pilot by ID (safe deletion checking is handled by client code)
DELETE FROM pilots WHERE id = 9;


-- 2. Aircraft (Airplane) CRUD Operations
-- Create: Register a new airplane in fleet
INSERT INTO aircraft (tail_number, model, capacity, hourly_rate, req_landing_distance, total_flight_hours, last_inspection_hours, status)
VALUES ('N900AF', 'Challenger 350', 9, 5200.00, 4800, 120.00, 100.00, 'Available');

-- Read: Select all aircraft
SELECT * FROM aircraft;

-- Delete: De-register a tail number by ID
DELETE FROM aircraft WHERE id = 7;


-- 3. Airport CRUD Operations
-- Create: Register a new airport
INSERT INTO airports (code, name, city, state, runway_length, lat, lng)
VALUES ('LHR', 'London Heathrow Airport', 'London', 'UK', 12802, 51.4700, -0.4543);

-- Read: Select all airports
SELECT * FROM airports;

-- Delete: Remove an airport by ID
DELETE FROM airports WHERE id = 9;


-- 4. Crew (Cabin Crew) CRUD Operations
-- Create: Register a new cabin crew member
INSERT INTO crew (name, role, total_hours, status)
VALUES ('Natalie Portman', 'Purser', 1800.00, 'Active');

-- Read: Select all crew members
SELECT * FROM crew;

-- Delete: Delete a crew member by ID
DELETE FROM crew WHERE id = 5;
