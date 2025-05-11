# Pulse University Festival Database

## 1. Project Overview 
This semester assignment involves designing, implementing, and testing a MySQL database to manage the Pulse University Festival, an international music festival. It includes:  
- **ER & Relational diagrams** (draw.io)  
- **DDL & DML scripts** (`install.sql`, `load.sql`)  
- **Triggers**, **Stored Procedures** (resale matching, validations, queue processing)  
- **15 queries** Q01–Q15 with execution and result storage

## 2. Prerequisites  
- MySQL 8.0  
- MySQL CLI (`mysql`, `mysqldump`)  
- Git για version control  

## 3. Installation & Startup

1. **Create the schema**  
   ```bash
   mysql -u root -p < sql/install.sql

2. **Load the data**  
   ```bash
   mysql -u root -p pu < sql/load.sql

3. **Run queries** 
   For each query (e.g., Q01):
   ```bash
   mysql -u root -p pu < sql/Q01.sql > sql/Q01_out.txt

## 4. Folder Structure
```text
/diagrams
  ├─ er.drawio.pdf
  └─ relational.drawio.pdf

/sql
  ├─ install.sql       # DDL schema, constraints, indexes, triggers, procedures
  ├─ load.sql          # INSERT sample data
  ├─ Q01.sql … Q15.sql
  └─ Q01_out.txt … Q15_out.txt

/docs
  └─ report.pdf         # Detailed report with screenshots & query plans
 ```

  ## 5. Implementation Assumptions
- Each ticket may only be resold by its original owner.

- Seller/buyer queues are implemented FIFO via triggers & procedures.

- Reviews can only be submitted by holders whose ticket_state = 'used'.

- All diagrams were designed in draw.io and exported to PDF.

- Every ticket—regardless of state (used, unused, resold)—has already been paid for, so all contribute to the festival’s total revenue.

## 6. Team

- Fani Kalogianni (el21829)
- Aikaterini Bakratsa (el21876)
- Alexandra Moraitaki (el21047)

