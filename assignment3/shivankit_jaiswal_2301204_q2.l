%{
#include <stdio.h>
#include <string.h>
#include <ctype.h>

int ddl_count = 0;
int dml_count = 0;
int total_queries = 0;

// DDL keywords: CREATE, ALTER, DROP, TRUNCATE, RENAME
// DML keywords: SELECT, INSERT, UPDATE, DELETE, MERGE

void to_upper(char *str) {
    for(int i = 0; str[i]; i++) {
        str[i] = toupper(str[i]);
    }
}
%}

%option noyywrap
%option case-insensitive

%%

"CREATE"[ \t\n]   { 
    ddl_count++; 
    total_queries++;
    printf("DDL Query found: CREATE\n");
}

"ALTER"[ \t\n]    { 
    ddl_count++; 
    total_queries++;
    printf("DDL Query found: ALTER\n");
}

"DROP"[ \t\n]     { 
    ddl_count++; 
    total_queries++;
    printf("DDL Query found: DROP\n");
}

"TRUNCATE"[ \t\n] { 
    ddl_count++; 
    total_queries++;
    printf("DDL Query found: TRUNCATE\n");
}

"RENAME"[ \t\n]   { 
    ddl_count++; 
    total_queries++;
    printf("DDL Query found: RENAME\n");
}

"SELECT"[ \t\n]   { 
    dml_count++; 
    total_queries++;
    printf("DML Query found: SELECT\n");
}

"INSERT"[ \t\n]   { 
    dml_count++; 
    total_queries++;
    printf("DML Query found: INSERT\n");
}

"UPDATE"[ \t\n]   { 
    dml_count++; 
    total_queries++;
    printf("DML Query found: UPDATE\n");
}

"DELETE"[ \t\n]   { 
    dml_count++; 
    total_queries++;
    printf("DML Query found: DELETE\n");
}

"MERGE"[ \t\n]    { 
    dml_count++; 
    total_queries++;
    printf("DML Query found: MERGE\n");
}

.|\n              { /* Ignore other characters */ }

%%

int main(int argc, char *argv[]) {
    FILE *file;
    
    printf("\n");
    printf("   SQL QUERY COUNTER (DDL & DML)   \n");
    printf("\n");
    
    if (argc > 1) {
        file = fopen(argv[1], "r");
        if (!file) {
            printf("error: Cannnot open file '%s'\n", argv[1]);
            return 1;
        }
        printf("reading sql queries from: %s\n\n", argv[1]);
        yyin = file;
    } else {
        printf("Usage: %s <sql_file>\n", argv[0]);
        printf("Or enter SQL queries (Ctrl+Z to end):\n\n");
    }
    
    yylex();
    
    if (argc > 1) {
        fclose(file);
    }
    
    printf("\n");
    printf("            SUMMARY REPORT              \n");
    printf("\n");
    printf("Total Queries Found : %d\n", total_queries);
    printf("DDL Queries         : %d\n", ddl_count);
    printf("DML Queries         : %d\n", dml_count);
    printf("\n");
    
    return 0;
}
