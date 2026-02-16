# Assignment 3 - Compiler Lab


## Questions and Solutions


### Question 3: Arithmetic Expression Validator ⭐
**File**: `shivankit_jaiswal_2301204_q3.l`  
**Executable**: `q3`  
**Documentation**: [Q3_DOCUMENTATION.md](Q3_DOCUMENTATION.md)

Validates arithmetic expressions using **stack-based validation** and **DFA state transitions**.

#### Key Features:
- ✓ Token sequence validation using DFA
- ✓ Parentheses matching using stack
- ✓ Identifier and operator frequency tracking
- ✓ Comprehensive error detection

#### Data Structures:
1. **Stack** - For parentheses validation
2. **Identifier array** - Track unique identifiers
3. **Operator array** - Track unique operators
4. **DFA states** - Validate token sequences

#### Supported Elements:
- **Operators**: `+`, `-`, `*`, `/`, `%`, `^`
- **Operands**: Identifiers and numbers (integers/floating-point)
- **Parentheses**: `(` and `)`

#### Usage:
```bash
./q3
# Enter expression: (a+b)*c
```

For detailed DFA explanation and validation logic, see [Q3_DOCUMENTATION.md](Q3_DOCUMENTATION.md).

---

## Compilation Instructions

### Compile all programs:
```bash
# Question 1
flex shivankit_jaiswal_2301204_q1.l
gcc lex.yy.c -o q1.out -lfl

# Question 2
flex shivankit_jaiswal_2301204_q2.l
gcc lex.yy.c -o q2.out -lfl

# Question 3
flex shivankit_jaiswal_2301204_q3.l
gcc lex.yy.c -o q3 -lfl
```

---

## Files Structure

```
assignment3/
├── README.md                           # This file
├── Q3_DOCUMENTATION.md                 # Detailed Q3 documentation with DFA
├── shivankit_jaiswal_2301204_q1.l     # Date validator
├── shivankit_jaiswal_2301204_q2.l     # SQL tokenizer
├── shivankit_jaiswal_2301204_q3.l     # Arithmetic expression validator
├── q1.out                              # Q1 executable
├── q2.out                              # Q2 executable
├── q3                                  # Q3 executable
├── test_dates.txt                      # Test input for Q1
├── sample_queries.sql                  # Test input for Q2
├── lex.yy.c                            # Generated LEX C code
└── REPORT_A3.docx                      # Assignment report
```

---

## Technical Details

### Question 3 - DFA State Machine

The arithmetic expression validator uses a 5-state DFA:

```
States: {NONE, OPERAND, OPERATOR, LPAREN, RPAREN}

Transitions:
- NONE → {OPERAND, LPAREN}
- OPERAND → {OPERATOR, RPAREN}
- OPERATOR → {OPERAND, LPAREN}
- LPAREN → {OPERAND, LPAREN}
- RPAREN → {OPERATOR, RPAREN}

Accept States: {OPERAND, RPAREN}
Reject: Invalid sequences, unmatched parentheses
```

See [Q3_DOCUMENTATION.md](Q3_DOCUMENTATION.md) for complete details.

---

## Contact
For questions or clarifications, please contact:  
**Shivankit Jaiswal** - Roll No. 2301204
