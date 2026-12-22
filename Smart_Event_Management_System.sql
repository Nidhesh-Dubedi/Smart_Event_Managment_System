-- WARNING: the next line deletes any old copy of this database so the script can be re-run.
DROP DATABASE IF EXISTS smartEventSystemDB;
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
('AI & MLOps Summit 2027', '2027-01-18', 1, 1, 1499.00, 15, 0),
('Smart Textile ERP Expo', '2027-02-05', 2, 2, 799.00, 25, 7),
('Python & Data Hackathon', '2027-02-20', 3, 1, 299.00, 12, 0),
('RAG & Agents Workshop', '2027-03-04', 4, 4, 1199.00, 15, 6),
('Kubernetes Production Day', '2027-03-14', 5, 1, 1899.00, 16, 2),
('Diamond Grading CV Summit', '2027-03-22', 6, 6, 999.00, 12, 5),
('Time-Series Forecasting Con', '2027-04-02', 7, 7, 899.00, 10, 2),
('Full-Stack FastAPI Bootcamp', '2027-04-10', 8, 2, 699.00, 20, 15),
('FinTech Risk Modeling Forum', '2027-04-18', 9, 2, 1299.00, 14, 3),
('Generative Apparel Design Lab', '2027-04-25', 10, 10, 599.00, 20, 14),
('AI & MLOps Summit 2027', '2027-05-03', 11, 1, 199.00, 15, 2),
('Smart Textile ERP Expo', '2027-05-09', 12, 12, 499.00, 10, 0),
('Python & Data Hackathon', '2027-05-16', 13, 13, 0.00, 20, 11),
('RAG & Agents Workshop', '2027-05-23', 14, 13, 1099.00, 10, 3),
('Kubernetes Production Day', '2027-06-01', 15, 13, 949.00, 12, 7),
('Diamond Grading CV Summit', '2027-06-10', 16, 16, 1399.00, 18, 2),
('Time-Series Forecasting Con', '2027-01-18', 17, 11, 1599.00, 10, 2),
('Full-Stack FastAPI Bootcamp', '2027-03-26', 18, 1, 399.00, 15, 11),
('FinTech Risk Modeling Forum', '2027-02-04', 19, 19, 849.00, 12, 3),
('Generative Apparel Design Lab', '2027-07-12', 20, 2, 749.00, 15, 9),
('AI & MLOps Summit 2027', '2027-02-19', 21, 2, 1699.00, 15, 1),
('Smart Textile ERP Expo', '2027-05-27', 22, 22, 349.00, 11, 0),
('Python & Data Hackathon', '2027-06-05', 23, 21, 649.00, 15, 8),
('RAG & Agents Workshop', '2027-08-14', 24, 21, 1249.00, 12, 2),
('Kubernetes Production Day', '2027-08-22', 21, 25, 449.00, 14, 9),
('Diamond Grading CV Summit', '2027-04-30', 21, 26, 1149.00, 10, 2),
('Time-Series Forecasting Con', '2027-09-07', 27, 21, 249.00, 20, 20),
('Full-Stack FastAPI Bootcamp', '2027-07-15', 28, 21, 549.00, 12, 6),
('FinTech Risk Modeling Forum', '2027-08-23', 29, 29, 699.00, 10, 3),
('Generative Apparel Design Lab', '2027-03-02', 30, 30, 1349.00, 14, 5),
('AI & MLOps Summit 2027', '2027-10-10', 31, 30, 499.00, 12, 2),
('Smart Textile ERP Expo', '2027-10-18', 32, 32, 999.00, 10, 4),
('Python & Data Hackathon', '2027-10-26', 33, 30, 799.00, 15, 15),
('RAG & Agents Workshop', '2027-11-04', 34, 1, 1449.00, 14, 2),
('Kubernetes Production Day', '2027-11-12', 35, 35, 299.00, 18, 13),
('Winter AI Meet', '2027-12-15', 1, 1, 499.00, 25, 21);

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
('Hetal Vaghela', 'hetal.vaghela@example.com', '+91-9909022236'),
('Jay Patel', 'jay.patel@example.com', '+91-9909022237'),
('Krisha Shah', 'krisha.shah@example.com', '+91-9909022238'),
('Meet Desai', 'meet.desai@example.com', '+91-9909022239'),
('Hetvi Mehta', 'hetvi.mehta@example.com', '+91-9909022240'),
('Raj Joshi', 'raj.joshi@example.com', '+91-9909022241'),
('Diya Trivedi', 'diya.trivedi@example.com', '+91-9909022242'),
('Om Parikh', 'om.parikh@example.com', '+91-9909022243'),
('Janvi Bhatt', NULL, '+91-9909022244'),
('Kunal Modi', 'kunal.modi@example.com', '+91-9909022245'),
('Vidhi Chauhan', 'vidhi.chauhan@example.com', '+91-9909022246'),
('Smit Solanki', 'smit.solanki@example.com', '+91-9909022247'),
('Bansi Rathod', 'bansi.rathod@example.com', '+91-9909022248'),
('Tirth Pandya', 'tirth.pandya@example.com', '+91-9909022249'),
('Anjali Iyer', 'anjali.iyer@example.com', '+91-9909022250'),
('Nirav Gohil', 'nirav.gohil@example.com', '+91-9909022251'),
('Palak Jadeja', 'palak.jadeja@example.com', '+91-9909022252'),
('Hiren Amin', 'hiren.amin@example.com', '+91-9909022253'),
('Foram Vyas', 'foram.vyas@example.com', '+91-9909022254'),
('Deep Thakkar', NULL, '+91-9909022255'),
('Riddhi Kapadia', 'riddhi.kapadia@example.com', '+91-9909022256'),
('Urvish Dalal', 'urvish.dalal@example.com', '+91-9909022257'),
('Mahek Zaveri', 'mahek.zaveri@example.com', '+91-9909022258'),
('Sagar Makwana', 'sagar.makwana@example.com', '+91-9909022259'),
('Kinjal Dave', 'kinjal.dave@example.com', '+91-9909022260');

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
(5, 38, '2026-09-01', 'CONFIRMED'),
(2, 20, '2026-09-02', 'CONFIRMED'),
(2, 11, '2026-09-02', 'CONFIRMED'),
(3, 5, '2026-09-02', 'CONFIRMED'),
(32, 12, '2026-09-02', 'CONFIRMED'),
(32, 44, '2026-09-03', 'PENDING'),
(16, 31, '2026-09-04', 'CONFIRMED'),
(22, 31, '2026-09-04', 'CONFIRMED'),
(25, 37, '2026-09-04', 'CONFIRMED'),
(34, 23, '2026-09-04', 'CANCELLED'),
(4, 16, '2026-09-05', 'BOOKED'),
(6, 14, '2026-09-05', 'CONFIRMED'),
(13, 37, '2026-09-05', 'CONFIRMED'),
(21, 54, '2026-09-05', 'CONFIRMED'),
(24, 23, '2026-09-05', 'CONFIRMED'),
(34, 19, '2026-09-05', 'CONFIRMED'),
(1, 47, '2026-09-06', 'CONFIRMED'),
(4, 40, '2026-09-06', 'CONFIRMED'),
(15, 42, '2026-09-06', 'CONFIRMED'),
(21, 26, '2026-09-06', 'CONFIRMED'),
(28, 57, '2026-09-06', 'PENDING'),
(5, 18, '2026-09-07', 'CONFIRMED'),
(7, 11, '2026-09-07', 'CONFIRMED'),
(9, 47, '2026-09-07', 'PENDING'),
(14, 4, '2026-09-07', 'CONFIRMED'),
(24, 56, '2026-09-07', 'CONFIRMED'),
(32, 17, '2026-09-07', 'CONFIRMED'),
(36, 36, '2026-09-07', 'CONFIRMED'),
(6, 38, '2026-09-08', 'PENDING'),
(9, 33, '2026-09-08', 'CONFIRMED'),
(12, 33, '2026-09-08', 'CONFIRMED'),
(29, 8, '2026-09-08', 'CONFIRMED'),
(2, 37, '2026-09-09', 'CONFIRMED'),
(13, 8, '2026-09-09', 'PENDING'),
(23, 17, '2026-09-09', 'CONFIRMED'),
(4, 55, '2026-09-11', 'CONFIRMED'),
(4, 8, '2026-09-11', 'CONFIRMED'),
(9, 13, '2026-09-11', 'CONFIRMED'),
(21, 7, '2026-09-11', 'CONFIRMED'),
(10, 28, '2026-09-12', 'CONFIRMED'),
(17, 53, '2026-09-12', 'CONFIRMED'),
(31, 22, '2026-09-12', 'CONFIRMED'),
(1, 51, '2026-09-14', 'PENDING'),
(16, 3, '2026-09-15', 'CONFIRMED'),
(26, 31, '2026-09-15', 'CONFIRMED'),
(11, 41, '2026-09-16', 'CONFIRMED'),
(21, 29, '2026-09-16', 'CONFIRMED'),
(35, 9, '2026-09-18', 'CONFIRMED'),
(14, 36, '2026-09-19', 'CONFIRMED'),
(3, 43, '2026-09-20', 'CONFIRMED'),
(16, 7, '2026-09-20', 'CONFIRMED'),
(22, 1, '2026-09-20', 'CANCELLED'),
(30, 47, '2026-09-20', 'BOOKED'),
(31, 14, '2026-09-20', 'BOOKED'),
(2, 2, '2026-09-21', 'CONFIRMED'),
(15, 48, '2026-09-21', 'CONFIRMED'),
(35, 25, '2026-09-21', 'CONFIRMED'),
(13, 51, '2026-09-22', 'CONFIRMED'),
(18, 22, '2026-09-22', 'CONFIRMED'),
(21, 55, '2026-09-22', 'PENDING'),
(22, 39, '2026-09-22', 'CONFIRMED'),
(31, 53, '2026-09-22', 'CONFIRMED'),
(34, 42, '2026-09-22', 'CONFIRMED'),
(3, 52, '2026-09-23', 'CONFIRMED'),
(10, 20, '2026-09-23', 'PENDING'),
(36, 21, '2026-09-23', 'CONFIRMED'),
(3, 23, '2026-09-24', 'CONFIRMED'),
(21, 50, '2026-09-25', 'CONFIRMED'),
(28, 5, '2026-09-25', 'CONFIRMED'),
(7, 54, '2026-09-26', 'PENDING'),
(15, 57, '2026-09-26', 'CONFIRMED'),
(10, 29, '2026-09-27', 'CONFIRMED'),
(11, 34, '2026-09-27', 'CONFIRMED'),
(11, 2, '2026-09-27', 'BOOKED'),
(13, 27, '2026-09-27', 'CONFIRMED'),
(5, 50, '2026-09-28', 'CONFIRMED'),
(11, 54, '2026-09-28', 'CONFIRMED'),
(30, 15, '2026-09-28', 'PENDING'),
(1, 19, '2026-09-29', 'CONFIRMED'),
(7, 32, '2026-09-29', 'CONFIRMED'),
(9, 3, '2026-09-29', 'CONFIRMED'),
(11, 15, '2026-09-29', 'CONFIRMED'),
(16, 28, '2026-09-29', 'CONFIRMED'),
(29, 50, '2026-09-29', 'PENDING'),
(16, 6, '2026-09-30', 'PENDING'),
(21, 12, '2026-09-30', 'BOOKED'),
(30, 3, '2026-09-30', 'CONFIRMED'),
(11, 12, '2026-10-01', 'CONFIRMED'),
(12, 52, '2026-10-01', 'CONFIRMED'),
(1, 32, '2026-10-02', 'CONFIRMED'),
(2, 3, '2026-10-03', 'BOOKED'),
(13, 17, '2026-10-03', 'BOOKED'),
(14, 22, '2026-10-03', 'CONFIRMED'),
(26, 28, '2026-10-03', 'CONFIRMED'),
(19, 40, '2026-10-04', 'CANCELLED'),
(9, 48, '2026-10-05', 'CONFIRMED'),
(19, 11, '2026-10-05', 'CONFIRMED'),
(23, 44, '2026-10-05', 'CONFIRMED'),
(24, 11, '2026-10-05', 'CONFIRMED'),
(28, 29, '2026-10-05', 'CANCELLED'),
(1, 12, '2026-10-06', 'CONFIRMED'),
(20, 18, '2026-10-06', 'CONFIRMED'),
(26, 58, '2026-10-06', 'PENDING'),
(9, 24, '2026-10-07', 'CONFIRMED'),
(35, 15, '2026-10-07', 'CONFIRMED'),
(7, 25, '2026-10-08', 'CONFIRMED'),
(7, 23, '2026-10-08', 'CONFIRMED'),
(8, 43, '2026-10-08', 'CONFIRMED'),
(24, 6, '2026-10-08', 'CONFIRMED'),
(2, 54, '2026-10-09', 'CONFIRMED'),
(17, 20, '2026-10-09', 'CONFIRMED'),
(17, 13, '2026-10-09', 'CONFIRMED'),
(24, 41, '2026-10-09', 'CONFIRMED'),
(30, 9, '2026-10-09', 'CONFIRMED'),
(3, 17, '2026-10-10', 'CONFIRMED'),
(16, 9, '2026-10-10', 'BOOKED'),
(29, 46, '2026-10-11', 'CONFIRMED'),
(16, 23, '2026-10-12', 'CONFIRMED'),
(22, 16, '2026-10-12', 'CONFIRMED'),
(2, 30, '2026-10-13', 'PENDING'),
(20, 5, '2026-10-13', 'CONFIRMED'),
(12, 15, '2026-10-14', 'CONFIRMED'),
(34, 5, '2026-10-14', 'CONFIRMED'),
(1, 31, '2026-10-15', 'CONFIRMED'),
(18, 32, '2026-10-15', 'CONFIRMED'),
(19, 10, '2026-10-15', 'CONFIRMED'),
(34, 11, '2026-10-15', 'CONFIRMED'),
(5, 30, '2026-10-16', 'CONFIRMED'),
(21, 58, '2026-10-16', 'CONFIRMED'),
(26, 2, '2026-10-16', 'CONFIRMED'),
(31, 39, '2026-10-16', 'CONFIRMED'),
(1, 26, '2026-10-17', 'CONFIRMED'),
(7, 56, '2026-10-17', 'CONFIRMED'),
(11, 38, '2026-10-17', 'PENDING'),
(17, 14, '2026-10-17', 'CONFIRMED'),
(21, 25, '2026-10-17', 'CONFIRMED'),
(30, 40, '2026-10-17', 'CONFIRMED'),
(36, 29, '2026-10-17', 'CONFIRMED'),
(17, 23, '2026-10-18', 'CONFIRMED'),
(25, 48, '2026-10-18', 'CANCELLED'),
(23, 41, '2026-10-19', 'PENDING'),
(19, 19, '2026-10-20', 'CONFIRMED'),
(21, 8, '2026-10-21', 'CONFIRMED'),
(3, 58, '2026-10-22', 'CONFIRMED'),
(5, 5, '2026-10-22', 'CONFIRMED'),
(9, 46, '2026-10-22', 'CONFIRMED'),
(19, 47, '2026-10-22', 'CONFIRMED'),
(21, 4, '2026-10-22', 'PENDING'),
(25, 24, '2026-10-22', 'CONFIRMED'),
(34, 57, '2026-10-22', 'CONFIRMED'),
(5, 21, '2026-10-23', 'CONFIRMED'),
(12, 50, '2026-10-23', 'CONFIRMED'),
(30, 7, '2026-10-24', 'CONFIRMED'),
(36, 18, '2026-10-24', 'CONFIRMED'),
(24, 51, '2026-10-25', 'CONFIRMED'),
(24, 27, '2026-10-25', 'PENDING'),
(1, 50, '2026-10-26', 'PENDING'),
(16, 16, '2026-10-26', 'CONFIRMED'),
(21, 36, '2026-10-26', 'CONFIRMED'),
(3, 6, '2026-10-27', 'CONFIRMED'),
(4, 14, '2026-10-27', 'CONFIRMED'),
(1, 41, '2026-10-28', 'CONFIRMED'),
(31, 30, '2026-10-28', 'CONFIRMED'),
(12, 29, '2026-10-29', 'PENDING'),
(24, 21, '2026-10-29', 'CONFIRMED'),
(13, 53, '2026-10-30', 'CONFIRMED'),
(20, 37, '2026-10-30', 'PENDING'),
(6, 37, '2026-10-31', 'CONFIRMED'),
(7, 58, '2026-11-01', 'CONFIRMED'),
(7, 22, '2026-11-02', 'CANCELLED'),
(10, 52, '2026-11-02', 'CONFIRMED'),
(17, 9, '2026-11-02', 'CONFIRMED'),
(26, 12, '2026-11-02', 'CONFIRMED'),
(31, 10, '2026-11-02', 'CONFIRMED'),
(11, 27, '2026-11-03', 'CONFIRMED'),
(12, 10, '2026-11-03', 'CONFIRMED'),
(2, 36, '2026-11-04', 'CONFIRMED'),
(2, 24, '2026-11-04', 'CONFIRMED'),
(13, 11, '2026-11-04', 'CONFIRMED'),
(19, 49, '2026-11-04', 'BOOKED'),
(22, 14, '2026-11-04', 'CONFIRMED'),
(26, 34, '2026-11-04', 'CONFIRMED'),
(3, 44, '2026-11-05', 'BOOKED'),
(5, 42, '2026-11-05', 'CONFIRMED'),
(12, 25, '2026-11-05', 'CONFIRMED'),
(14, 5, '2026-11-05', 'CONFIRMED'),
(21, 20, '2026-11-05', 'CONFIRMED'),
(34, 49, '2026-11-05', 'PENDING'),
(19, 2, '2026-11-06', 'CONFIRMED'),
(28, 35, '2026-11-06', 'CONFIRMED'),
(20, 15, '2026-11-08', 'CONFIRMED'),
(1, 22, '2026-11-10', 'CONFIRMED'),
(2, 21, '2026-11-11', 'PENDING'),
(22, 56, '2026-11-11', 'PENDING'),
(4, 25, '2026-11-12', 'CANCELLED'),
(21, 57, '2026-11-12', 'CONFIRMED'),
(11, 46, '2026-11-13', 'CONFIRMED'),
(5, 1, '2026-11-14', 'CONFIRMED'),
(6, 26, '2026-11-15', 'CONFIRMED'),
(22, 13, '2026-11-15', 'BOOKED'),
(29, 13, '2026-11-15', 'CONFIRMED'),
(6, 53, '2026-11-16', 'CONFIRMED'),
(9, 49, '2026-11-16', 'CONFIRMED'),
(24, 16, '2026-11-16', 'BOOKED'),
(1, 4, '2026-11-17', 'CONFIRMED'),
(1, 34, '2026-11-17', 'CANCELLED'),
(5, 35, '2026-11-17', 'CONFIRMED'),
(22, 52, '2026-11-17', 'CONFIRMED'),
(28, 4, '2026-11-17', 'CONFIRMED'),
(3, 7, '2026-11-18', 'PENDING'),
(4, 46, '2026-11-18', 'PENDING'),
(11, 4, '2026-11-18', 'CONFIRMED'),
(12, 30, '2026-11-18', 'CONFIRMED'),
(1, 13, '2026-11-19', 'CONFIRMED'),
(34, 54, '2026-11-19', 'CONFIRMED'),
(8, 9, '2026-11-20', 'CONFIRMED'),
(31, 45, '2026-11-21', 'CONFIRMED'),
(34, 38, '2026-11-21', 'CONFIRMED'),
(11, 43, '2026-11-22', 'CONFIRMED'),
(31, 25, '2026-11-22', 'CONFIRMED'),
(1, 48, '2026-11-23', 'CONFIRMED'),
(15, 21, '2026-11-23', 'CONFIRMED'),
(9, 39, '2026-11-24', 'CONFIRMED'),
(14, 18, '2026-11-24', 'CONFIRMED'),
(1, 10, '2026-11-25', 'CONFIRMED'),
(4, 18, '2026-11-25', 'CONFIRMED'),
(31, 20, '2026-11-25', 'CANCELLED'),
(16, 32, '2026-11-26', 'PENDING'),
(34, 24, '2026-11-26', 'CONFIRMED'),
(16, 24, '2026-11-27', 'CONFIRMED'),
(22, 6, '2026-11-27', 'CONFIRMED'),
(32, 28, '2026-11-27', 'CONFIRMED'),
(5, 31, '2026-11-28', 'PENDING'),
(13, 39, '2026-11-28', 'CONFIRMED'),
(16, 19, '2026-11-28', 'CANCELLED'),
(17, 21, '2026-11-28', 'CONFIRMED'),
(22, 35, '2026-11-28', 'CONFIRMED'),
(22, 51, '2026-11-28', 'CONFIRMED'),
(12, 47, '2026-11-29', 'CONFIRMED'),
(17, 42, '2026-11-29', 'PENDING'),
(25, 32, '2026-11-29', 'CONFIRMED'),
(2, 53, '2026-11-30', 'CONFIRMED'),
(3, 29, '2026-11-30', 'CONFIRMED'),
(5, 51, '2026-12-01', 'CONFIRMED'),
(6, 57, '2026-12-01', 'CONFIRMED'),
(18, 28, '2026-12-01', 'CONFIRMED'),
(32, 46, '2026-12-01', 'CONFIRMED'),
(2, 39, '2026-12-02', 'CONFIRMED'),
(19, 45, '2026-12-02', 'CONFIRMED'),
(2, 28, '2026-12-03', 'CONFIRMED'),
(2, 35, '2026-12-03', 'CONFIRMED'),
(9, 1, '2026-12-03', 'BOOKED'),
(16, 56, '2026-12-03', 'CONFIRMED'),
(23, 27, '2026-12-03', 'CONFIRMED'),
(26, 1, '2026-12-04', 'CONFIRMED'),
(1, 33, '2026-12-05', 'BOOKED'),
(4, 9, '2026-12-05', 'CONFIRMED'),
(8, 19, '2026-12-05', 'CONFIRMED'),
(8, 36, '2026-12-05', 'CONFIRMED'),
(2, 57, '2026-12-07', 'CONFIRMED'),
(11, 45, '2026-12-07', 'CONFIRMED'),
(31, 17, '2026-12-07', 'PENDING'),
(26, 33, '2026-12-08', 'CONFIRMED'),
(4, 56, '2026-12-09', 'CONFIRMED'),
(14, 41, '2026-12-09', 'PENDING'),
(15, 49, '2026-12-10', 'CONFIRMED'),
(32, 33, '2026-12-10', 'CONFIRMED'),
(2, 15, '2026-12-11', 'BOOKED'),
(10, 17, '2026-12-11', 'CONFIRMED'),
(14, 40, '2026-12-11', 'CONFIRMED'),
(16, 44, '2026-12-11', 'CONFIRMED'),
(19, 3, '2026-12-11', 'CONFIRMED'),
(23, 24, '2026-12-11', 'CONFIRMED'),
(23, 43, '2026-12-11', 'CONFIRMED'),
(34, 32, '2026-12-11', 'CONFIRMED'),
(13, 55, '2026-12-12', 'CANCELLED'),
(16, 58, '2026-12-12', 'CONFIRMED'),
(25, 43, '2026-12-12', 'CONFIRMED'),
(10, 2, '2026-12-13', 'CONFIRMED'),
(13, 1, '2026-12-13', 'CONFIRMED'),
(16, 45, '2026-12-13', 'CONFIRMED'),
(34, 3, '2026-12-13', 'CONFIRMED'),
(5, 10, '2026-12-14', 'BOOKED'),
(10, 55, '2026-12-14', 'CANCELLED'),
(31, 36, '2026-12-14', 'CONFIRMED'),
(2, 49, '2026-12-15', 'CONFIRMED'),
(3, 42, '2026-12-15', 'CONFIRMED'),
(5, 12, '2026-12-15', 'CONFIRMED'),
(11, 16, '2026-12-16', 'PENDING'),
(16, 26, '2026-12-16', 'CONFIRMED'),
(20, 46, '2026-12-16', 'CONFIRMED'),
(22, 33, '2026-12-16', 'CONFIRMED'),
(28, 54, '2026-12-16', 'CONFIRMED'),
(30, 49, '2026-12-16', 'CONFIRMED'),
(16, 34, '2026-12-17', 'CONFIRMED'),
(28, 55, '2026-12-17', 'CONFIRMED'),
(29, 26, '2026-12-17', 'CONFIRMED'),
(3, 27, '2026-12-18', 'CONFIRMED'),
(9, 6, '2026-12-18', 'CONFIRMED'),
(24, 44, '2026-12-18', 'CONFIRMED'),
(35, 10, '2026-12-18', 'CONFIRMED'),
(7, 8, '2026-12-19', 'CONFIRMED'),
(12, 35, '2026-12-19', 'BOOKED'),
(20, 38, '2026-12-19', 'CONFIRMED'),
(23, 30, '2026-12-19', 'CONFIRMED'),
(29, 18, '2026-12-19', 'CONFIRMED'),
(29, 38, '2026-12-19', 'CONFIRMED'),
(30, 19, '2026-12-19', 'CONFIRMED'),
(30, 52, '2026-12-19', 'CONFIRMED'),
(2, 45, '2026-12-20', 'CONFIRMED'),
(5, 7, '2026-12-20', 'PENDING'),
(6, 44, '2026-12-20', 'CONFIRMED'),
(8, 40, '2026-12-20', 'CONFIRMED'),
(25, 42, '2026-12-20', 'CONFIRMED'),
(35, 55, '2026-12-20', 'CONFIRMED'),
(18, 34, '2026-12-21', 'CONFIRMED'),
(19, 48, '2026-12-21', 'PENDING'),
(34, 51, '2026-12-21', 'BOOKED');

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
(1, 1499.00, 'PAID', '2026-09-01'),
(2, 1899.00, 'PAID', '2026-09-01'),
(3, 799.00, 'PAID', '2026-09-02'),
(4, 799.00, 'PAID', '2026-09-02'),
(5, 299.00, 'PAID', '2026-09-02'),
(6, 999.00, 'PAID', '2026-09-02'),
(7, 0.00, 'PENDING', '2026-09-03'),
(8, 1399.00, 'PAID', '2026-09-04'),
(9, 349.00, 'PAID', '2026-09-04'),
(10, 449.00, 'PAID', '2026-09-04'),
(11, 1449.00, 'REFUNDED', '2026-09-04'),
(12, 0.00, 'PENDING', '2026-09-05'),
(13, 999.00, 'PAID', '2026-09-05'),
(14, 0.00, 'PAID', '2026-09-05'),
(15, 1699.00, 'PAID', '2026-09-05'),
(16, 1249.00, 'PAID', '2026-09-05'),
(17, 1449.00, 'PAID', '2026-09-05'),
(18, 1499.00, 'PAID', '2026-09-06'),
(19, 1199.00, 'PAID', '2026-09-06'),
(20, 949.00, 'PAID', '2026-09-06'),
(21, 1699.00, 'PAID', '2026-09-06'),
(22, 0.00, 'PENDING', '2026-09-06'),
(23, 1899.00, 'PAID', '2026-09-07'),
(24, 899.00, 'PAID', '2026-09-07'),
(25, 0.00, 'FAILED', '2026-09-07'),
(26, 1099.00, 'PAID', '2026-09-07'),
(27, 1249.00, 'PAID', '2026-09-07'),
(28, 999.00, 'PAID', '2026-09-07'),
(29, 499.00, 'PAID', '2026-09-07'),
(30, 0.00, 'PENDING', '2026-09-08'),
(31, 1299.00, 'PAID', '2026-09-08'),
(32, 499.00, 'PAID', '2026-09-08'),
(33, 699.00, 'PAID', '2026-09-08'),
(34, 799.00, 'PAID', '2026-09-09'),
(35, 0.00, 'PENDING', '2026-09-09'),
(36, 649.00, 'PAID', '2026-09-09'),
(37, 1199.00, 'PAID', '2026-09-11'),
(38, 1199.00, 'PAID', '2026-09-11'),
(39, 1299.00, 'PAID', '2026-09-11'),
(40, 1699.00, 'PAID', '2026-09-11'),
(41, 599.00, 'PAID', '2026-09-12'),
(42, 1599.00, 'PAID', '2026-09-12'),
(43, 499.00, 'PAID', '2026-09-12'),
(44, 0.00, 'PENDING', '2026-09-14'),
(45, 1399.00, 'PAID', '2026-09-15'),
(46, 1149.00, 'PAID', '2026-09-15'),
(47, 199.00, 'PAID', '2026-09-16'),
(48, 1699.00, 'PAID', '2026-09-16'),
(49, 299.00, 'PAID', '2026-09-18'),
(50, 1099.00, 'PAID', '2026-09-19'),
(51, 299.00, 'PAID', '2026-09-20'),
(52, 1399.00, 'PAID', '2026-09-20'),
(53, 349.00, 'REFUNDED', '2026-09-20'),
(54, 0.00, 'FAILED', '2026-09-20'),
(55, 0.00, 'PENDING', '2026-09-20'),
(56, 799.00, 'PAID', '2026-09-21'),
(57, 949.00, 'PAID', '2026-09-21'),
(58, 299.00, 'PAID', '2026-09-21'),
(59, 0.00, 'PAID', '2026-09-22'),
(60, 399.00, 'PAID', '2026-09-22'),
(61, 0.00, 'PENDING', '2026-09-22'),
(62, 349.00, 'PAID', '2026-09-22'),
(63, 499.00, 'PAID', '2026-09-22'),
(64, 1449.00, 'PAID', '2026-09-22'),
(65, 299.00, 'PAID', '2026-09-23'),
(66, 0.00, 'PENDING', '2026-09-23'),
(67, 499.00, 'PAID', '2026-09-23'),
(68, 299.00, 'PAID', '2026-09-24'),
(69, 1699.00, 'PAID', '2026-09-25'),
(70, 549.00, 'PAID', '2026-09-25'),
(71, 0.00, 'FAILED', '2026-09-26'),
(72, 949.00, 'PAID', '2026-09-26'),
(73, 599.00, 'PAID', '2026-09-27'),
(74, 199.00, 'PAID', '2026-09-27'),
(75, 0.00, 'PENDING', '2026-09-27'),
(76, 0.00, 'PAID', '2026-09-27'),
(77, 1899.00, 'PAID', '2026-09-28'),
(78, 199.00, 'PAID', '2026-09-28'),
(79, 0.00, 'PENDING', '2026-09-28'),
(80, 1499.00, 'PAID', '2026-09-29'),
(81, 899.00, 'PAID', '2026-09-29'),
(82, 1299.00, 'PAID', '2026-09-29'),
(83, 199.00, 'PAID', '2026-09-29'),
(84, 1399.00, 'PAID', '2026-09-29'),
(85, 0.00, 'PENDING', '2026-09-29'),
(86, 0.00, 'FAILED', '2026-09-30'),
(87, 0.00, 'PENDING', '2026-09-30'),
(88, 1349.00, 'PAID', '2026-09-30'),
(89, 199.00, 'PAID', '2026-10-01'),
(90, 499.00, 'PAID', '2026-10-01'),
(91, 1499.00, 'PAID', '2026-10-02'),
(92, 0.00, 'PENDING', '2026-10-03'),
(93, 0.00, 'PENDING', '2026-10-03'),
(94, 1099.00, 'PAID', '2026-10-03'),
(95, 1149.00, 'PAID', '2026-10-03'),
(96, 849.00, 'REFUNDED', '2026-10-04'),
(97, 1299.00, 'PAID', '2026-10-05'),
(98, 849.00, 'PAID', '2026-10-05'),
(99, 649.00, 'PAID', '2026-10-05'),
(100, 1249.00, 'PAID', '2026-10-05'),
(101, 549.00, 'REFUNDED', '2026-10-05'),
(102, 1499.00, 'PAID', '2026-10-06'),
(103, 749.00, 'PAID', '2026-10-06'),
(104, 0.00, 'FAILED', '2026-10-06'),
(105, 1299.00, 'PAID', '2026-10-07'),
(106, 299.00, 'PAID', '2026-10-07'),
(107, 899.00, 'PAID', '2026-10-08'),
(108, 899.00, 'PAID', '2026-10-08'),
(109, 699.00, 'PAID', '2026-10-08'),
(110, 1249.00, 'PAID', '2026-10-08'),
(111, 799.00, 'PAID', '2026-10-09'),
(112, 1599.00, 'PAID', '2026-10-09'),
(113, 1599.00, 'PAID', '2026-10-09'),
(114, 1249.00, 'PAID', '2026-10-09'),
(115, 1349.00, 'PAID', '2026-10-09'),
(116, 299.00, 'PAID', '2026-10-10'),
(117, 0.00, 'PENDING', '2026-10-10'),
(118, 699.00, 'PAID', '2026-10-11'),
(119, 1399.00, 'PAID', '2026-10-12'),
(120, 349.00, 'PAID', '2026-10-12'),
(121, 0.00, 'PENDING', '2026-10-13'),
(122, 749.00, 'PAID', '2026-10-13'),
(123, 499.00, 'PAID', '2026-10-14'),
(124, 1449.00, 'PAID', '2026-10-14'),
(125, 1499.00, 'PAID', '2026-10-15'),
(126, 399.00, 'PAID', '2026-10-15'),
(127, 849.00, 'PAID', '2026-10-15'),
(128, 1449.00, 'PAID', '2026-10-15'),
(129, 1899.00, 'PAID', '2026-10-16'),
(130, 1699.00, 'PAID', '2026-10-16'),
(131, 1149.00, 'PAID', '2026-10-16'),
(132, 499.00, 'PAID', '2026-10-16'),
(133, 1499.00, 'PAID', '2026-10-17'),
(134, 899.00, 'PAID', '2026-10-17'),
(135, 0.00, 'PENDING', '2026-10-17'),
(136, 1599.00, 'PAID', '2026-10-17'),
(137, 1699.00, 'PAID', '2026-10-17'),
(138, 1349.00, 'PAID', '2026-10-17'),
(139, 499.00, 'PAID', '2026-10-17'),
(140, 1599.00, 'PAID', '2026-10-18'),
(141, 449.00, 'REFUNDED', '2026-10-18'),
(142, 0.00, 'FAILED', '2026-10-19'),
(143, 849.00, 'PAID', '2026-10-20'),
(144, 1699.00, 'PAID', '2026-10-21'),
(145, 299.00, 'PAID', '2026-10-22'),
(146, 1899.00, 'PAID', '2026-10-22'),
(147, 1299.00, 'PAID', '2026-10-22'),
(148, 849.00, 'PAID', '2026-10-22'),
(149, 0.00, 'PENDING', '2026-10-22'),
(150, 449.00, 'PAID', '2026-10-22'),
(151, 1449.00, 'PAID', '2026-10-22'),
(152, 1899.00, 'PAID', '2026-10-23'),
(153, 499.00, 'PAID', '2026-10-23'),
(154, 1349.00, 'PAID', '2026-10-24'),
(155, 499.00, 'PAID', '2026-10-24'),
(156, 1249.00, 'PAID', '2026-10-25'),
(157, 0.00, 'PENDING', '2026-10-25'),
(158, 0.00, 'PENDING', '2026-10-26'),
(159, 1399.00, 'PAID', '2026-10-26'),
(160, 1699.00, 'PAID', '2026-10-26'),
(161, 299.00, 'PAID', '2026-10-27'),
(162, 1199.00, 'PAID', '2026-10-27'),
(163, 1499.00, 'PAID', '2026-10-28'),
(164, 499.00, 'PAID', '2026-10-28'),
(165, 0.00, 'FAILED', '2026-10-29'),
(166, 1249.00, 'PAID', '2026-10-29'),
(167, 0.00, 'PAID', '2026-10-30'),
(168, 0.00, 'PENDING', '2026-10-30'),
(169, 999.00, 'PAID', '2026-10-31'),
(170, 899.00, 'PAID', '2026-11-01'),
(171, 899.00, 'REFUNDED', '2026-11-02'),
(172, 599.00, 'PAID', '2026-11-02'),
(173, 1599.00, 'PAID', '2026-11-02'),
(174, 1149.00, 'PAID', '2026-11-02'),
(175, 499.00, 'PAID', '2026-11-02'),
(176, 199.00, 'PAID', '2026-11-03'),
(177, 499.00, 'PAID', '2026-11-03'),
(178, 799.00, 'PAID', '2026-11-04'),
(179, 799.00, 'PAID', '2026-11-04'),
(180, 0.00, 'PAID', '2026-11-04'),
(181, 0.00, 'PENDING', '2026-11-04'),
(182, 349.00, 'PAID', '2026-11-04'),
(183, 1149.00, 'PAID', '2026-11-04'),
(184, 0.00, 'PENDING', '2026-11-05'),
(185, 1899.00, 'PAID', '2026-11-05'),
(186, 499.00, 'PAID', '2026-11-05'),
(187, 1099.00, 'PAID', '2026-11-05'),
(188, 1699.00, 'PAID', '2026-11-05'),
(189, 0.00, 'FAILED', '2026-11-05'),
(190, 849.00, 'PAID', '2026-11-06'),
(191, 549.00, 'PAID', '2026-11-06'),
(192, 749.00, 'PAID', '2026-11-08'),
(193, 1499.00, 'PAID', '2026-11-10'),
(194, 0.00, 'PENDING', '2026-11-11'),
(195, 0.00, 'PENDING', '2026-11-11'),
(196, 1199.00, 'REFUNDED', '2026-11-12'),
(197, 1699.00, 'PAID', '2026-11-12'),
(198, 199.00, 'PAID', '2026-11-13'),
(199, 1899.00, 'PAID', '2026-11-14'),
(200, 999.00, 'PAID', '2026-11-15'),
(201, 0.00, 'PENDING', '2026-11-15'),
(202, 699.00, 'PAID', '2026-11-15'),
(203, 999.00, 'PAID', '2026-11-16'),
(204, 1299.00, 'PAID', '2026-11-16'),
(205, 0.00, 'FAILED', '2026-11-16'),
(206, 1499.00, 'PAID', '2026-11-17'),
(207, 1499.00, 'REFUNDED', '2026-11-17'),
(208, 1899.00, 'PAID', '2026-11-17'),
(209, 349.00, 'PAID', '2026-11-17'),
(210, 549.00, 'PAID', '2026-11-17'),
(211, 0.00, 'PENDING', '2026-11-18'),
(212, 0.00, 'PENDING', '2026-11-18'),
(213, 199.00, 'PAID', '2026-11-18'),
(214, 499.00, 'PAID', '2026-11-18'),
(215, 1499.00, 'PAID', '2026-11-19'),
(216, 1449.00, 'PAID', '2026-11-19'),
(217, 699.00, 'PAID', '2026-11-20'),
(218, 499.00, 'PAID', '2026-11-21'),
(219, 1449.00, 'PAID', '2026-11-21'),
(220, 199.00, 'PAID', '2026-11-22'),
(221, 499.00, 'PAID', '2026-11-22'),
(222, 1499.00, 'PAID', '2026-11-23'),
(223, 949.00, 'PAID', '2026-11-23'),
(224, 1299.00, 'PAID', '2026-11-24'),
(225, 1099.00, 'PAID', '2026-11-24'),
(226, 1499.00, 'PAID', '2026-11-25'),
(227, 1199.00, 'PAID', '2026-11-25'),
(228, 499.00, 'REFUNDED', '2026-11-25'),
(229, 0.00, 'PENDING', '2026-11-26'),
(230, 1449.00, 'PAID', '2026-11-26'),
(231, 1399.00, 'PAID', '2026-11-27'),
(232, 349.00, 'PAID', '2026-11-27'),
(233, 999.00, 'PAID', '2026-11-27'),
(234, 0.00, 'FAILED', '2026-11-28'),
(235, 0.00, 'PAID', '2026-11-28'),
(236, 1399.00, 'REFUNDED', '2026-11-28'),
(237, 1599.00, 'PAID', '2026-11-28'),
(238, 349.00, 'PAID', '2026-11-28'),
(239, 349.00, 'PAID', '2026-11-28'),
(240, 499.00, 'PAID', '2026-11-29'),
(241, 0.00, 'PENDING', '2026-11-29'),
(242, 449.00, 'PAID', '2026-11-29'),
(243, 799.00, 'PAID', '2026-11-30'),
(244, 299.00, 'PAID', '2026-11-30'),
(245, 1899.00, 'PAID', '2026-12-01'),
(246, 999.00, 'PAID', '2026-12-01'),
(247, 399.00, 'PAID', '2026-12-01'),
(248, 999.00, 'PAID', '2026-12-01'),
(249, 799.00, 'PAID', '2026-12-02'),
(250, 849.00, 'PAID', '2026-12-02'),
(251, 799.00, 'PAID', '2026-12-03'),
(252, 799.00, 'PAID', '2026-12-03'),
(253, 0.00, 'PENDING', '2026-12-03'),
(254, 1399.00, 'PAID', '2026-12-03'),
(255, 649.00, 'PAID', '2026-12-03'),
(256, 1149.00, 'PAID', '2026-12-04'),
(257, 0.00, 'PENDING', '2026-12-05'),
(258, 1199.00, 'PAID', '2026-12-05'),
(259, 699.00, 'PAID', '2026-12-05'),
(260, 699.00, 'PAID', '2026-12-05'),
(261, 799.00, 'PAID', '2026-12-07'),
(262, 199.00, 'PAID', '2026-12-07'),
(263, 0.00, 'FAILED', '2026-12-07'),
(264, 1149.00, 'PAID', '2026-12-08'),
(265, 1199.00, 'PAID', '2026-12-09'),
(266, 0.00, 'PENDING', '2026-12-09'),
(267, 949.00, 'PAID', '2026-12-10'),
(268, 999.00, 'PAID', '2026-12-10'),
(269, 0.00, 'PENDING', '2026-12-11'),
(270, 599.00, 'PAID', '2026-12-11'),
(271, 1099.00, 'PAID', '2026-12-11'),
(272, 1399.00, 'PAID', '2026-12-11'),
(273, 849.00, 'PAID', '2026-12-11'),
(274, 649.00, 'PAID', '2026-12-11'),
(275, 649.00, 'PAID', '2026-12-11'),
(276, 1449.00, 'PAID', '2026-12-11'),
(277, 0.00, 'REFUNDED', '2026-12-12'),
(278, 1399.00, 'PAID', '2026-12-12'),
(279, 449.00, 'PAID', '2026-12-12'),
(280, 599.00, 'PAID', '2026-12-13'),
(281, 0.00, 'PAID', '2026-12-13'),
(282, 1399.00, 'PAID', '2026-12-13'),
(283, 1449.00, 'PAID', '2026-12-13'),
(284, 0.00, 'PENDING', '2026-12-14'),
(285, 599.00, 'REFUNDED', '2026-12-14'),
(286, 499.00, 'PAID', '2026-12-14'),
(287, 799.00, 'PAID', '2026-12-15'),
(288, 299.00, 'PAID', '2026-12-15'),
(289, 1899.00, 'PAID', '2026-12-15'),
(290, 0.00, 'FAILED', '2026-12-16'),
(291, 1399.00, 'PAID', '2026-12-16'),
(292, 749.00, 'PAID', '2026-12-16'),
(293, 349.00, 'PAID', '2026-12-16'),
(294, 549.00, 'PAID', '2026-12-16'),
(295, 1349.00, 'PAID', '2026-12-16'),
(296, 1399.00, 'PAID', '2026-12-17'),
(297, 549.00, 'PAID', '2026-12-17'),
(298, 699.00, 'PAID', '2026-12-17'),
(299, 299.00, 'PAID', '2026-12-18'),
(300, 1299.00, 'PAID', '2026-12-18'),
(301, 1249.00, 'PAID', '2026-12-18'),
(302, 299.00, 'PAID', '2026-12-18'),
(303, 899.00, 'PAID', '2026-12-19'),
(304, 0.00, 'PENDING', '2026-12-19'),
(305, 749.00, 'PAID', '2026-12-19'),
(306, 649.00, 'PAID', '2026-12-19'),
(307, 699.00, 'PAID', '2026-12-19'),
(308, 699.00, 'PAID', '2026-12-19'),
(309, 1349.00, 'PAID', '2026-12-19'),
(310, 1349.00, 'PAID', '2026-12-19'),
(311, 799.00, 'PAID', '2026-12-20'),
(312, 0.00, 'PENDING', '2026-12-20'),
(313, 999.00, 'PAID', '2026-12-20'),
(314, 699.00, 'PAID', '2026-12-20'),
(315, 449.00, 'PAID', '2026-12-20'),
(316, 299.00, 'PAID', '2026-12-20'),
(317, 399.00, 'PAID', '2026-12-21'),
(318, 0.00, 'PENDING', '2026-12-21'),
(319, 0.00, 'FAILED', '2026-12-21');

-- ============================================ QUERIES PERFORM FROM HERE ============================================

-- ----------------------------------------------- Question - 1 CRUD OPERATION ----------------------------------------
-- UPDATE QUERIES
UPDATE venues SET capacity = 1000 WHERE venue_id = 3;
UPDATE organizers SET phone_number = '+91-9662223210' WHERE organizer_id = 3;
UPDATE events SET total_seats = 15, available_seats = 3 WHERE event_id = 3;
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
SELECT a.attendee_id, a.name,
    (SELECT COUNT(DISTINCT t.event_id)
     FROM tickets t
     WHERE t.attendee_id = a.attendee_id) AS events_booked
FROM attendees a
WHERE a.attendee_id IN (
    SELECT attendee_id
    FROM tickets
    GROUP BY attendee_id
    HAVING COUNT(DISTINCT event_id) > 1
)
ORDER BY a.attendee_id;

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
ORDER BY revenue_rank, event_id;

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
