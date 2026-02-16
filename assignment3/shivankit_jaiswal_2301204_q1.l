%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>

int day, month, year;
char month_name[20];
int is_valid = 0;


int is_leap_year(int y) {
    return ((y % 4 == 0 && y % 100 != 0) || (y % 400 == 0));
}


int validate_date(int d, int m, int y) {
    if (y < 1900 || y > 2100) return 0;
    if (m < 1 || m > 12) return 0;
    
    int days_in_month[] = {31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31};
    
    if (is_leap_year(y)) {
        days_in_month[1] = 29;
    }
    
    if (d < 1 || d > days_in_month[m-1]) return 0;
    
    return 1;
}


int month_name_to_number(char *name) {
    char *months[] = {"jan", "feb", "mar", "apr", "may", "jun", 
                      "jul", "aug", "sep", "oct", "nov", "dec"};
    char lower_name[20];
    int i;
    
    // Convert to lowercase
    for (i = 0; name[i]; i++) {
        lower_name[i] = tolower(name[i]);
    }
    lower_name[i] = '\0';
    
    for (i = 0; i < 12; i++) {
        if (strncmp(lower_name, months[i], 3) == 0) {
            return i + 1;
        }
    }
    return -1;
}

void print_date_info() {
    printf("\n=== Valid Date Found ===\n");
    printf("Day   : %02d\n", day);
    if (strlen(month_name) > 0) {
        printf("Month : %s (Month Number: %d)\n", month_name, month);
    } else {
        printf("Month : %02d\n", month);
    }
    printf("Year  : %04d\n", year);
    printf("\n");
}
%}

DIGIT [0-9]
ALPHA [a-zA-Z]

%%

{DIGIT}{1,2}[-]{DIGIT}{1,2}[-]{DIGIT}{4} {
    /* Format: dd-mm-yyyy */
    sscanf(yytext, "%d-%d-%d", &day, &month, &year);
    month_name[0] = '\0';
    
    if (validate_date(day, month, year)) {
        is_valid = 1;
        print_date_info();
    } else {
        printf("\nInvalid date: %s\n", yytext);
        printf("Date validation failed (out of range).\n");
    }
}

{DIGIT}{1,2}[/]{DIGIT}{1,2}[/]{DIGIT}{4} {
    /* Format: dd/mm/yyyy */
    sscanf(yytext, "%d/%d/%d", &day, &month, &year);
    month_name[0] = '\0';
    
    if (validate_date(day, month, year)) {
        is_valid = 1;
        print_date_info();
    } else {
        printf("\nInvalid date: %s\n", yytext);
        printf("Date validation failed (out of range).\n");
    }
}

{DIGIT}{1,2}[.]{DIGIT}{1,2}[.]{DIGIT}{4} {
    /* Format: dd.mm.yyyy */
    sscanf(yytext, "%d.%d.%d", &day, &month, &year);
    month_name[0] = '\0';
    
    if (validate_date(day, month, year)) {
        is_valid = 1;
        print_date_info();
    } else {
        printf("\nInvalid date: %s\n", yytext);
        printf("Date validation failed (out of range).\n");
    }
}

{DIGIT}{1,2}[-]{ALPHA}{3,9}[-]{DIGIT}{4} {
    /* Format: dd-mmm-yyyy or dd-month-yyyy */
    char temp_month[20];
    sscanf(yytext, "%d-%[^-]-%d", &day, temp_month, &year);
    strcpy(month_name, temp_month);
    
    month = month_name_to_number(temp_month);
    
    if (month == -1) {
        printf("\nInvalid date: %s\n", yytext);
        printf("Invalid month name.\n");
    } else if (validate_date(day, month, year)) {
        is_valid = 1;
        print_date_info();
    } else {
        printf("\nInvalid date: %s\n", yytext);
        printf("Date validation failed (out of range).\n");
    }
}

{DIGIT}{1,2}[/]{ALPHA}{3,9}[/]{DIGIT}{4} {
    /* Format: dd/mmm/yyyy or dd/month/yyyy */
    char temp_month[20];
    sscanf(yytext, "%d/%[^/]/%d", &day, temp_month, &year);
    strcpy(month_name, temp_month);
    
    month = month_name_to_number(temp_month);
    
    if (month == -1) {
        printf("\nInvalid date: %s\n", yytext);
        printf("Invalid month name.\n");
    }else if (validate_date(day, month, year)) {
        is_valid = 1;
        print_date_info();
    }else {
        printf("\nInvalid date: %s\n", yytext);
        printf("Date validation failed (out of range).\n");
    }
}

{DIGIT}{1,2}[.]{ALPHA}{3,9}[.]{DIGIT}{4} {
    /* Format: dd.mmm.yyyy or dd.month.yyyy */
    char temp_month[20];
    sscanf(yytext, "%d.%[^.].", &day, temp_month);
    sscanf(yytext, "%*d.%*[^.].%d", &year);
    strcpy(month_name, temp_month);
    
    month = month_name_to_number(temp_month);
    
    if (month == -1) {
        printf("\nInvalid date: %s\n", yytext);
        printf("Invalid month name.\n");
    }else if (validate_date(day, month, year)) {
        is_valid = 1;
        print_date_info();
    }else {
        printf("\nInvalid date: %s\n", yytext);
        printf("Date validation failed (out of range).\n");
    }
}

[ \t\n]+ { /* Ignore whitespace */ }

. {
    printf("\nInvalid input: '%s'\n", yytext);
    printf("Not a recognized date format.\n");
}
%%

int yywrap() {
    return 1;
}

int main() {
    printf("\n");
    printf("     DATE VALIDATION PROGRAM (LEX)     \n");
    printf("\n");
    printf("\nSupported date formats:\n");
    printf("  - dd-mm-yyyy  (e.g., 25-12-2023)\n");
    printf("  - dd/mm/yyyy  (e.g., 25/12/2023)\n");
    printf("  - dd.mm.yyyy  (e.g., 25.12.2023)\n");
    printf("  - dd-mmm-yyyy (e.g., 25-Dec-2023)\n");
    printf("  - dd/mmm/yyyy (e.g., 25/Dec/2023)\n");
    printf("  - dd.mmm.yyyy (e.g., 25.Dec.2023)\n");
    printf("\nEnter a date (or Ctrl+Z to exit): ");
    
    yylex();
    
    return 0;
}
