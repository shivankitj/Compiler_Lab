%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAX_TAGS 100

struct TagCount {
    char tagName[50];
    int count;
};

struct TagCount tags[MAX_TAGS];
int tagCount = 0;

void addTag(char *tagName) {
    int i;
    
    for (i = 0; i < tagCount; i++) {
        if (strcmp(tags[i].tagName, tagName) == 0) {
            tags[i].count++;
            return;
        }
    }
    

    if (tagCount < MAX_TAGS) {
        strcpy(tags[tagCount].tagName, tagName);
        tags[tagCount].count = 1;
        tagCount++;
    }
}

int compareFunc(const void *a, const void *b) {
    return strcmp(((struct TagCount *)a)->tagName, ((struct TagCount *)b)->tagName);
}
%}

%%

"<"[a-zA-Z][a-zA-Z0-9]*">"          {
                                        char tagName[50];
                                        sscanf(yytext, "<%[^>]>", tagName);
                                        addTag(tagName);
                                    }

"<"[a-zA-Z][a-zA-Z0-9]*[ \t][^>]*">" {
                                        char tagName[50];
                                        sscanf(yytext, "<%[^ \t]", tagName);
                                        addTag(tagName);
                                    }

"</"[a-zA-Z][a-zA-Z0-9]*">"         {
                                        char tagName[50];
                                        sscanf(yytext, "</%[^>]>", tagName);
                                        addTag(tagName);
                                    }

[ \t\n]                             { /* Skip whitespace */ }
.                                   { /* Skip other characters */ }

%%

int yywrap() {
    return 1;
}

int main(int argc, char *argv[]) {
    int i;
    
    if (argc < 2) {
        printf("Usage:%s <input_html_file>\n", argv[0]);
        return 1;
    }

    yyin = fopen(argv[1], "r");
    if (yyin ==NULL) {
        printf("Erro:Cannot open input file '%s'\n", argv[1]);
        return 1;
    }

    printf("Scanning HTML file: %s\n", argv[1]);

    yylex();
    fclose(yyin);

    qsort(tags,tagCount,sizeof(struct TagCount), compareFunc);
    printf("\nHTML Tag Occurrence Count:\n\n");
    
    for (i = 0; i < tagCount; i++) {
        printf("%s: %d\n",tags[i].tagName,tags[i].count);
    }
    
    printf("Total unique tags: %d\n",tagCount);
    return 0;
}
