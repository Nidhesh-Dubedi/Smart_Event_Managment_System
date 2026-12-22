CREATE DATABASE smartEventSystemDB;
USE smartEventSystemDB;

-- ============================================= VENUE TABLE =========================================================
CREATE TABLE venues (
    venue_id INT PRIMARY KEY AUTO_INCREMENT,
    venue_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    capacity INT NOT NULL
);

INSERT INTO venues (venue_name, location, capacity) VALUES
('Surat International Exhibition Centre', 'Surat', 1200),
('Tagore Memorial Hall', 'Ahmedabad', 600),
('SVNIT Auditorium', 'Surat', 450),
('Pandit Deendayal Energy University Hall', 'Gandhinagar', 800),
('Mahatma Mandir Convention Centre', 'Gandhinagar', 2500),
('Gujarat University Convention Hall', 'Ahmedabad', 950),
('Science City Auditorium', 'Ahmedabad', 700),
('Vadodara Convention Centre', 'Vadodara', 1100),
('MSU Maharaja Sayajirao Hall', 'Vadodara', 550),
('Rajkot Race Course Arena', 'Rajkot', 1800),
('Hemu Gadhvi Natya Gruh', 'Rajkot', 650),
('Dumas Beach Pavilion', 'Surat', 400),
('Vesu Tech Park Amphitheatre', 'Surat', 300),
('Adajan Civic Centre', 'Surat', 500),
('Varachha Textile Trade Hall', 'Surat', 900),
('Ring Road Diamond Expo Centre', 'Surat', 1500),
('SG Highway Innovation Hub', 'Ahmedabad', 420),
('Sabarmati Riverfront Pavilion', 'Ahmedabad', 1400),
('IIM Ahmedabad Louis Kahn Plaza', 'Ahmedabad', 750),
('LD College Seminar Complex', 'Ahmedabad', 480),
('Gift City FinTech Arena', 'Gandhinagar', 620),
('Alkapuri Business Auditorium', 'Vadodara', 380),
('Sayaji Baug Open Stage', 'Vadodara', 1000),
('Kalawad Road Tech Lounge', 'Rajkot', 260),
('Bhavnagar Port Expo Hall', 'Bhavnagar', 520),
('Jamnagar Heritage Auditorium', 'Jamnagar', 440),
('Vapi Industrial Convention Hall', 'Vapi', 700),
('Navsari Agri Tech Centre', 'Navsari', 320),
('Bharuch Narmada Conference Hall', 'Bharuch', 460),
('Anand Dairy & AI Forum Hall', 'Anand', 540),
('Mehsana Town Hall', 'Mehsana', 390),
('Bhuj Kutch Craft & Design Centre', 'Bhuj', 410),
('Junagadh Girnar Seminar Hall', 'Junagadh', 350),
('Valsad Coastal Summit Venue', 'Valsad', 370),
('Nadiad Campus Auditorium', 'Nadiad', 430);

-- ============================================= ORGANIZERS TABLE =====================================================
CREATE TABLE organizers (
    organizer_id INT PRIMARY KEY AUTO_INCREMENT,
    organizer_name VARCHAR(80) NOT NULL,
    contact_email VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20) NOT NULL
);

