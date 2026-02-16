ASSIGNMENT 3 - LEX PROGRAMS REPORT
==================================

This report explains the language/DFA of regular expressions and the logic behind the rules for all three LEX programs.


QUESTION 1: DATE VALIDATION PROGRAM


LANGUAGE/DFA DESCRIPTION:

The program recognizes dates in multiple formats with three separators (-, /, .) and two month representations (numeric and textual).

Regular Expressions Used:
1. {DIGIT}{1,2}[-]{DIGIT}{1,2}[-]{DIGIT}{4}
   This matches: dd-mm-yyyy format where day and month can be 1 or 2 digits, year is exactly 4 digits

2. {DIGIT}{1,2}[/]{DIGIT}{1,2}[/]{DIGIT}{4}
   This matches: dd/mm/yyyy format with forward slash separator

3. {DIGIT}{1,2}[.]{DIGIT}{1,2}[.]{DIGIT}{4}
   This matches: dd.mm.yyyy format with dot separator

4. {DIGIT}{1,2}[-]{ALPHA}{3,9}[-]{DIGIT}{4}
   This matches: dd-mmm-yyyy or dd-month-yyyy format where month is a text string (3 to 9 characters)

5. {DIGIT}{1,2}[/]{ALPHA}{3,9}[/]{DIGIT}{4}
   This matches: dd/mmm/yyyy format with month name and forward slash

6. {DIGIT}{1,2}[.]{ALPHA}{3,9}[.]{DIGIT}{4}
   This matches: dd.mmm.yyyy format with month name and dot separator

Definitions:
DIGIT = [0-9] represents any digit from 0 to 9
ALPHA = [a-zA-Z] represents any uppercase or lowercase letter


DFA TRANSITION TABLES:


DFA 1: For pattern dd-mm-yyyy (Numeric Date with Hyphen)

States:
q0 = Start state
q1 = First digit of day read
q2 = Day complete (1-2 digits)
q3 = First hyphen read
q4 = First digit of month read
q5 = Month complete (1-2 digits)
q6 = Second hyphen read
q7 = First digit of year read
q8 = Second digit of year read
q9 = Third digit of year read
q10 = Fourth digit of year read (Accept state)

Transition Table:
| State | DIGIT [0-9] | Hyphen [-] | Other |
|-------|-------------|------------|-------|
| q0    | q1          | -          | -     |
| q1    | q2          | q3         | -     |
| q2    | -           | q3         | -     |
| q3    | q4          | -          | -     |
| q4    | q5          | q6         | -     |
| q5    | -           | q6         | -     |
| q6    | q7          | -          | -     |
| q7    | q8          | -          | -     |
| q8    | q9          | -          | -     |
| q9    | q10         | -          | -     |
| q10   | -           | -          | -     |000
.
.
.

....


DFA 2: For pattern dd-mmm-yyyy (Textual Month with Hyphen)

States:
q0 = Start state
q1 = First digit of day read
q2 = Day complete (1-2 digits)
q3 = First hyphen read
q4 = First letter of month read
q5 = Second letter of month read
q6 = Third letter of month read
q7 = More month letters (4-9 total)
q8 = Second hyphen read
q9 = First digit of year read
q10 = Second digit of year read
q11 = Third digit of year read
q12 = Fourth digit of year read (Accept state)

Transition Table:
| State | DIGIT [0-9] | Hyphen [-] | ALPHA [a-zA-Z] | Other |
|-------|-------------|------------|----------------|-------|
| q0    | q1          | -          | -              | -     |
| q1    | q2          | q3         | -              | -     |
| q2    | -           | q3         | -              | -     |
| q3    | -           | -          | q4             | -     |
| q4    | -           | -          | q5             | -     |
| q5    | -           | -          | q6             | -     |
| q6    | -           | q8         | q7             | -     |
| q7    | -           | q8         | q7             | -     |
| q8    | q9          | -          | -              | -     |
| q9    | q10         | -          | -              | -     |
| q10   | q11         | -          | -              | -     |
| q11   | q12         | -          | -              | -     |
| q12   | -           | -          | -              | -     |

Note: Similar DFAs exist for patterns with separators / and . (forward slash and dot)
The structure remains the same, only the separator symbol changes in transitions.


