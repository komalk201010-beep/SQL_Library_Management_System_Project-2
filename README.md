<div align="center">

# Library Management System - SQL Analytics Project

### End-to-end relational database design, operational reporting and business insight generation using pure SQL

[![SQL](https://img.shields.io/badge/SQL-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](#)
[![Status](https://img.shields.io/badge/Status-Complete-success?style=for-the-badge)](#)
[![Tables](https://img.shields.io/badge/Tables-6-informational?style=for-the-badge)](#)
[![Queries](https://img.shields.io/badge/Queries-15+-orange?style=for-the-badge)](#)

**[View Full SQL Script](https://github.com/komalk201010-beep/SQL_Library_Management_System_Project-2/blob/main/SQL_Library_management_Project%202.sql)**

</div>

---

## Overview

This project simulates a real-world library management system, built entirely in SQL, from relational schema design through operational reporting and business analysis. It models the full lifecycle of a library's operations: branches, staff, book inventory, memberships, issuance, and returns, then answers the kind of questions a library or retail operations manager would actually ask.

The goal wasn't just to write queries. It was to think like an analyst sitting inside a multi-branch retail or lending operation: Who is overdue? Which branch is performing best? Which employees are most productive? Where is revenue coming from?

---

## Database Schema

Six interconnected tables, tied together with foreign key constraints to enforce referential integrity, mirroring how a production-grade relational database would be structured.

| Table | Purpose | Key Fields |
|---|---|---|
| `branch` | Stores branch location and manager details | `branch_id` (PK) |
| `employees` | Staff records linked to branches | `emp_id` (PK), `branch_id` (FK) |
| `books` | Book catalog with pricing and availability | `isbn` (PK) |
| `members` | Registered library members | `member_id` (PK) |
| `issued_status` | Tracks every book issuance | `issued_id` (PK), FKs to `members`, `books`, `employees` |
| `return_status` | Tracks every book return | `return_id` (PK), FK to `issued_status` |

### Entity Relationship Flow

```mermaid
erDiagram
    BRANCH ||--o{ EMPLOYEES : "employs"
    EMPLOYEES ||--o{ ISSUED_STATUS : "processes"
    MEMBERS ||--o{ ISSUED_STATUS : "borrows"
    BOOKS ||--o{ ISSUED_STATUS : "is issued as"
    ISSUED_STATUS ||--o| RETURN_STATUS : "is returned via"

    BRANCH {
        varchar branch_id PK
        varchar manager_id
        varchar branch_address
        varchar contact_no
    }
    EMPLOYEES {
        varchar emp_id PK
        varchar emp_name
        varchar position
        int salary
        varchar branch_id FK
    }
    BOOKS {
        varchar isbn PK
        varchar book_title
        varchar category
        float rental_price
        varchar status_
        varchar author
        varchar publisher
    }
    MEMBERS {
        varchar member_id PK
        varchar member_name
        varchar member_address
        date reg_date
    }
    ISSUED_STATUS {
        varchar issued_id PK
        varchar issued_member_id FK
        varchar issued_book_name
        date issued_date
        varchar issued_book_isbn FK
        varchar issued_emp_id FK
    }
    RETURN_STATUS {
        varchar return_id PK
        varchar issued_id FK
        varchar return_book_name
        date return_date
        varchar return_book_isbn
    }
```

---

## What This Project Does

### 1. Database Design and Integrity
- Built a normalized 6-table schema with primary keys on every table and 5 foreign key constraints enforcing referential integrity across branches, employees, books, members, and transactions.
- Used `ALTER TABLE ... MODIFY` to refine column data types post-creation, reflecting how schemas evolve during real development, not just a one-shot design.

### 2. Core CRUD Operations
- Create: Inserted new book records with full metadata (title, category, rental price, author, publisher).
- Update: Modified member address records and book availability status.
- Delete: Removed issuance records based on business conditions.

### 3. Operational and Business Analysis Queries
| Query | Business Question Answered |
|---|---|
| Books issued per employee | Who is handling which transactions? |
| Members with multiple issued books | Who are the power users of the library? |
| Revenue by book category | Which categories drive the most rental income? |
| Recent member registrations (180 days) | How is membership growth trending? |
| Employee to branch manager mapping | Organizational structure at a glance |
| Books priced above a threshold | Premium inventory segmentation |
| Overdue books report | Which members have books overdue past 30 days, with exact days overdue calculated |
| Books not yet returned | Full outstanding inventory view via `LEFT JOIN` |

### 4. Advanced Reporting (CTAS: Create Table As Select)
Built derived reporting tables directly from multi-table joins, simulating how a BI layer would sit on top of transactional data:

- `branch_reports`: aggregates books issued, books returned, and total rental revenue per branch, joining across 5 tables (`books`, `issued_status`, `return_status`, `employees`, `branch`).
- `active_members`: isolates members who issued at least one book in the last 2 years, enabling retention-style segmentation.
- `high_priced_books`: filters and materializes premium inventory (rental price above 3.5) into its own table.

### 5. Employee Performance Ranking
Ranked employees by number of books processed using `GROUP BY` and `ORDER BY ... LIMIT`, surfacing the top 3 highest-throughput staff members, the kind of query that directly feeds into staff performance reviews.

---

## Sample Query: Overdue Books Detection

A highlight of the project: identifying members with overdue books by joining four tables and calculating days overdue in a single query.

```sql
SELECT 
    m.member_id, 
    m.member_name, 
    bk.book_title, 
    ist.issued_date,
    CURRENT_DATE() - ist.issued_date AS overdue_days
FROM members AS m
JOIN issued_status AS ist ON m.member_id = ist.issued_member_id
JOIN books AS bk ON bk.isbn = ist.issued_book_isbn
LEFT JOIN return_status AS rs ON rs.issued_id = ist.issued_id
WHERE rs.return_date >= DATE_ADD(ist.issued_date, INTERVAL 30 DAY)
ORDER BY 2;
```

---

## Key Skills Demonstrated

<div align="center">

| Category | Skills |
|---|---|
| Schema Design | Normalization, primary/foreign keys, data type refinement |
| Query Logic | Multi-table joins, left joins, subqueries |
| Aggregation | `GROUP BY`, `HAVING`, `SUM`, `COUNT` |
| Reporting | CTAS (Create Table As Select), derived reporting tables |
| Date Logic | `DATE_ADD`, `DATE_SUB`, `CURRENT_DATE()` for overdue and recency analysis |
| Business Translation | Converting operational data into branch, employee, and category-level insights |

</div>

---

## Why This Project Matters

This isn't a toy dataset exercise. It's a structural simulation of how any multi-location catalog or inventory business operates: branches, staff, catalog items, customers, and transactions. The same query patterns used here (overdue tracking, branch performance rollups, category-level revenue, employee productivity ranking) map directly onto retail, e-commerce, and marketplace operations where inventory, transactions, and customer activity all need to be monitored and reported on.

---

<div align="center">

**[Explore the full SQL script here](https://github.com/komalk201010-beep/SQL_Library_Management_System_Project-2/blob/main/SQL_Library_management_Project%202.sql)**

Built by Komal | SQL, Relational Database Design, Business Analytics

</div>