INSERT INTO organizers (organizer_name, contact_email, phone_number) VALUES
('Gujarat Tech Guild', 'events@gujarattechguild.org', '+91-9825011101'),
('Textile Innovators Forum', 'team@textileforum.in', '+91-9825011102'),
('Campus Code Collective', 'hello@campuscode.dev', '+91-9825011103'),
('Surat AI Builders', 'contact@surataibuilders.in', '+91-9825011104'),
('Western India Cloud Society', 'ops@wicloud.org', '+91-9825011105'),
('Diamond City Analytics', 'info@diamondanalytics.in', '+91-9825011106'),
('Sabarmati Data Labs', 'hello@sabarmatidata.ai', '+91-9825011107'),
('Saurashtra Dev Network', 'team@saurashtradev.org', '+91-9825011108'),
('Baroda FinTech Council', 'events@barodafintech.in', '+91-9825011109'),
('Kutch Design & Craft Guild', 'hello@kutchcraftguild.org', '+91-9825011110'),
('Open Source Gujarat', 'maintainers@osgujarat.org', '+91-9825011111'),
('ERP & Supply Chain Club', 'desk@erpsupplyclub.in', '+91-9825011112'),
('PyData Surat Chapter', 'surat@pydata.org', '+91-9825011113'),
('MLOps India West', 'west@mlopsindia.in', '+91-9825011114'),
('Startup Gujarat Founders', 'founders@startupgujarat.co', '+91-9825011115'),
('Apparel Tech Summit', 'info@appareltech.in', '+91-9825011116'),
('CyberShield Gujarat', 'alerts@cybershieldgj.org', '+91-9825011117'),
('EdTech Educators Forum', 'edtech@educatorsgj.in', '+91-9825011118'),
('Robotics & Vision Lab', 'lab@roboticsvision.ai', '+91-9825011119'),
('GreenGrid Energy Summit', 'events@greengrid.in', '+91-9825011120'),
('HealthAI Research Group', 'research@healthaigj.org', '+91-9825011121'),
('Smart Transit Collective', 'transit@smartcitygj.in', '+91-9825011122'),
('SQL & DB Architecture Guild', 'db@sqlguild.dev', '+91-9825011123'),
('GenAI Product Studio', 'studio@genaiproduct.in', '+91-9825011124'),
('AgriSense Gujarat', 'hello@agrisense.org', '+91-9825011125'),
('Maritime Logistics Forum', 'ports@maritimegj.in', '+91-9825011126'),
('Quantum & Compute Club', 'compute@qclub.org', '+91-9825011127'),
('Design Systems India', 'ui@designsystems.in', '+91-9825011128'),
('Commerce Automation Meet', 'ops@commerceauto.in', '+91-9825011129'),
('Cloud Native Ahmedabad', 'cncf@amdcloud.org', '+91-9825011130'),
('Women in AI Surat', 'wia@suratwomenai.org', '+91-9825011131'),
('BioCompute Gujarat', 'bio@biocomputegj.org', '+91-9825011132'),
('EdgeAI Hardware Makers', 'makers@edgeaihw.in', '+91-9825011133'),
('FinOps & Cost Guild', 'finops@costguild.in', '+91-9825011134'),
('Career & Portfolio Clinic', 'mentors@portfolioclinic.in', '+91-9825011135');

-- ============================================= EVENTS TABLE ========================================================
CREATE TABLE events (
    event_id INT PRIMARY KEY AUTO_INCREMENT,
    event_name VARCHAR(80) NOT NULL,
    event_date DATE NOT NULL,
    venue_id INT NOT NULL,
    organizer_id INT NOT NULL,
    ticket_price DECIMAL(10,2),
    total_seats INT NOT NULL,
    available_seats INT NOT NULL,
    CONSTRAINT fk_events_venue FOREIGN KEY (venue_id) REFERENCES venues(venue_id),
    CONSTRAINT fk_events_organizer FOREIGN KEY (organizer_id) REFERENCES organizers(organizer_id)
);

