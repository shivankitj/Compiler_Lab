# Date Validator - LEX Program

## Problem Statement
Write a LEX program to accept a string as a date and check whether it is valid or not. If valid, print the day, month, and year separately.

## Supported Date Formats
- `dd-mm-yyyy` (e.g., 25-12-2023)
- `dd/mm/yyyy` (e.g., 25/12/2023)
- `dd.mm.yyyy` (e.g., 25.12.2023)
- `dd-mmm-yyyy` (e.g., 25-Dec-2023)
- `dd/mmm/yyyy` (e.g., 25/Dec/2023)
- `dd.mmm.yyyy` (e.g., 25.Dec.2023)


## Compilation and Execution

### On Windows (using WSL or MinGW):
```bash
# Generate the C file from LEX
flex date_validator.l

# Compile the generated C file
gcc lex.yy.c -o date_validator -lfl

# Run the program
./date_validator
```

### On Linux/Unix:
```bash
# Generate the C file from LEX
lex date_validator.l

# Compile the generated C file
gcc lex.yy.c -o date_validator -ll

# Run the program
./date_validator
```

### Alternative (if you don't have flex/lex library):
```bash
# Compile without linking the lex library
gcc lex.yy.c -o date_validator
```

## Sample Test Cases

### Valid Dates:
- `25-12-2023` → Valid date
- `29-02-2024` → Valid date (leap year)
- `15/08/2023` → Valid date
- `01.01.2000` → Valid date
- `25-Dec-2023` → Valid date
- `4-Jul-1776` → Valid date

### Invalid Dates:
- `32-01-2023` → Invalid (day out of range)
- `29-02-2023` → Invalid (not a leap year)
- `15-13-2023` → Invalid (month out of range)
- `00-05-2023` → Invalid (day cannot be 0)
- `31-04-2023` → Invalid (April has only 30 days)

## Program Output
When you enter a valid date, the program will display:
```
=== Valid Date Found ===
Day   : 25
Month : 12
Year  : 2023
========================
```

For dates with month names:
```
=== Valid Date Found ===
Day   : 25
Month : Dec (Month Number: 12)
Year  : 2023
========================
```

## Validation Rules
1. **Day**: Must be between 1 and the maximum days in that month
2. **Month**: Must be between 1-12 or valid month name
3. **Year**: Must be between 1900-2100
4. **Leap Year**: February 29th is valid only in leap years
5. **Days per Month**: 
   - Jan, Mar, May, Jul, Aug, Oct, Dec: 31 days
   - Apr, Jun, Sep, Nov: 30 days
   - Feb: 28 days (29 in leap years)
