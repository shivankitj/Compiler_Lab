# Question 3: Arithmetic Expression Validator
## Assignment 3 - Compiler Lab

---

## Problem Statement
Write a LEX program to recognize a valid arithmetic expression and identify the identifiers and operators present. Use appropriate data structures for validation.

---

## Solution Approach

### Data Structures Used

#### 1. **Stack for Parentheses Validation**
```c
typedef struct {
    char data[MAX_STACK];
    int top;
} Stack;
```
- **Purpose**: Track opening parentheses to ensure proper matching
- **Operations**: 
  - `push()` - Add opening parenthesis to stack
  - `pop()` - Remove when matching closing parenthesis found
  - `is_empty()` - Check if all parentheses are matched
  - `peek()` - View top element without removing

#### 2. **Identifier Storage**
```c
typedef struct {
    char name[50];
    int count;
} Identifier;
```
- Stores unique identifiers and their occurrence count

#### 3. **Operator Storage**
```c
typedef struct {
    char op[3];
    int count;
} Operator;
```
- Stores unique operators and their occurrence count

---

## DFA (Deterministic Finite Automaton) for Token Sequence Validation

### States

1. **TOKEN_NONE** - Initial state (start of expression)
2. **TOKEN_OPERAND** - After identifier or number
3. **TOKEN_OPERATOR** - After arithmetic operator (+, -, *, /, %, ^)
4. **TOKEN_LPAREN** - After opening parenthesis '('
5. **TOKEN_RPAREN** - After closing parenthesis ')'

### State Transitions

```
Start State: TOKEN_NONE
Accept States: TOKEN_OPERAND, TOKEN_RPAREN
```

#### Transition Table

| Current State    | Valid Next States          | Description                          |
|------------------|----------------------------|--------------------------------------|
| TOKEN_NONE       | OPERAND, LPAREN            | Expression must start with operand or '(' |
| TOKEN_OPERAND    | OPERATOR, RPAREN           | After operand, expect operator or ')' |
| TOKEN_OPERATOR   | OPERAND, LPAREN            | After operator, expect operand or '(' |
| TOKEN_LPAREN     | OPERAND, LPAREN            | After '(', expect operand or another '(' |
| TOKEN_RPAREN     | OPERATOR, RPAREN           | After ')', expect operator or another ')' |

### DFA Diagram (State Transitions)

```
        [START] TOKEN_NONE
              |
              | operand/`(`
              v
    +-----> TOKEN_OPERAND <------+
    |         |                  |
    |         | operator/`)`      | operand
    |         v                  |
    |   TOKEN_OPERATOR ----------+
    |         |
    |         | operand/`(`
    |         v
    +------ TOKEN_LPAREN --------+
              |                  |
              | operand/`(`       |
              +------------------+
              
    TOKEN_RPAREN -----> operator/`)` -----> [ACCEPT if balanced]
```

---

## Validation Logic

### 1. **Token Sequence Validation**
- Each token is validated against the previous token type
- Invalid transitions result in immediate error reporting
- Examples:
  - ✗ `+a` - Cannot start with operator
  - ✗ `a+` - Cannot end with operator
  - ✓ `a+b` - Valid sequence: OPERAND → OPERATOR → OPERAND

### 2. **Parentheses Matching (Stack-Based)**
- Opening `(` is pushed onto stack
- Closing `)` pops from stack and validates match
- At end of expression:
  - Stack must be empty (all parentheses matched)
  - Error if unmatched opening parentheses remain
- Examples:
  - ✓ `(a+b)` - 1 matched pair
  - ✗ `(a+b` - Unmatched opening
  - ✗ `a+b)` - Unmatched closing

### 3. **End-of-Expression Validation**
- Must end in accept state: TOKEN_OPERAND or TOKEN_RPAREN
- Cannot end with: TOKEN_OPERATOR or TOKEN_LPAREN
- Expression cannot be empty

---

## Supported Elements

### Operators
- Addition: `+`
- Subtraction: `-`
- Multiplication: `*`
- Division: `/`
- Modulus: `%`
- Exponentiation: `^`

### Operands
- **Identifiers**: `[a-zA-Z][a-zA-Z0-9_]*`
  - Examples: `x`, `var1`, `sum_total`
- **Numbers**: `[0-9]+(\.[0-9]+)?`
  - Integers: `10`, `42`
  - Floating-point: `3.14`, `2.5`

### Parentheses
- Opening: `(`
- Closing: `)`

---

## Test Cases

### Valid Expressions
| Expression | Description | Identifiers | Operators | Parentheses |
|------------|-------------|-------------|-----------|-------------|
| `a` | Single identifier | a | - | 0 |
| `a+b` | Simple addition | a, b | + | 0 |
| `(a+b)*c` | With parentheses | a, b, c | +, * | 1 |
| `a+b*c-d/e` | Multiple operators | a, b, c, d, e | +, *, -, / | 0 |
| `((a+b)*(c-d))` | Nested parentheses | a, b, c, d | +, *, - | 3 |
| `10+20*3.5` | With numbers | - | +, * | 0 |

### Invalid Expressions
| Expression | Error Reason |
|------------|--------------|
| `a+` | Ends with operator |
| `+a` | Starts with operator |
| `(a+b` | Unmatched opening parenthesis |
| `a+b)` | Unmatched closing parenthesis |
| `a++b` | Adjacent operators |
| `ab` | Adjacent operands without operator |
| `` | Empty expression |

---

## Time Complexity Analysis

- **Token Recognition**: O(n) - Single pass through input
- **Stack Operations**: O(1) - Push/pop operations
- **Identifier/Operator Storage**: O(n) - Linear search for duplicates
- **Overall Complexity**: O(n) where n is the number of tokens

---

## Space Complexity

- **Stack**: O(d) where d is maximum nesting depth
- **Identifier Array**: O(i) where i is number of unique identifiers
- **Operator Array**: O(o) where o is number of unique operators (max 6)
- **Overall**: O(n) in worst case

---

## Implementation Highlights

1. **Lexical Analysis**: LEX automatically generates DFA for pattern matching
2. **Semantic Validation**: Custom validation logic ensures syntactic correctness
3. **Error Detection**: Immediate feedback on invalid token sequences
4. **Statistics Collection**: Tracks and displays identifier/operator frequencies

---

## Compilation and Execution

```bash
# Compile
flex shivankit_jaiswal_2301204_q3.l
gcc lex.yy.c -o q3 -lfl

# Run
./q3
# Enter expression when prompted
```

---

## Author
Shivankit Jaiswal (2301204)  
Assignment 3 - Compiler Lab  
Date: February 16, 2026