INSERT INTO events (event_name, event_date, venue_id, organizer_id, ticket_price, total_seats, available_seats) VALUES
('AI & MLOps Summit 2027', '2027-01-18', 1, 1, 1499.00, 800, 0),
('Smart Textile ERP Expo', '2027-02-05', 2, 2, 799.00, 500, 85),
('Python & Data Hackathon', '2027-02-20', 3, 1, 299.00, 350, 0),
('RAG & Agents Workshop', '2027-03-04', 4, 4, 1199.00, 600, 150),
('Kubernetes Production Day', '2027-03-14', 5, 1, 1899.00, 1500, 310),
('Diamond Grading CV Summit', '2027-03-22', 6, 6, 999.00, 700, 200),
('Time-Series Forecasting Con', '2027-04-02', 7, 7, 899.00, 550, 95),
('Full-Stack FastAPI Bootcamp', '2027-04-10', 8, 2, 699.00, 800, 180),
('FinTech Risk Modeling Forum', '2027-04-18', 9, 2, 1299.00, 450, 60),
('Generative Apparel Design Lab', '2027-04-25', 10, 10, 599.00, 1200, 400),
('AI & MLOps Summit 2027', '2027-05-03', 11, 1, 199.00, 500, 110),
('Smart Textile ERP Expo', '2027-05-09', 12, 12, 499.00, 320, 0),
('Python & Data Hackathon', '2027-05-16', 13, 13, 0.00, 260, 0),
('RAG & Agents Workshop', '2027-05-23', 14, 13, 1099.00, 400, 90),
('Kubernetes Production Day', '2027-06-01', 15, 13, 949.00, 750, 220),
('Diamond Grading CV Summit', '2027-06-10', 16, 16, 1399.00, 1100, 350),
('Time-Series Forecasting Con', '2027-01-18', 17, 11, 1599.00, 380, 45),
('Full-Stack FastAPI Bootcamp', '2027-03-26', 18, 1, 399.00, 900, 280),
('FinTech Risk Modeling Forum', '2027-02-04', 19, 19, 849.00, 600, 130),
('Generative Apparel Design Lab', '2027-07-12', 20, 2, 749.00, 420, 105),
('AI & MLOps Summit 2027', '2027-02-19', 21, 2, 1699.00, 500, 50),
('Smart Textile ERP Expo', '2027-05-27', 22, 22, 349.00, 340, 0),
('Python & Data Hackathon', '2027-06-05', 23, 21, 649.00, 700, 160),
('RAG & Agents Workshop', '2027-08-14', 24, 21, 1249.00, 240, 30),
('Kubernetes Production Day', '2027-08-22', 21, 25, 449.00, 460, 140),
('Diamond Grading CV Summit', '2027-04-30', 21, 26, 1149.00, 400, 75),
('Time-Series Forecasting Con', '2027-09-07', 27, 21, 249.00, 550, 210),
('Full-Stack FastAPI Bootcamp', '2027-07-15', 28, 21, 549.00, 300, 65),
('FinTech Risk Modeling Forum', '2027-08-23', 29, 29, 699.00, 410, 115),
('Generative Apparel Design Lab', '2027-03-02', 30, 30, 1349.00, 480, 90),
('AI & MLOps Summit 2027', '2027-10-10', 31, 30, 499.00, 350, 25),
('Smart Textile ERP Expo', '2027-10-18', 32, 32, 999.00, 380, 100),
('Python & Data Hackathon', '2027-10-26', 33, 30, 799.00, 320, 55),
('RAG & Agents Workshop', '2027-11-04', 34, 1, 1449.00, 330, 15),
('Kubernetes Production Day', '2027-11-12', 35, 35, 299.00, 400, 175),
('Winter AI Meet', '2027-12-15', 1, 1, 499.00, 300, 250);

-- ============================================= ATTENDEES TABLE =====================================================
CREATE TABLE attendees (
    attendee_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(60) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone_number VARCHAR(30) NOT NULL
);

