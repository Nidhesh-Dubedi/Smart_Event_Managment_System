<div align="center">
 
# 🎟️ Smart Event Management System
 
### Relational SQL Database for Events, Venues, Attendees, Tickets & Payments
 
A MySQL project that models an event booking platform, with queries covering CRUD operations, joins, aggregation, subqueries, date and string functions, window functions, and `CASE` expressions.
 
</div>
 
---
 
## 📑 Table of Contents
 
- [Overview](#-overview)
- [Features](#-features)
- [Database Schema](#-database-schema)
- [Table Relationships](#-table-relationships)
- [Sample Data](#-sample-data)
- [Query Catalog](#-query-catalog)
- [Prerequisites](#-prerequisites)
- [Getting Started](#-getting-started)
- [Important Notes](#-important-notes)
- [SQL Concepts Covered](#-sql-concepts-covered)
- [Troubleshooting](#-troubleshooting)
- [Project Structure](#-project-structure)
- [Future Improvements](#-future-improvements)
- [Author](#-author)
 
---
 
## 📖 Overview
 
**Smart Event Management System** simulates the backend of an event booking platform. The script:
 
1. Creates the `smartEventSystemDB` database
2. Creates six tables: `venues`, `organizers`, `events`, `attendees`, `tickets`, and `payments`
3. Seeds each table with 35 sample records
4. Runs **12 groups of queries** (Questions 1 to 12, most with parts A, B, and C) that cover the main SQL topics
 
| Detail | Value |
|---|---|
| **Database Name** | `smartEventSystemDB` |
| **Environment** | MySQL 8.0+ / MySQL Workbench |
| **Tables** | `venues`, `organizers`, `events`, `attendees`, `tickets`, `payments` |
| **Query Groups** | 12 |
 
---
 
## ✨ Features
 
- Six normalized tables with named primary keys, foreign keys, and constraints
- **Composite unique key** on `tickets (event_id, attendee_id)` to prevent duplicate bookings
- **`ON DELETE CASCADE` / `ON UPDATE CASCADE`** from `payments` to `tickets`
- `ENUM` columns for ticket status and payment status
- `DECIMAL(10,2)` for prices and payment amounts
- Joins (`INNER`, `LEFT`), including anti-joins that find rows with no match
- Aggregation with `GROUP BY` and `HAVING`, plus correlated and `IN` subqueries
- Window functions: `DENSE_RANK()` and running totals with `SUM() OVER`
- `NULL`-safe reporting with `COALESCE()` and `NULLIF()`
- Date functions, string cleanup, and `CASE` expressions for categorization
 
---
 
## 🧱 Database Schema
 
### 1. `venues`
 
| Column | Type | Key / Constraint | Links To | Description |
|---|---|---|---|---|
| `venue_id` | `INT` | **PK**, `AUTO_INCREMENT` | → `events.venue_id` | Unique venue identifier |
| `venue_name` | `VARCHAR(100)` | `NOT NULL` | | Venue name |
| `location` | `VARCHAR(100)` | `NOT NULL` | | City where the venue is located |
| `capacity` | `INT` | `NOT NULL` | | Maximum capacity |
 
### 2. `organizers`
 
| Column | Type | Key / Constraint | Links To | Description |
|---|---|---|---|---|
| `organizer_id` | `INT` | **PK**, `AUTO_INCREMENT` | → `events.organizer_id` | Unique organizer identifier |
| `organizer_name` | `VARCHAR(80)` | `NOT NULL` | | Organizer name |
| `contact_email` | `VARCHAR(100)` | `NOT NULL` | | Contact email |
| `phone_number` | `VARCHAR(20)` | `NOT NULL` | | Contact phone number |
 
### 3. `events`
 
| Column | Type | Key / Constraint | Links To | Description |
|---|---|---|---|---|
| `event_id` | `INT` | **PK**, `AUTO_INCREMENT` | → `tickets.event_id` | Unique event identifier |
| `event_name` | `VARCHAR(80)` | `NOT NULL` | | Event name |
| `event_date` | `DATE` | `NOT NULL` | | Date of the event |
| `venue_id` | `INT` | **FK**, `NOT NULL` | ← `venues.venue_id` | Venue hosting the event |
| `organizer_id` | `INT` | **FK**, `NOT NULL` | ← `organizers.organizer_id` | Organizer of the event |
| `ticket_price` | `DECIMAL(10,2)` | | | Price per ticket (can be `NULL`) |
| `total_seats` | `INT` | `NOT NULL` | | Total seats available |
| `available_seats` | `INT` | `NOT NULL` | | Seats still unsold |
 
### 4. `attendees`
 
| Column | Type | Key / Constraint | Links To | Description |
|---|---|---|---|---|
| `attendee_id` | `INT` | **PK**, `AUTO_INCREMENT` | → `tickets.attendee_id` | Unique attendee identifier |
| `name` | `VARCHAR(60)` | `NOT NULL` | | Attendee name |
| `email` | `VARCHAR(100)` | **UNIQUE** (nullable) | | Email address (can be `NULL`) |
| `phone_number` | `VARCHAR(30)` | `NOT NULL` | | Phone number |
 
### 5. `tickets`
 
| Column | Type | Key / Constraint | Links To | Description |
|---|---|---|---|---|
| `ticket_id` | `INT` | **PK**, `AUTO_INCREMENT` | → `payments.ticket_id` | Unique ticket identifier |
| `event_id` | `INT` | **FK**, `NOT NULL` | ← `events.event_id` | Event the ticket is for |
| `attendee_id` | `INT` | **FK**, `NOT NULL` | ← `attendees.attendee_id` | Attendee who booked the ticket |
| `booking_date` | `DATE` | `NOT NULL` | | Date of booking |
| `status` | `ENUM` | `NOT NULL` | | `BOOKED`, `CONFIRMED`, `CANCELLED`, or `PENDING` |
 
Composite constraint: `UNIQUE (event_id, attendee_id)` named `uq_tickets_event_attendee`.
 
### 6. `payments`
 
| Column | Type | Key / Constraint | Links To | Description |
|---|---|---|---|---|
| `payment_id` | `INT` | **PK**, `AUTO_INCREMENT` | | Unique payment identifier |
| `ticket_id` | `INT` | **FK**, `NOT NULL`, `ON DELETE CASCADE`, `ON UPDATE CASCADE` | ← `tickets.ticket_id` | Ticket the payment belongs to |
| `amount_paid` | `DECIMAL(10,2)` | `NOT NULL` | | Amount paid |
| `payment_status` | `ENUM` | `NOT NULL` | | `PAID`, `PENDING`, `FAILED`, or `REFUNDED` |
| `payment_date` | `DATE` | `NOT NULL` | | Date of payment |
 
> `tickets` connects attendees to events, and `payments` records the money paid for each ticket.
 
---
 
## 🔗 Table Relationships
 
| # | Parent Table | Primary Key (Parent) | Child Table | Foreign Key (Child) | Relationship |
|---|---|---|---|---|---|
| 1 | `venues` | `venue_id` | `events` | `venue_id` | One venue → many events |
| 2 | `organizers` | `organizer_id` | `events` | `organizer_id` | One organizer → many events |
| 3 | `events` | `event_id` | `tickets` | `event_id` | One event → many tickets |
| 4 | `attendees` | `attendee_id` | `tickets` | `attendee_id` | One attendee → many tickets |
| 5 | `tickets` | `ticket_id` | `payments` | `ticket_id` | One ticket → many payments (with cascade) |
 
**Relationship diagram** (`A ----< B` means one A has many B)
 
```text
 venues ------+
              +----< events ----+
 organizers --+                 +----< tickets ----< payments
                    attendees --+
```
 
---
 
## 🗃️ Sample Data
 
| Table | Records | Notes |
|---|---|---|
| `venues` | 35 | Located in Surat, Ahmedabad, Mumbai, and Valsad; capacities from 260 to 2500 |
| `organizers` | 35 | Technology, data, and industry communities |
| `events` | 35 | Dates from 2024 to 2027; ten event names are repeated across different venues |
| `attendees` | 35 | Several names have extra spaces, and 8 attendees have a `NULL` email |
| `tickets` | 35 | Each attendee has exactly one ticket; statuses are `CONFIRMED`, `CANCELLED`, and `PENDING` |
| `payments` | 35 | One payment per ticket; statuses are `PAID`, `PENDING`, `FAILED`, and `REFUNDED` |
 
**Things to know about the data:**
 
- Only 17 of the 35 events have at least one ticket, so 18 events have no attendees.
- Extra spaces in names and `NULL` emails are intentional, to practise `TRIM()` and `COALESCE()` in Question 10.
 
---
 
## 🧾 Query Catalog
 
| Q | Topic | Technique | What It Does |
|---|---|---|---|
| 1 | CRUD operations | `UPDATE`, `SELECT` | Updates one row in each table and selects columns from five tables (the `DELETE` statements are commented out) |
| 2A | Upcoming events in Surat | `INNER JOIN`, `WHERE`, `ORDER BY` | Lists future events held at Surat venues |
| 2B | Top revenue events | `COALESCE()`, `ORDER BY`, `LIMIT` | Estimates revenue as price times seats sold and returns the top 5 |
| 2C | Older bookings | `DATE_SUB()`, `INTERVAL` | Lists attendees whose ticket was booked more than 7 days ago |
| 3A | December events | `AND`, `MONTH()` | Finds December events with more than half of their seats still available |
| 3B | Booked or pending | `LEFT JOIN`, `OR`, `DISTINCT` | Finds attendees who have a ticket or a pending payment |
| 3C | Not fully booked | `NOT` | Lists events that still have available seats |
| 4A | Chronological events | `ORDER BY` | Lists all events by date |
| 4B | Attendees per event | `INNER JOIN`, `COUNT()`, `GROUP BY` | Counts attendees for each event that has tickets |
| 4C | Collection per event | `LEFT JOIN`, `SUM(CASE ...)`, `COALESCE()` | Totals `PAID` amounts per event, showing 0.00 where there are none |
| 5A | Total collection | `SUM(CASE ...)` | Totals paid amounts, excluding cancelled tickets |
| 5B | Top 3 events | `COUNT(DISTINCT)`, `LIMIT` | Ranks events by non-cancelled attendees |
| 5C | Average ticket price | `AVG()`, `ROUND()`, `COUNT()` | Shows average price and occurrences for each repeated event name |
| 6 | Keys and constraints | `SHOW CREATE TABLE` | Displays the unique key and foreign key definitions for `tickets` and `payments` |
| 7A | Events with venues | `INNER JOIN` | Lists events with their venue details |
| 7B | Unpaid bookings | `LEFT JOIN` (3 tables) | Finds attendees who booked but whose payment is missing or not `PAID` |
| 7C | Events without attendees | `LEFT JOIN`, `HAVING` | Finds events that have no tickets |
| 7D | Attendees without tickets | `LEFT JOIN ... IS NULL` | Anti-join that finds attendees who never booked |
| 8A | Subquery (placeholder) | None | Left blank in the script |
| 8B | Multi-event attendees | `IN` subquery, `HAVING` | Finds attendees who booked tickets for more than one event |
| 8C | Busy organizers | Correlated and `IN` subqueries | Finds organizers who ran more than 3 events and shows their event counts |
| 9A | Event month | `MONTH()` | Extracts the month of each event |
| 9B | Days until events | `DATEDIFF()`, `CURDATE()` | Shows days remaining for upcoming events |
| 9C | Payment date format | `DATE_FORMAT()` | Formats payment dates as `YYYY-MM-DD HH:MM:SS` |
| 10A | Upper case names | `UPPER()` | Converts organizer names to upper case |
| 10B | Trim names | `TRIM()` | Removes extra spaces from attendee names |
| 10C | Clean display | `TRIM()`, `COALESCE()` | Shows cleaned names and replaces `NULL` emails with `Not Provided` |
| 11A | Revenue ranking | `DENSE_RANK() OVER` | Ranks events by estimated revenue |
| 11B | Cumulative sales | `SUM(CASE ...) OVER` | Shows a running total of paid amounts ordered by event and ticket |
| 11C | Running attendees | `SUM(CASE ...) OVER` | Shows a running count of `CONFIRMED` tickets |
| 12A | Demand categories | `CASE`, `NULLIF()`, `ROUND()` | Labels events `High`, `Moderate`, or `Low Demand` by share of seats left |
| 12B | Payment labels | `CASE`, `IN` | Converts payment statuses into `Successful`, `Failed`, or `Pending` |
 
**Demand categories (Query 12A)**
 
| Seats Still Available | Category |
|---|---|
| Less than 20% of total seats | `High Demand` |
| 20% to 50% of total seats | `Moderate Demand` |
| More than 50% of total seats | `Low Demand` |
 
---
 
## 🧰 Prerequisites
 
- **MySQL Server 8.0 or higher** (required for the window functions in Question 11)
- **MySQL Workbench**, or any MySQL CLI / GUI client such as DBeaver or VS Code SQLTools
 
---
 
## 🚀 Getting Started
 
### Step 1: Uncomment the script
 
Every line in `smart_event_system.sql` starts with `--`, so nothing runs until you remove those markers. Select the whole file and use your editor's toggle-comment shortcut (`Ctrl + /` in MySQL Workbench). Most explanatory comments use a double `-- --` prefix, so they stay comments. Check that the `DELETE` statements in Question 1 are still commented out.
 
### Step 2: Run it
 
**Option 1: MySQL Workbench (Recommended)**
 
1. Open **MySQL Workbench** and connect to your local MySQL instance.
2. Open the script: **File → Open SQL Script…**
3. **Run everything:** click the ⚡ **Execute** button with nothing selected.
4. **Run a single query:** place your cursor inside one complete statement (through its `;`) and press `Ctrl + Shift + Enter` (Windows/Linux) or `Cmd + Shift + Enter` (macOS).
 
**Option 2: MySQL Command Line**
 
```bash
mysql -u root -p < smart_event_system.sql
```
 
### Reset the database
 
```sql
DROP DATABASE IF EXISTS smartEventSystemDB;
```
 
---
 
## ⚠️ Important Notes
 
| Topic | Details |
|---|---|
| **The script is fully commented out** | Every line begins with `--`. Uncomment the SQL statements before running (see Getting Started). |
| **Creation order** | `venues`, `organizers`, and `attendees` must be created before `events` and `tickets`. `payments` comes last because it references `tickets`. |
| **Re-running the script** | There is no `DROP DATABASE` line, and `email` is `UNIQUE`. Drop `smartEventSystemDB` before a fresh run. |
| **Question 1 changes the data** | The six `UPDATE` statements run before the reports. For example, ticket 1 becomes `CANCELLED` and payment 1 becomes `REFUNDED`, so later results reflect those changes. |
| **`DELETE` statements are disabled** | They are commented out on purpose. If you run them, delete child tables first: `payments`, then `tickets`, then `events`, `attendees`, `organizers`, and `venues`. |
| **Some queries return no rows** | Query 3A returns nothing because no event is in December. Queries 7D and 8B return nothing because every attendee has exactly one ticket. |
| **Query 8A is a placeholder** | The script leaves it empty. |
| **Query 4B hides some events** | It uses `INNER JOIN`, so only events with tickets appear. Query 7C lists the events without any. |
| **Date-dependent queries** | Queries 2A, 2C, and 9B use `CURDATE()`, so their results change daily. |
| **Query 9C time values** | `payment_date` is a `DATE`, so `DATE_FORMAT(..., '%H:%i:%s')` always shows `00:00:00`. |
| **Query 12B labels** | `REFUNDED` and `PENDING` payments both fall into the `Pending` label, and the value `'Success'` does not exist in the `ENUM`. |
| **Sample data is not validated** | Some bookings are dated after the event, and some `amount_paid` values differ from the event's `ticket_price`. No constraint checks either. |
| **Run complete statements** | Always execute a full statement through its ending `;`. Running a partial statement causes **Error 1064**. |
 
---
 
## 📚 SQL Concepts Covered
 
| Category | Concepts |
|---|---|
| **DDL** | `CREATE DATABASE`, `CREATE TABLE`, `AUTO_INCREMENT`, `PRIMARY KEY`, `FOREIGN KEY`, named `CONSTRAINT`, composite `UNIQUE`, `ENUM`, `DECIMAL`, `ON DELETE CASCADE`, `ON UPDATE CASCADE`, `SHOW CREATE TABLE` |
| **DML** | `INSERT INTO`, `UPDATE ... SET`, `DELETE FROM` |
| **Filtering & Operators** | `WHERE`, `AND`, `OR`, `NOT`, `IN`, `<>`, `IS NULL`, `DISTINCT`, `LIMIT` |
| **Joins** | `INNER JOIN`, `LEFT JOIN`, multi-table joins, anti-joins |
| **Aggregation** | `COUNT()`, `COUNT(DISTINCT)`, `SUM()`, `AVG()`, `GROUP BY`, `HAVING` |
| **Subqueries** | `IN` subquery, correlated subquery |
| **Date Functions** | `CURDATE()`, `DATEDIFF()`, `DATE_SUB()`, `MONTH()`, `DATE_FORMAT()` |
| **String Functions** | `UPPER()`, `TRIM()` |
| **NULL Handling** | `COALESCE()`, `NULLIF()` |
| **Window Functions** | `DENSE_RANK() OVER`, `SUM() OVER (ORDER BY ...)` |
| **Conditional Logic** | `CASE WHEN ... THEN ... ELSE ... END`, `ROUND()` |
 
---
 
## 🛠️ Troubleshooting
 
| Error | Cause | Fix |
|---|---|---|
| **1064** – Syntax error | Running only part of a query, a missing semicolon, a leftover `--` on a code line, or window functions on MySQL older than 8.0 | Run the full statement, check for stray comment markers, and check your version with `SELECT VERSION();` |
| **1046** – No database selected | `USE smartEventSystemDB;` is still commented out or was not run | Uncomment and run `USE smartEventSystemDB;` |
| **1452** – Foreign key constraint fails | A row references an ID that does not exist in the parent table | Check IDs first, for example `SELECT event_id FROM events;` |
| **1451** – Cannot delete or update a parent row | Deleting a parent row that still has child rows | Delete child tables first (`payments`, then `tickets`) |
| **1062** – Duplicate entry | A duplicate `email`, or the same `(event_id, attendee_id)` pair in `tickets` | Use a unique email, or remove the repeated booking |
| **1265** – Data truncated for column | A value is not in the column's `ENUM` list | Use one of the allowed `status` or `payment_status` values |
| **1055** – `ONLY_FULL_GROUP_BY` violation | Selecting ungrouped columns alongside aggregates | Add all non-aggregated columns to `GROUP BY` |
 
---
 
## 📁 Project Structure
 
```text
.
├── smart_event_system.sql    # Schema, sample data, and all queries
└── README.md                 # Project documentation
```
 
---
 
## 🔮 Future Improvements
 
- Complete the Question 8A subquery
- Add a check that a booking date cannot be after the event date
- Add a check that `amount_paid` matches the event's `ticket_price`
- Add a trigger that lowers `events.available_seats` when a ticket is confirmed
- Link `payments.payment_status` more closely to `tickets.status`, for example refunds for cancelled tickets
- Add a `PARTITION BY` window query, such as revenue rank within each location
- Add indexes on `tickets.event_id` and `tickets.attendee_id`
- Add a `DROP DATABASE IF EXISTS` line so the script can be re-run
 
---
 
## 👨‍💻 Author
 
**Nidhesh Dubedi**
 
If you found this project helpful, consider giving it a ⭐ on GitHub!
 
