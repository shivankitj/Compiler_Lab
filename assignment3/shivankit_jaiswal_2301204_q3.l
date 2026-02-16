%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAX_IDENTIFIERS 100
#define MAX_OPERATORS 100
#define MAX_STACK 1000

typedef struct{
    char name[50];
    int count;
} Identifier;

typedef struct {
    char op[3];
    int count;
} Operator;


typedef struct {
    char data[MAX_STACK];
    int top;
} Stack;

Stack paren_stack;
Identifier identifiers[MAX_IDENTIFIERS];
Operator operators[MAX_OPERATORS];
int id_count = 0;
int op_count = 0;
int paren_count = 0;
int is_valid = 1;

typedef enum {
    TOKEN_NONE,
    TOKEN_OPERAND,    // identifier or number
    TOKEN_OPERATOR,   // +, -, *, /, %, ^
    TOKEN_LPAREN,     // (
    TOKEN_RPAREN      // )
} TokenType;

TokenType last_token = TOKEN_NONE;
int token_count = 0;


void init_stack() {
    paren_stack.top = -1;
}

int is_empty() {
    return paren_stack.top == -1;
}

void push(char c) {
    if (paren_stack.top < MAX_STACK - 1) {
        paren_stack.data[++paren_stack.top] = c;
    }
}

char pop() {
    if (!is_empty()) {
        return paren_stack.data[paren_stack.top--];
    }
    return '\0';
}

char peek() {
    if (!is_empty()) {
        return paren_stack.data[paren_stack.top];
    }
    return '\0';
}


void validate_token_sequence(TokenType current_token, char *token_text) {
    if (!is_valid) return;
    
    token_count++;
    
    // Check valid transitions
    switch(last_token) {
        case TOKEN_NONE:  // Start of expression
            if (current_token != TOKEN_OPERAND && current_token != TOKEN_LPAREN) {
                printf("ERROR: Expression must start with an operand or '('\n");
                is_valid = 0;
            }
            break;
            
        case TOKEN_OPERAND:  // After identifier/number
            if (current_token != TOKEN_OPERATOR && current_token != TOKEN_RPAREN) {
                printf("ERROR: Expected operator or ')' after operand\n");
                is_valid = 0;
            }
            break;
            
        case TOKEN_OPERATOR:  // After operator
            if (current_token != TOKEN_OPERAND && current_token != TOKEN_LPAREN) {
                printf("ERROR: Expected operand or '(' after operator\n");
                is_valid = 0;
            }
            break;
            
        case TOKEN_LPAREN:  // After (
            if (current_token != TOKEN_OPERAND && current_token != TOKEN_LPAREN) {
                printf("ERROR: Expected operand or '(' after '('\n");
                is_valid = 0;
            }
            break;
            
        case TOKEN_RPAREN:  // After )
            if (current_token != TOKEN_OPERATOR && current_token != TOKEN_RPAREN) {
                printf("ERROR: Expected operator or ')' after ')'\n");
                is_valid = 0;
            }
            break;
    }
    
    last_token = current_token;
}

void add_identifier(char *name) {
    for (int i = 0; i < id_count; i++) {
        if (strcmp(identifiers[i].name, name) == 0) {
            identifiers[i].count++;
            return;
        }
    }
    if (id_count < MAX_IDENTIFIERS) {
        strcpy(identifiers[id_count].name, name);
        identifiers[id_count].count = 1;
        id_count++;
    }
}

void add_operator(char *op) {
    for (int i = 0; i < op_count; i++) {
        if (strcmp(operators[i].op, op) == 0) {
            operators[i].count++;
            return;
        }
    }
    if (op_count < MAX_OPERATORS) {
        strcpy(operators[op_count].op, op);
        operators[op_count].count = 1;
        op_count++;
    }
}