INSERT INTO attendees (name, email, phone_number) VALUES
(' Aarav Patel', 'aarav.patel@example.com', '+91-9909022201'),
(' Priya Shah', NULL, '+91-9909022202'),
('Rohan Desai  ', 'rohan.desai@example.com', '+91-9909022203'),
('Sneha Mehta  ', 'sneha.mehta@example.com', '+91-9909022204'),
('Karan Joshi', NULL, '+91-9909022205'),
(' Ananya Trivedi', 'ananya.trivedi@example.com', '+91-9909022206'),
(' Devansh Parekh', 'devansh.parekh@example.com', '+91-9909022207'),
('Pooja Bhatt', 'pooja.bhatt@example.com', '+91-9909022208'),
('Harshil Modi', NULL, '+91-9909022209'),
('Nidhi Chauhan', 'nidhi.chauhan@example.com', '+91-9909022210'),
(' Yash Solanki', 'yash.solanki@example.com', '+91-9909022211'),
('Kavita Rathod', 'kavita.rathod@example.com', '+91-9909022212'),
(' Siddharth Pandya', 'siddharth.pandya@example.com', '+91-9909022213'),
('Meera Nair', NULL, '+91-9909022214'),
('Vivek Gohil ', 'vivek.gohil@example.com', '+91-9909022215'),
('Riya Jadeja ', 'riya.jadeja@example.com', '+91-9909022216'),
('Pratik Amin', 'pratik.amin@example.com', '+91-9909022217'),
(' Shruti Vyas', 'shruti.vyas@example.com', '+91-9909022218'),
('Manan Thakkar', NULL, '+91-9909022219'),
('Dhwani Kapadia', 'dhwani.kapadia@example.com', '+91-9909022220'),
('Omkar Dalal', 'omkar.dalal@example.com', '+91-9909022221'),
('Tanvi Zaveri ', 'tanvi.zaveri@example.com', '+91-9909022222'),
('Jayesh Makwana ', 'jayesh.makwana@example.com', '+91-9909022223'),
('Ishita Dave ', NULL, '+91-9909022224'),
(' Parth Barot', 'parth.barot@example.com', '+91-9909022225'),
('Neha Sharma', 'neha.sharma@example.com', '+91-9909022226'),
('   Akshay Panchal', 'akshay.panchal@example.com', '+91-9909022227'),
('Khushi Rawal', 'khushi.rawal@example.com', '+91-9909022228'),
('Bhavesh Kothari', NULL, '+91-9909022229'),
('Payal Gajjar', 'payal.gajjar@example.com', '+91-9909022230'),
('Dhruv Soni', 'dhruv.soni@example.com', '+91-9909022231'),
('  Aditi Kulkarni', 'aditi.kulkarni@example.com', '+91-9909022232'),
('Chirag Parmar', 'chirag.parmar@example.com', '+91-9909022233'),
('Mansi Gandhi', NULL, '+91-9909022234'),
('Rajvi Choksi', 'rajvi.choksi@example.com', '+91-9909022235'),
('Hetal Vaghela', 'hetal.vaghela@example.com', '+91-9909022236');

-- ============================================= TICKETS TABLE =======================================================
CREATE TABLE tickets (
    ticket_id INT PRIMARY KEY AUTO_INCREMENT,
    event_id INT NOT NULL,
    attendee_id INT NOT NULL,
    booking_date DATE NOT NULL,
    status ENUM('BOOKED', 'CONFIRMED', 'CANCELLED', 'PENDING') NOT NULL,
    CONSTRAINT fk_tickets_event FOREIGN KEY (event_id) REFERENCES events(event_id),
    CONSTRAINT fk_tickets_attendee FOREIGN KEY (attendee_id) REFERENCES attendees(attendee_id),
    CONSTRAINT uq_tickets_event_attendee UNIQUE (event_id, attendee_id)
);

INSERT INTO tickets (event_id, attendee_id, booking_date, status) VALUES
(1, 1, '2026-09-01', 'CONFIRMED'),
(2, 2, '2026-09-02', 'CONFIRMED'),
(3, 3, '2026-10-03', 'CANCELLED'),
(4, 4, '2026-10-04', 'PENDING'),
(1, 5, '2026-10-05', 'CONFIRMED'),
(2, 6, '2026-10-06', 'CONFIRMED'),
(3, 7, '2026-10-07', 'PENDING'),
(1, 8, '2026-10-08', 'CONFIRMED'),
(9, 9, '2026-10-09', 'CANCELLED'),
(10, 10, '2026-10-10', 'CONFIRMED'),
(1, 11, '2026-11-11', 'CONFIRMED'),
(12, 12, '2026-11-12', 'PENDING'),
(12, 13, '2026-11-13', 'CONFIRMED'),
(14, 14, '2026-11-14', 'CONFIRMED'),
(12, 15, '2026-11-15', 'CANCELLED'),
(16, 16, '2026-11-16', 'CONFIRMED'),
(17, 17, '2026-11-17', 'PENDING'),
(12, 18, '2026-11-18', 'CONFIRMED'),
(12, 19, '2026-11-19', 'CONFIRMED'),
(20, 20, '2026-11-20', 'CANCELLED'),
(20, 21, '2026-11-21', 'CONFIRMED'),
(22, 22, '2026-11-22', 'PENDING'),
(21, 23, '2026-11-23', 'CONFIRMED'),
(21, 24, '2026-11-24', 'CONFIRMED'),
(22, 25, '2026-11-25', 'CANCELLED'),
(24, 26, '2026-11-26', 'CONFIRMED'),
(24, 27, '2026-11-27', 'PENDING'),
(28, 28, '2026-11-28', 'CONFIRMED'),
(21, 29, '2026-11-29', 'CONFIRMED'),
(31, 30, '2026-11-30', 'CANCELLED'),
(31, 31, '2026-12-01', 'CONFIRMED'),
(32, 32, '2026-12-02', 'PENDING'),
(31, 33, '2026-12-03', 'CONFIRMED'),
(32, 34, '2026-12-04', 'CONFIRMED'),
(31, 35, '2026-12-05', 'PENDING'),
(2, 1, '2026-12-10', 'CONFIRMED');

