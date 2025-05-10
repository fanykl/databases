# Pulse University Festival Database

## 1. Επισκόπηση έργου  
Αυτή η εξαμηνιαία εργασία περιλαμβάνει τον σχεδιασμό, την υλοποίηση και τη δοκιμή μιας βάσης δεδομένων σε MySQL για τη διαχείριση του Pulse University Festival, ενός διεθνούς μουσικού φεστιβάλ. Καλύπτει:  
- **ER & Relational diagrams** (draw.io)  
- **DDL & DML scripts** (`install.sql`, `load.sql`)  
- **Triggers**, **Stored Procedures** (resale matching, validations, queue processing)  
- **15 αναλυτικά ερωτήματα** Q01–Q15 με εκτέλεση και αποθήκευση αποτελεσμάτων  

## 2. Προαπαιτούμενα  
- MySQL 8.0  
- MySQL CLI (`mysql`, `mysqldump`)  
- Git για version control  

## 3. Εγκατάσταση & Εκκίνηση  

1. **Δημιουργία σχήματος**  
   ```bash
   mysql -u root -p < sql/install.sql

2. **Φόρτωση δεδομένων**  
   ```bash
   mysql -u root -p pu < sql/load.sql

3. **Εκτέλεση ερωτημάτων** 
   Για κάθε ζητούμενο (πχ Q01):
   ```bash
   mysql -u root -p pu < sql/Q01.sql > sql/Q01_out.txt

## 4. Δομή φακέλων
/diagrams
  ├─ er.drawio.pdf
  └─ relational.drawio.pdf

/sql
  ├─ install.sql       # DDL schema, constraints, indexes, triggers, procedures
  ├─ load.sql          # INSERT δείγματος δεδομένων
  ├─ Q01.sql … Q15.sql
  └─ Q01_out.txt … Q15_out.txt

/docs
  └─ report.pdf        # Αναλυτική αναφορά με screenshots & query plans

/code 
  └─ python script για data generation

  ## 5. Παραδοχές υλοποίησης
- Κάθε εισιτήριο μπορεί να μεταπωληθεί μόνο από τον αρχικό κάτοχο.

- Οι ουρές πωλητών/αγοραστών υλοποιούνται FIFO μέσω triggers & procedures.

- Οι αξιολογήσεις υποβάλλονται μόνο από holders με ticket_state = 'used'.

- Όλα τα διαγράμματα σχεδιάστηκαν σε draw.io και εξάχθηκαν σε PDF.

- Κάθε εισιτήριο — ανεξαρτήτως αν χρησιμοποιήθηκε ή όχι (used, unused, resold) — έχει ήδη πληρωθεί, επομένως όλα συνεισφέρουν στα συνολικά έσοδα του φεστιβάλ.

## 6. Ομάδα

Φανή Καλογιάννη el21829
Αικατερίνη Μπακρατσά el21876
Αλεξάνδρα Μωραϊτάκη el21047