LOGIC BEHIND THE RULES:
------------------------
1. Pattern Matching and Extraction:
   Each rule uses sscanf() to extract day, month, and year components from the matched text.
   For numeric formats, it extracts integers directly.
   For textual month formats, it extracts the month name as a string.

2. Month Name Processing:
   The month_name_to_number() function converts textual month names to numeric values (1-12).
   It supports abbreviated forms (Jan, Feb, Mar) and converts input to lowercase for case-insensitive matching.
   Returns -1 if the month name is invalid.

3. Date Validation Logic:
   The validate_date() function performs three levels of validation:
   a. Year validation: Checks if year is between 1900 and 2100
   b. Month validation: Ensures month is between 1 and 12
   c. Day validation: Checks if day is valid for the given month

4. Leap Year Handling:
   The is_leap_year() function determines if a year is a leap year using the rule:
   A year is leap if (divisible by 4 AND not divisible by 100) OR (divisible by 400)
   February gets 29 days in leap years instead of 28.

5. Days in Month Validation:
   An array stores maximum days for each month: {31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31}
   The validation adjusts February to 29 days for leap years.
   Ensures the day value does not exceed the maximum for that month.

6. Output and Error Handling:
   Valid dates are formatted and displayed with day, month, and year information.
   Invalid dates trigger error messages indicating the type of failure (invalid format, out of range, invalid month name).


QUESTION 2: SQL QUERY COUNTER (DDL & DML)

LANGUAGE/DFA DESCRIPTION:

The program recognizes SQL keywords that begin DDL and DML queries and counts their occurrences.

Regular Expressions Used:
1. "CREATE"[ \t\n] - Matches CREATE keyword followed by space, tab, or newline
2. "ALTER"[ \t\n] - Matches ALTER keyword followed by whitespace
3. "DROP"[ \t\n] - Matches DROP keyword followed by whitespace
4. "TRUNCATE"[ \t\n] - Matches TRUNCATE keyword followed by whitespace
5. "RENAME"[ \t\n] - Matches RENAME keyword followed by whitespace
6. "SELECT"[ \t\n] - Matches SELECT keyword followed by whitespace
7. "INSERT"[ \t\n] - Matches INSERT keyword followed by whitespace
8. "UPDATE"[ \t\n] - Matches UPDATE keyword followed by whitespace
9. "DELETE"[ \t\n] - Matches DELETE keyword followed by whitespace
10. "MERGE"[ \t\n] - Matches MERGE keyword followed by whitespace
11. .|\n - Matches any other character or newline (ignored)


DFA TRANSITION TABLES:

DFA for SQL Keyword Recognition (Example: CREATE)

States:
q0 = Start state
q1 = 'C' read
q2 = 'CR' read
q3 = 'CRE' read
q4 = 'CREA' read
q5 = 'CREAT' read
q6 = 'CREATE' read
q7 = 'CREATE' + whitespace (Accept state)

Transition Table for CREATE:
| State | C   | R   | E   | A   | T   | Whitespace [ \t\n] | Other |
|-------|-----|-----|-----|-----|-----|--------------------|-------|
| q0    | q1  | -   | -   | -   | -   | -                  | -     |
| q1    | -   | q2  | -   | -   | -   | -                  | -     |
| q2    | -   | -   | q3  | -   | -   | -                  | -     |
| q3    | -   | -   | -   | q4  | -   | -                  | -     |
| q4    | -   | -   | -   | -   | q5  | -                  | -     |
| q5    | -   | -   | q6  | -   | -   | -                  | -     |
| q6    | -   | -   | -   | -   | -   | q7                 | -     |
| q7    | -   | -   | -   | -   | -   | -                  | -     |

Note: Due to case-insensitive option, each letter transition accepts both uppercase and lowercase.


DFA for SELECT (Example DML):

States:
q0 = Start state
q1 = 'S' read
q2 = 'SE' read
q3 = 'SEL' read
q4 = 'SELE' read
q5 = 'SELEC' read
q6 = 'SELECT' read
q7 = 'SELECT' + whitespace (Accept state)

