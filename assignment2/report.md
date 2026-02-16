Java comment remover :Report

1. Regular Expressions and DFA (Deterministic Finite Automaton)

    Regular expression patterns

 Pattern            Meaning                         DFA State 

 "/*" =>        Matches opening of multi-line comment  => q0 → q1 (enter comment state) |
    "*/"  =>  Matches closing of multi-line comment =>  q1 → q0 (exited comment state) |
 "//".* => Matches single-line comment from `//` to end of line => q0 (matched and skippedd) |
 "\n" =>    Matches newline character => Conditional output based on state 
 "."  => Matches any single character (generic) => Output if not in comment 


DFA Explanation
States:
  q0: Normal code (outside comments)
  q1: Inside multi-line comment (/* ... */)

Transitions:
  q0 --(/*)--> q1        enter multi-line commen
  q1 --(*/)--> q0        exit multi-line comment
  q0 --(//.*)--> q0        process single-line comment, discard
  q0 --(any char)--> q0    output character
  q1 --(any char)--> q1    skip character inside comment
  q0 --(\n)--> q0        output newline
  q1 --(\n)--> q1        skip newline in comment

Alphabet : All ASCII characters + special sequences (/*, */, //)

2. Program Logic and Rules

State Management
    the program uses a variable inMultiLineComment (0 or 1):
      0 (FALSE):current possition is outside a multi line comment
      1 (TRUE):  current posittion is inside a multiline  coment

LEX Rules Explanation

Rule        Lexeme      Action                  Purpose 
  "/*" => set   inMultiLineComment = 1     =>  mark start of multi-line comment 

 "*/" => set    inMultiLineComment = 0 =>      mark end of multi-line comment 

 //.*   =>     skip entire match          =>          Remove single-line comments 

 "\n" => output newline if not in comment   =>  preserve line structure 

 Any character "."  =>  Output if not in comment      =>      preserve code outside comments 



Q2

1. Regular Expressions and DFA 

    Regular expression patterns

 Pattern                        meaning                                     DFA State 

    "/**"   =>    matches opening of documentation comment    =>  q0 → q2 (enter doc comment state) 
    "/*"   => matches opening of regular multi line comment  =>       q0 → q1 (enter comment state) 
    "*/"    => mmatches closing of any multi line comment =>       q1 → q0 or q2 → q0 (exit comment state) 
    "//".* => matcches single line comment       =>        q0 (matched and skipped) 
    \n      => matches newline character    =>  Conditional output based on state 
    .    => matches any single character =>   Output based on state 


 DFA Explanation

States:
  q0: normal code (outside all comments)
  q1: inside regular multi-line comment (/* ... */)
  q2: inside documentation comment (/** ... */)

Transitions:
  q0 --(/**)--> q2      enter documentation commeent
  q0 --(/*)--> q1     enter regular multi-line commment
  q1 --(*/)--> q0     exit regular multi-line comment
  q2 --(*/)--> q0    exit documentation comment
  q0 --(//.*)--> q0   skip single-line commment
  
  q0 --(any char)→ q0             output character
  q1 --(any char)→ q1             skip character
  q2 --(any char)→ q2             buffer character
  
  q0 --(\n)--→ q0                 output newline
  q1 --(\n)--→ q1                 skip newline
  q2 --(\n)--→ q2                 buffer newline


 2. Program Logic and Rules

State Management

The program uses multiple state flags:

     Flag       Values     Meaning     

 inDocComment =>   0/1    => currently inside documentation comment ( /** */ ) 
 inMultiLineComment =>  0/1 => Currently inside regular multi-line comment ( /* */ ) 
 docBuffer[10000] => char array     => buffer to accumulate documentation text 
 docIndex =>          int      =>      current position in docBuffer

 LEX Rules Explanation

 Rule     Lexeme            Action                              Purpose   

 1   /**     set doc comment flag, reset buffer    => Start capturing documentation    
 2   /*    set multi-line comment flag (if not in doc)    => Start regular comment    
 3   */     clear comment flag,flush doc if needed    => End of any multi-line comment    
 4   //.*    skip (if not in comments)    => Remove single-line comments    
 5   \n       output to Java file OR buffer to doc    => Handle newlines contextually    
 6  Any character .    Output to Java or buffer to doc    => Process characters based on state    



Q3


 1. Regular Expressions and DFA (Deterministic Finite Automaton)

 Regular Expression Patterns

 Pattern  Meaning  Purpose 

 "<"[a-zA-Z][a-zA-Z0-9]*">"     => Opening tag with no attributes => <html>, <body> 
 "<"[a-zA-Z][a-zA-Z0-9]*[ \t][^>]*">"   => Opening tag with attributes => <div class="...">, <a href="...">
 "</"[a-zA-Z][a-zA-Z0-9]*">"    => Closing tag | </html>, </body> 


DFA Explanation

States:
  q0: Outside HTML tags (normal text/whitespace)
  q1: Inside HTML opening tag declaration
  q2: Accepting state for complete tag

Transitions for Opening Tags (without attributes):
  q0 --(<)--> q1
  q1 --([a-zA-Z])--> q1
  q1 --([a-zA-Z0-9])--> q1
  q1 --(>)--> q2 (ACCEPT - extract tag name)
  q2 --(any)--> q0

Transitions for Opening Tags (with attributes):
  q0 --(<)--> q1
  q1 --([a-zA-Z])--> q1
  q1 --([a-zA-Z0-9])--> q1
  q1 --([space/tab])--> q1 (attribute section begins)
  q1 --([^>])--> q1 (consume attribute characters)
  q1 --(>)--> q2 (ACCEPT - extract tag name)
  q2 --(any)--> q0

Transitions for Closing Tags:
  q0 --(</)--→ q1
  q1 --([a-zA-Z])--→ q1
  q1 --([a-zA-Z0-9])--→ q1
  q1 --(>)--→ q2 (ACCEPT - extract tag name)
  q2 --(any)--→ q0


 Regex Detailed Breakdown

 Pattern 1: Simple Opening Tag
regex
"<"[a-zA-Z][a-zA-Z0-9]*">"
  ─ "<"          ->  Literal less-than sign
  ─ [a-zA-Z]     ->  First character must be letter (required for valid HTML)
  ─ [a-zA-Z0-9]* ->  Zero or more alphanumeric characters (tag name continuation)
  ─ ">"          ->  Literal greater-than sign


Examples: <html>, <div>, <p>, <body>

Pattern 2: Opening Tag with Attributes
regex
"<"[a-zA-Z][a-zA-Z0-9]*[ \t][^>]*">"
  ─ "<"          -> literal less-than sign
  ─ [a-zA-Z]     -> first character must be letter
  ─ [a-zA-Z0-9]* -> Zero or more alphanumeric characters
  ─ [ \t]        -> space or tab character (attribute separator)
  ─ [^>]*        -> Any character except '>' (zero or more)
  ─ ">"          -> Literal greater-than sign


Examples: 
    <div class="container">
    <a href="example.com">
    <img src="image.png" alt="test">

Pattern 3: Closing Tag
 regex
"</"[a-zA-Z][a-zA-Z0-9]*">"
 ─ "</"         -> Literal less-than sign followed by forward slash
 ─ [a-zA-Z]     -> First character must be letter
 ─ [a-zA-Z0-9]* -> Zero or more alphanumeric characters
 ─ ">"          -> Literal greater-than sign


2. Program Logic and Rules

 Data Structure for Tag Counting

struct TagCount {
    char tagName[50];      // Name of the HTML tag
    int count;             // Occurrence count
};

struct TagCount tags[MAX_TAGS];  // Array to store up to 100 unique tags
int tagCount = 0;               // Number of unique tags found


Core Function: addTag(char *tagName)

Algorithm:
1. iterate through existing tags array
    ─ If tag name matches existing entry
        ─ Increment count and return
    - If tag not found
2. add new tag to array
    ─ copy tag name to new entry
    ─ Set count to 1
    ─ Increment tagCount


 LEX Rules Explanation

 Rule           Pattern         Action                   Purpose 

 1   => Opening tag (no attr)  => Extract tag name using sscanf, call addTag() => Count simple tags 
 2  =>  Opening tag (with attr)   =>  Extract tag name using sscanf, call addTag() => Count tags with attributes 
 3 =>   Closing tag         =>          Extract tag name using sscanf, call addTag() => Count closing tags 
 4   =>  Whitespace  [ \t\n]` =>       Skip        => Ignore spacing 
 5  =>   Any other  .        =>          Skip            =>      Ignore non-tag content 