-- ============================================= PAYMENTS TABLE ======================================================
CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    ticket_id INT NOT NULL,
    amount_paid DECIMAL(10,2) NOT NULL,
    payment_status ENUM('PAID', 'PENDING', 'FAILED', 'REFUNDED') NOT NULL,
    payment_date DATE NOT NULL,
    CONSTRAINT fk_payments_ticket FOREIGN KEY (ticket_id) REFERENCES tickets(ticket_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO payments (ticket_id, amount_paid, payment_status, payment_date) VALUES
(1, 1499.00, 'PAID', '2026-11-01'),
(2, 799.00, 'PAID', '2026-11-02'),
(3, 299.00, 'REFUNDED', '2026-11-04'),
(4, 0.00, 'PENDING', '2026-11-04'),
(5, 1499.00, 'PAID', '2026-11-05'),
(6, 799.00, 'PAID', '2026-11-06'),
(7, 0.00, 'FAILED', '2026-11-07'),
(8, 1499.00, 'PAID', '2026-11-08'),
(9, 1299.00, 'REFUNDED', '2026-11-10'),
(10, 599.00, 'PAID', '2026-11-10'),
(11, 1499.00, 'PAID', '2026-11-11'),
(12, 0.00, 'FAILED', '2026-11-12'),
(13, 499.00, 'PAID', '2026-11-13'),
(14, 1099.00, 'PAID', '2026-11-14'),
(15, 499.00, 'REFUNDED', '2026-11-16'),
(16, 1399.00, 'PAID', '2026-11-16'),
(17, 0.00, 'PENDING', '2026-11-17'),
(18, 499.00, 'PAID', '2026-11-18'),
(19, 499.00, 'PAID', '2026-11-19'),
(20, 749.00, 'REFUNDED', '2026-11-21'),
(21, 749.00, 'PAID', '2026-11-21'),
(22, 0.00, 'FAILED', '2026-11-22'),
(23, 1699.00, 'PAID', '2026-11-23'),
(24, 1699.00, 'PAID', '2026-11-24'),
(25, 349.00, 'REFUNDED', '2026-11-26'),
(26, 1249.00, 'PAID', '2026-11-26'),
(27, 0.00, 'PENDING', '2026-11-27'),
(28, 549.00, 'PAID', '2026-11-28'),
(29, 1699.00, 'PAID', '2026-11-29'),
(30, 499.00, 'REFUNDED', '2026-12-01'),
(31, 499.00, 'PAID', '2026-12-01'),
(32, 0.00, 'PENDING', '2026-12-02'),
(33, 499.00, 'PAID', '2026-12-03'),
(34, 999.00, 'PAID', '2026-12-04'),
(35, 0.00, 'PENDING', '2026-12-05'),
(36, 799.00, 'PAID', '2026-12-10');

-- ============================================ QUERIES PERFORM FROM HERE ============================================

-- ----------------------------------------------- Question - 1 CRUD OPERATION ----------------------------------------
-- UPDATE QUERIES
UPDATE venues SET capacity = 1000 WHERE venue_id = 3;
UPDATE organizers SET phone_number = '+91-9662223210' WHERE organizer_id = 3;
UPDATE events SET total_seats = 1000, available_seats = 650 WHERE event_id = 3;
UPDATE attendees SET name = 'Aaravi Patel' WHERE attendee_id = 1;
UPDATE tickets SET status = 'CANCELLED' WHERE ticket_id = 1;
UPDATE payments SET payment_status = 'REFUNDED' WHERE payment_id = 1;

-- SEARCH QUERIES
SELECT venue_name, location FROM venues;
SELECT organizer_name, contact_email FROM organizers;
SELECT event_name, ticket_price FROM events;
SELECT name, phone_number FROM attendees;
SELECT attendee_id, status FROM tickets;

-- DELETE QUERIES (run only when wiping test rows; child tables must be deleted first)
-- DELETE FROM payments WHERE payment_id > 0;
-- DELETE FROM tickets WHERE ticket_id > 0;
-- DELETE FROM events WHERE event_id > 0;
-- DELETE FROM attendees WHERE attendee_id > 0;
-- DELETE FROM organizers WHERE organizer_id > 0;
-- DELETE FROM venues WHERE venue_id > 0;

-- ----------------------------------------------- Question - 2 SQL CLAUSES -------------------------------------------
-- A. Upcoming events in Surat
SELECT e.event_id, e.event_name, v.venue_name, v.location
FROM events e
INNER JOIN venues v ON e.venue_id = v.venue_id
WHERE e.event_date > CURDATE()
  AND v.location = 'Surat'
ORDER BY e.event_date ASC;

-- B. Top 5 highest estimated revenue-generating events
SELECT event_id, event_name,
    COALESCE(ticket_price * (total_seats - available_seats), 0.00) AS Estimated_Revenue
FROM events
ORDER BY Estimated_Revenue DESC, event_id ASC
LIMIT 5;

-- C. Attendees with tickets booked more than 7 days ago
SELECT a.attendee_id, a.name, a.phone_number, t.status, t.booking_date
FROM attendees a
INNER JOIN tickets t ON a.attendee_id = t.attendee_id
WHERE t.booking_date < DATE_SUB(CURDATE(), INTERVAL 7 DAY)
ORDER BY t.booking_date DESC;

-- ----------------------------------------------- Question - 3 SQL OPERATORS -----------------------------------------
-- A. December events with more than half of seats still available
SELECT event_id, event_name, ticket_price, available_seats, total_seats,
    MONTH(event_date) AS event_Month
FROM events
WHERE MONTH(event_date) = 12
  AND available_seats > total_seats / 2;

-- B. Attendees with an active booking OR a pending payment
SELECT DISTINCT a.attendee_id, a.name, a.email, a.phone_number,
    t.ticket_id, t.status AS ticket_status, p.payment_status
FROM attendees a
LEFT JOIN tickets t ON t.attendee_id = a.attendee_id
LEFT JOIN payments p ON p.ticket_id = t.ticket_id
WHERE t.status IN ('BOOKED', 'CONFIRMED')
   OR p.payment_status = 'PENDING'
ORDER BY a.attendee_id;

-- C. Events that are not fully booked
SELECT event_id, event_name, event_date, total_seats, available_seats
FROM events
WHERE NOT (available_seats = 0)
ORDER BY event_id;

-- ----------------------------------------------- Question - 4 ORDER/GROUP BY -----------------------------------------
-- A. Events ordered chronologically
SELECT * FROM events ORDER BY event_date ASC;

-- B. Attendee count per event (cancelled tickets not counted)
SELECT e.event_id, e.event_name, COUNT(t.attendee_id) AS attendee_count
FROM events e
LEFT JOIN tickets t
    ON e.event_id = t.event_id
   AND t.status <> 'CANCELLED'
GROUP BY e.event_id, e.event_name
ORDER BY e.event_id;

-- C. Total paid collection per event (NULL-safe with COALESCE)
SELECT e.event_id, e.event_name, e.event_date, e.organizer_id,
    COALESCE(SUM(CASE WHEN p.payment_status = 'PAID' THEN p.amount_paid ELSE 0 END), 0.00) AS Total_Collection
FROM events e
LEFT JOIN tickets t ON e.event_id = t.event_id
LEFT JOIN payments p ON t.ticket_id = p.ticket_id
GROUP BY e.event_id, e.event_name, e.event_date, e.organizer_id
ORDER BY e.event_id;

-- ----------------------------------------------- Question - 5 SUM, AVG, MIN, MAX, COUNT ------------------------------
-- A. Overall paid collection excluding cancelled tickets
SELECT
    COALESCE(SUM(CASE WHEN p.payment_status = 'PAID' THEN p.amount_paid ELSE 0 END), 0.00) AS Total_Collection
FROM events e
LEFT JOIN tickets t
    ON e.event_id = t.event_id
   AND t.status <> 'CANCELLED'
LEFT JOIN payments p ON t.ticket_id = p.ticket_id;

-- B. Top 3 events by non-cancelled distinct attendees
SELECT e.event_id, e.event_name, e.event_date,
    COUNT(DISTINCT t.attendee_id) AS Total_Attendees
FROM events e
INNER JOIN tickets t ON e.event_id = t.event_id
WHERE t.status <> 'CANCELLED'
GROUP BY e.event_id, e.event_name, e.event_date
ORDER BY Total_Attendees DESC, e.event_id ASC
LIMIT 3;

-- C. Average ticket price across repeated event names
SELECT event_name, COUNT(*) AS event_occurrences,
    ROUND(COALESCE(AVG(ticket_price), 0.00), 2) AS Average_Ticket_Price
FROM events
GROUP BY event_name
ORDER BY Average_Ticket_Price DESC;

-- ----------------------------------------------- Question - 6 KEYS & CONSTRAINTS ------------------------------------
-- Enforced on schema:
--   1. UNIQUE (event_id, attendee_id) on tickets prevents duplicate bookings for the same event.
--   2. FOREIGN KEY (ticket_id) REFERENCES tickets(ticket_id) on payments links payments to tickets.
SHOW CREATE TABLE tickets;
SHOW CREATE TABLE payments;

-- ----------------------------------------------- Question - 7 JOINS & REPORTING -------------------------------------
-- A. Events joined with venues (INNER JOIN)
SELECT e.event_id, e.event_name, e.event_date, e.ticket_price, e.total_seats, e.available_seats,
    v.venue_id, v.venue_name, v.location, v.capacity
FROM events e
INNER JOIN venues v ON e.venue_id = v.venue_id
ORDER BY e.event_id;

-- B. Attendees who booked a ticket but did not complete payment (LEFT JOIN)
SELECT a.attendee_id, a.name, a.email, a.phone_number,
    t.ticket_id, t.status AS ticket_status,
    p.payment_id, p.amount_paid, p.payment_status
FROM attendees a
LEFT JOIN tickets t ON a.attendee_id = t.attendee_id
LEFT JOIN payments p ON t.ticket_id = p.ticket_id
WHERE t.ticket_id IS NOT NULL
  AND t.status <> 'CANCELLED'
  AND (p.payment_id IS NULL OR p.payment_status <> 'PAID')
ORDER BY a.attendee_id;

-- C. Events without any attendees (LEFT JOIN)
SELECT e.event_id, e.event_name, e.event_date,
    COUNT(DISTINCT t.attendee_id) AS Checking_attendee_Zero
FROM events e
LEFT JOIN tickets t ON e.event_id = t.event_id
GROUP BY e.event_id, e.event_name, e.event_date
HAVING COUNT(DISTINCT t.attendee_id) = 0
ORDER BY e.event_id;

-- D. Attendees who have not booked any ticket (LEFT JOIN anti-join)
SELECT a.attendee_id, a.name, a.email, a.phone_number
FROM attendees a
LEFT JOIN tickets t ON a.attendee_id = t.attendee_id
WHERE t.ticket_id IS NULL
ORDER BY a.attendee_id;

-- ----------------------------------------------- Question - 8 SUBQUERY -------------------------------------
-- A. Events with revenue above the average
SELECT event_id, event_name,
    ticket_price * (total_seats - available_seats) AS Revenue
FROM events
WHERE ticket_price * (total_seats - available_seats) >
    (SELECT AVG(ticket_price * (total_seats - available_seats)) FROM events);

-- B. Attendees who booked tickets for multiple events
SELECT attendee_id, name
FROM attendees
WHERE attendee_id IN (
    SELECT attendee_id
    FROM tickets
    GROUP BY attendee_id
    HAVING COUNT(DISTINCT event_id) > 1
)
ORDER BY attendee_id;

-- C. Organizers who managed more than 3 events using correlated + IN subqueries
SELECT o.organizer_id, o.organizer_name, o.contact_email,
    (SELECT COUNT(*) FROM events e WHERE e.organizer_id = o.organizer_id) AS Count_Organized_Events
FROM organizers o
WHERE o.organizer_id IN (
    SELECT organizer_id
    FROM events
    GROUP BY organizer_id
    HAVING COUNT(event_id) > 3
)
ORDER BY o.organizer_id ASC;

-- ----------------------------------------------- Question - 9 DATE & TIME FUNCTIONS -------------------------------------
-- A.
SELECT event_id, event_name, MONTH(event_date) AS Event_Month
FROM events
ORDER BY event_id;

-- B.
SELECT event_id, event_name,
    DATEDIFF(event_date, CURDATE()) AS Days_For_Upcoming_Events
FROM events
WHERE DATEDIFF(event_date, CURDATE()) > 0
ORDER BY event_date ASC;

-- C.
SELECT payment_id, payment_status, payment_date,
    DATE_FORMAT(payment_date, '%Y-%m-%d %H:%i:%s') AS Formated_Date
FROM payments
ORDER BY payment_id;

-- ----------------------------------------------- Question - 10 STRING MANIPULATION -------------------------------------
-- A.
SELECT organizer_id, organizer_name, UPPER(organizer_name) AS Capitalize_Name
FROM organizers
ORDER BY organizer_id;

-- B.
SELECT attendee_id, name, TRIM(name) AS Trimmed_Name
FROM attendees
ORDER BY attendee_id;

-- C.
SELECT attendee_id, TRIM(name) AS clean_name,
    COALESCE(email, 'Not Provided') AS email_display
FROM attendees
ORDER BY attendee_id;

-- ----------------------------------------------- Question - 11 WINDOW FUNCTIONS -------------------------------------
-- A.
SELECT event_id, event_name,
    (total_seats - available_seats) AS Seat_booked,
    ((total_seats - available_seats) * COALESCE(ticket_price, 0.00)) AS Total_Revenue,
    DENSE_RANK() OVER (
        ORDER BY ((total_seats - available_seats) * COALESCE(ticket_price, 0.00)) DESC
    ) AS revenue_rank
FROM events
ORDER BY event_id;

-- B.
SELECT e.event_id, e.event_name, t.ticket_id, p.payment_status,
    SUM(CASE WHEN p.payment_status = 'PAID' THEN p.amount_paid ELSE 0 END)
        OVER (ORDER BY e.event_id, t.ticket_id) AS cumulative_ticket_sales
FROM events e
INNER JOIN tickets t ON e.event_id = t.event_id
INNER JOIN payments p ON t.ticket_id = p.ticket_id
ORDER BY e.event_id, t.ticket_id;

-- C.
SELECT e.event_id, e.event_name, e.event_date, t.status,
    SUM(CASE WHEN t.status = 'CONFIRMED' THEN 1 ELSE 0 END)
        OVER (ORDER BY e.event_id, e.event_name, t.ticket_id) AS Running_Total_Attendees
FROM events e
INNER JOIN tickets t ON e.event_id = t.event_id
ORDER BY e.event_id, e.event_name, t.ticket_id;

-- ----------------------------------------------- Question - 12 CASE EXPRESSION -------------------------------------
-- A. Event demand categorization
SELECT event_id, event_name, total_seats, available_seats,
    ROUND((available_seats / NULLIF(total_seats, 0)) * 100, 2) AS available_pct,
    CASE
        WHEN total_seats = 0 THEN 'Low Demand'
        WHEN available_seats < (total_seats * 0.20) THEN 'High Demand'
        WHEN available_seats <= (total_seats * 0.50) THEN 'Moderate Demand'
        ELSE 'Low Demand'
    END AS demand_category
FROM events
ORDER BY event_id ASC;

-- B. Payment status normalization
SELECT payment_id, ticket_id, amount_paid,
    payment_status AS raw_payment_status,
    CASE
        WHEN payment_status = 'PAID' THEN 'Successful'
        WHEN payment_status = 'FAILED' THEN 'Failed'
        WHEN payment_status = 'REFUNDED' THEN 'Refunded'
        ELSE 'Pending'
    END AS status_label
FROM payments
ORDER BY payment_id ASC;