Transition Table for SELECT:
| State | S   | E   | L   | C   | T   | Whitespace [ \t\n] | Other |
|-------|-----|-----|-----|-----|-----|--------------------|-------|
| q0    | q1  | -   | -   | -   | -   | -                  | -     |
| q1    | -   | q2  | -   | -   | -   | -                  | -     |
| q2    | -   | -   | q3  | -   | -   | -                  | -     |
| q3    | -   | q4  | -   | -   | -   | -                  | -     |
| q4    | -   | -   | -   | q5  | -   | -                  | -     |
| q5    | -   | -   | -   | -   | q6  | -                  | -     |
| q6    | -   | -   | -   | -   | -   | q7                 | -     |
| q7    | -   | -   | -   | -   | -   | -                  | -     |

Note: Similar DFAs exist for all other keywords (ALTER, DROP, TRUNCATE, RENAME, INSERT, UPDATE, DELETE, MERGE)
Each follows the same pattern: match letters sequentially, then require whitespace.



QUESTION 3: ARITHMETIC EXPRESSION VALIDATOR

LOGIC BEHIND THE RULES:

1. Case-Insensitive Matching:
   The option case-insensitive is enabled using %option case-insensitive.
   This allows the program to match SQL keywords regardless of their case (CREATE, create, CrEaTe all match).

2. DDL Categories (Data Definition Language):
   Five keywords are classified as DDL: CREATE, ALTER, DROP, TRUNCATE, RENAME.
   These commands define or modify the database structure (tables, schemas, indexes).
DFA TRANSITION TABLES:
----------------------




DFA 1: For IDENTIFIER pattern: {LETTER}({LETTER}|{DIGIT}|_)*

States:
q0 = Start state
q1 = First letter read (Accept state, can also loop)

Transition Table:
| State | LETTER [a-zA-Z] | DIGIT [0-9] | Underscore [_] | Other |
|-------|-----------------|-------------|----------------|-------|
| q0    | q1              | -           | -              | -     |
| q1    | q1              | q1          | q1             | -     |

Explanation: After reading one letter, the identifier can continue with any combination of letters, digits, or underscores.


DFA 2: For NUMBER pattern: {DIGIT}+(\.{DIGIT}+)?

States:
q0 = Start state
q1 = At least one digit read (Accept state)
q2 = Decimal point after digits read
q3 = Digits after decimal point (Accept state)

Transition Table:
| State | DIGIT [0-9] | Dot [.]  | Other |
|-------|-------------|----------|-------|
| q0    | q1          | -        | -     |
| q1    | q1          | q2       | -     |
| q2    | q3          | -        | -     |
| q3    | q3          | -        | -     |

Explanation: 
- q1 is accept state for integers (e.g., 42, 100)
- q3 is accept state for floating-point numbers (e.g., 3.14, 0.5)


DFA 3: For Single Character Operators (+, -, *, /, %, ^)

States:
q0 = Start state
q1 = Operator read (Accept state)

Transition Table:
| State | + | - | * | / | % | ^ | Other |
|-------|---|---|---|---|---|---|-------|
| q0    | q1| q1| q1| q1| q1| q1| -     |
| q1    | - | - | - | - | - | - | -     |

Explanation: Each operator is recognized in a single transition.


DFA 4: For Parentheses

States:
q0 = Start state
q1 = Left parenthesis read (Accept state)
q2 = Right parenthesis read (Accept state)

Transition Table:
| State | Left Paren [(] | Right Paren [)] | Other |
|-------|----------------|-----------------|-------|
| q0    | q1             | q2              | -     |
| q1    | -              | -               | -     |
| q2    | -              | -               | -     |

Explanation: Parentheses are single-character tokens. The validation logic (counting) happens in the action code.


DFA 5: For WHITESPACE pattern: [ \t\n]+

States:
q0 = Start state
q1 = At least one whitespace character read (Accept state)

Transition Table:
| State | Space [ ] | Tab [\t] | Newline [\n] | Other |
|-------|-----------|----------|--------------|-------|
| q0    | q1        | q1       | q1           | -     |
| q1    | q1        | q1       | q1           | -     |

Explanation: One or more consecutive whitespace characters are matched and ignored.


