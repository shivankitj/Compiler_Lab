# Compiler Lab - Assignment 3

This folder contains three LEX programs for different parsing and validation tasks.

---

## Program 1: Date Validator

**File:** `date_validator.l`

**Description:** Validates dates in multiple formats and prints day, month, year separately.

### Compilation & Execution:
```bash
flex date_validator.l
gcc lex.yy.c -o date_validator
./date_validator
```

### Example Input:
```
25-12-2023
29/Feb/2024
15.Aug.2023
```

---

## Program 2: SQL Query Counter (DDL & DML)

**File:** `sql_counter.l`

**Description:** Counts the number of DDL and DML queries in a SQL file.

### DDL Keywords:
- CREATE, ALTER, DROP, TRUNCATE, RENAME

### DML Keywords:
- SELECT, INSERT, UPDATE, DELETE, MERGE

### Compilation & Execution:
```bash
flex sql_counter.l
gcc lex.yy.c -o sql_counter
./sql_counter sample_queries.sql
```

Or with manual input:
```bash
./sql_counter
# Then type SQL queries and press Ctrl+Z (Windows) or Ctrl+D (Linux) to end
```

### Example Output:
```
=========================================
            SUMMARY REPORT              
=========================================
Total Queries Found : 12
DDL Queries         : 5
DML Queries         : 7
=========================================
```

---

## Program 3: Arithmetic Expression Validator

**File:** `arithmetic_parser.l`

**Description:** Recognizes valid arithmetic expressions and identifies all identifiers and operators.

### Features:
- Identifies variables (identifiers)
- Recognizes operators: `+`, `-`, `*`, `/`, `%`, `^`
- Validates parentheses matching
- Counts occurrences of each identifier and operator
- Detects invalid characters

### Compilation & Execution:
```bash
flex arithmetic_parser.l
gcc lex.yy.c -o arithmetic_parser
./arithmetic_parser
```

### Example Inputs:

**Valid Expression:**
```
(a + b) * c - d / 2
```

**Output:**
```
✓ Valid arithmetic expression recognized!

IDENTIFIERS FOUND:
-----------------
  a : appears 1 time(s)
  b : appears 1 time(s)
  c : appears 1 time(s)
  d : appears 1 time(s)

OPERATORS FOUND:
----------------
  '+' : appears 1 time(s)
  '*' : appears 1 time(s)
  '-' : appears 1 time(s)
  '/' : appears 1 time(s)

PARENTHESES:
------------
  Matching pairs: 1
```

**Complex Expression:**
```
x1 + y2 * (z3 - w4) / result + 10.5
```

**Invalid Expression:**
```
a + b & c
```

---

## Quick Start Guide

### Using WSL (Recommended for Windows):
```bash
# Switch to WSL terminal
wsl

# Navigate to assignment3 folder
cd "/mnt/c/Users/Shivankit Jaiswal/OneDrive/Desktop/Compiler Lab/assignment3"

# Compile and run any program (example with SQL counter)
flex sql_counter.l
gcc lex.yy.c -o sql_counter
./sql_counter sample_queries.sql
```

### Testing All Programs:
```bash
# Program 1: Date Validator
flex date_validator.l && gcc lex.yy.c -o date_validator && echo "25-12-2023" | ./date_validator

# Program 2: SQL Counter
flex sql_counter.l && gcc lex.yy.c -o sql_counter && ./sql_counter sample_queries.sql

# Program 3: Arithmetic Parser
flex arithmetic_parser.l && gcc lex.yy.c -o arithmetic_parser && echo "(a+b)*c" | ./arithmetic_parser
```

---

## Files in This Folder

| File | Description |
|------|-------------|
| `date_validator.l` | LEX program for date validation |
| `sql_counter.l` | LEX program to count DDL/DML queries |
| `arithmetic_parser.l` | LEX program for arithmetic expression parsing |
| `sample_queries.sql` | Sample SQL file for testing Program 2 |
| `test_dates.txt` | Sample dates for testing Program 1 |
| `README.md` | Documentation for date validator |
| `INSTRUCTIONS.md` | This file - complete guide for all programs |

---

## Common Issues & Solutions

### Issue: `flex: command not found`
**Solution:** Install flex:
```bash
# On Ubuntu/Debian (WSL)
sudo apt-get update
sudo apt-get install flex

# On macOS
brew install flex
```

### Issue: `undefined reference to 'yywrap'`
**Solution:** Use one of these approaches:
1. Add `-lfl` flag: `gcc lex.yy.c -o program -lfl`
2. Or add `%option noyywrap` in the LEX file

### Issue: Permission denied
**Solution:** Make the executable file executable:
```bash
chmod +x ./program_name
```

---

## Additional Test Cases

### For SQL Counter:
Create your own SQL file with various queries:
```sql
CREATE DATABASE testdb;
SELECT * FROM users;
DROP TABLE old_table;
INSERT INTO logs VALUES (1, 'test');
UPDATE users SET active = 1;
ALTER TABLE users ADD email VARCHAR(100);
DELETE FROM logs WHERE id < 100;
```

### For Arithmetic Parser:
```
Simple: a + b
Complex: (x + y) * (z - w) / 2
With numbers: var1 + 100 * var2 - 50
Nested: ((a + b) * c - d) / (e + f)
Invalid: a + b & c (contains invalid character &)
```

---

## Notes
- All programs are case-insensitive for keywords (SQL counter)
- Identifiers in arithmetic expressions can contain letters, digits, and underscores
- Parentheses must be balanced in arithmetic expressions
- SQL queries are detected by their leading keywords