void print_results() {
    printf("\n");
    printf("ARITHMETIC EXPRESSION ANALYSIS\n");
    printf("\n");
    
    if (is_valid) {
        printf("✓ Valid arithmetic expression!\n\n");
        
        printf("IDENTIFIERS FOUND:\n");
        if (id_count == 0) {
            printf("  No identifiers found.\n");
        } else {
            for (int i = 0; i < id_count; i++) {
                printf("  %s : appears %d time(s)\n", 
                       identifiers[i].name, identifiers[i].count);
            }
        }
        
        printf("\nOPERATORS FOUND:\n");
        if (op_count == 0) {
            printf("  No operators found.\n");
        } else {
            for (int i = 0; i < op_count; i++) {
                printf("  '%s' : appears %d time(s)\n", 
                       operators[i].op, operators[i].count);
            }
        }
        
        printf("\nPARENTHESES:\n");
        printf("  Matching pairs: %d\n", paren_count);
    } else {
        printf("✗ Invalid arithmetic expression!\n");
    }
    
    printf("\n\n");
}
%}

%option noyywrap

DIGIT       [0-9]
LETTER      [a-zA-Z]
IDENTIFIER  {LETTER}({LETTER}|{DIGIT}|_)*
NUMBER      {DIGIT}+(\.{DIGIT}+)?
WHITESPACE  [ \t\n]+

%%

{IDENTIFIER}    { 
    validate_token_sequence(TOKEN_OPERAND, yytext);
    if (is_valid) {
        add_identifier(yytext);
        printf("Identifier: %s\n", yytext);
    }
}

{NUMBER}        { 
    validate_token_sequence(TOKEN_OPERAND, yytext);
    if (is_valid) {
        printf("Number: %s\n", yytext);
    }
}

"+"             { 
    validate_token_sequence(TOKEN_OPERATOR, "+");
    if (is_valid) {
        add_operator("+");
        printf("Operator: +\n");
    }
}

"-"             { 
    validate_token_sequence(TOKEN_OPERATOR, "-");
    if (is_valid) {
        add_operator("-");
        printf("Operator: -\n");
    }
}

"*"             { 
    validate_token_sequence(TOKEN_OPERATOR, "*");
    if (is_valid) {
        add_operator("*");
        printf("Operator: *\n");
    }
}

"/"             { 
    validate_token_sequence(TOKEN_OPERATOR, "/");
    if (is_valid) {
        add_operator("/");
        printf("Operator: /\n");
    }
}

"%"             { 
    validate_token_sequence(TOKEN_OPERATOR, "%");
    if (is_valid) {
        add_operator("%");
        printf("Operator: %%\n");
    }
}

"^"             { 
    validate_token_sequence(TOKEN_OPERATOR, "^");
    if (is_valid) {
        add_operator("^");
        printf("Operator: ^\n");
    }
}

"("             { 
    validate_token_sequence(TOKEN_LPAREN, "(");
    if (is_valid) {
        push('(');
        printf("Left Parenthesis: '('\n");
    }
}

")"             { 
    validate_token_sequence(TOKEN_RPAREN, ")");
    if (is_valid) {
        if (is_empty()) {
            printf("ERROR: Unmatched closing parenthesis!\n");
            is_valid = 0;
        } else {
            pop();
            paren_count++;  // Count matched pairs
            printf("Right Parenthesis: ')'\n");
        }
    }
}

{WHITESPACE}    { /* Ignore whitespace */ }

.               { 
    printf("ERROR: Invalid character '%s'\n", yytext);
    is_valid = 0;
}

%%

int main() {
    printf("\n");
    printf("\n");
    printf("  ARITHMETIC EXPRESSION VALIDATOR\n");
    printf("\n");
    printf("\nSupported operators: + - * / %% ^\n");
    printf("Identifiers: variables (e.g., x, var1, sum_total)\n");
    printf("Numbers: integers and floating-point\n");
    printf("Parentheses: ( )\n\n");
    printf("Enter an arithmetic expression:\n");
    
    init_stack();
    
    yylex();
    
    // Final validation checks
    if (is_valid) {
        // Check if there are unmatched opening parentheses
        if (!is_empty()) {
            printf("\nERROR: Unmatched opening parenthesis!\n");
            is_valid = 0;
        }
        
        // Check if expression ends with an operator
        if (last_token == TOKEN_OPERATOR || last_token == TOKEN_LPAREN) {
            printf("\nERROR: Expression cannot end with an operator or '('!\n");
            is_valid = 0;
        }
        
        // Check if expression is empty
        if (token_count == 0) {
            printf("\nERROR: Empty expression!\n");
            is_valid = 0;
        }
    }
    
    print_results();
    
    return 0;
}