Combined DFA Operation:
-----------------------
The lexer processes input by attempting to match the longest possible token.
Priority is given based on the order of rules in the LEX file:
1. First try to match IDENTIFIER
2. Then try to match NUMBER
3. Then try operators and parentheses
4. Then match and ignore whitespace
5. Any other character is invalid


   Each match increments ddl_count and total_queries.

3. DML Categories (Data Manipulation Language):
   Five keywords are classified as DML: SELECT, INSERT, UPDATE, DELETE, MERGE.
   These commands manipulate data within the database tables.
   Each match increments dml_count and total_queries.

4. Whitespace Requirement:
   Each pattern requires a space, tab, or newline after the keyword.
   This prevents false matches (e.g., "SELECTION" won't match "SELECT").
   Ensures only complete SQL keywords at the start of queries are counted.

5. Input Handling:
   The program can read from a file (if filename provided as argument) or from standard input.
   It processes all input and counts all occurrences of the specified keywords.

6. Summary Report:
   After processing all input, the program displays:
   Total number of queries found
   Count of DDL queries
   Count of DML queries
   This provides a statistical overview of the SQL file.

7. Character Ignoring:
   The catch-all rule (.|\n) ignores all characters that are not part of the recognized keywords.
   This allows the program to skip over query content, focusing only on the identifying keywords.



LANGUAGE/DFA DESCRIPTION:

The program recognizes and validates arithmetic expressions containing identifiers, numbers, operators, and parentheses.

Regular Expressions Used:
1. {IDENTIFIER} = {LETTER}({LETTER}|{DIGIT}|_)*
   Matches variable names starting with a letter, followed by any combination of letters, digits, or underscores

2. {NUMBER} = {DIGIT}+(\.{DIGIT}+)?
   Matches integers or floating-point numbers (e.g., 42, 3.14)

3. "+" - Matches addition operator
4. "-" - Matches subtraction operator
5. "*" - Matches multiplication operator
6. "/" - Matches division operator
7. "%" - Matches modulo operator
8. "^" - Matches exponentiation operator
9. "(" - Matches left parenthesis
10. ")" - Matches right parenthesis
11. {WHITESPACE} = [ \t\n]+ - Matches and ignores spaces, tabs, and newlines
12. . - Matches any invalid character

Definitions:
DIGIT = [0-9] represents any digit
LETTER = [a-zA-Z] represents any letter (uppercase or lowercase)


LOGIC BEHIND THE RULES:

1. Identifier Recognition:
   Identifiers must start with a letter and can contain letters, digits, and underscores.
   Examples: x, var1, sum_total, result_value
   The add_identifier() function tracks each unique identifier and counts its occurrences.

2. Number Recognition:
   Supports both integers (42, 100) and floating-point numbers (3.14, 0.5).
   Numbers are recognized but not stored (only printed during parsing).

3. Operator Tracking:
   Six arithmetic operators are supported: +, -, *, /, %, ^
   The add_operator() function counts occurrences of each operator type.
   This allows analysis of which operations are used in the expression.

4. Parenthesis Validation:
   Left parenthesis '(' increments paren_count
   Right parenthesis ')' decrements paren_count
   The counter must never go negative (indicates unmatched closing parenthesis).
   At the end of parsing, paren_count must be zero for balanced parentheses.

5. Expression Validation:
   The program uses a flag is_valid (initially set to 1).
   If an invalid character is encountered, is_valid is set to 0.
   If paren_count becomes negative during parsing, is_valid is set to 0.
   After parsing, if paren_count is not zero, is_valid is set to 0.

6. Data Structures:
   Two arrays store information:
   a. identifiers array: stores unique identifier names and their occurrence counts
   b. operators array: stores unique operators and their occurrence counts
   Both use a simple linear search to check for existing entries before adding new ones.

7. Results Output:
   If the expression is valid, the program displays:
   List of all identifiers with their occurrence counts
   List of all operators with their occurrence counts
   Number of matching parenthesis pairs
   If invalid, it displays an error message.

8. Whitespace Handling:
   Spaces, tabs, and newlines are ignored during parsing.
   This allows flexible formatting of expressions (e.g., "a + b" and "a+b" are both valid).

9. Error Detection:
   Invalid characters trigger error messages and mark the expression as invalid.
   Unmatched parentheses are detected both during parsing and after completion.
   This ensures comprehensive validation of expression syntax.

