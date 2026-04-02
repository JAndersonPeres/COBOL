# Program Structure
COBOL is a high level language and hence a COBOL source program must be written in a format acceptable to teh compilers. In the ANSI format, each line is considered to be of 80 columns and these columns are divided into five fields. The following table describes these five fields.

|Columns|Use|Description|
|-------|---|-----------|
|1 - 6  |Sequence numbers or Page and Line numbers (Optional)| Used in the olden days for sequence checking when programs were punched into cards (advise to omit this)|
|7      |Continuation, comment or form feed|To continue non numeric literals from previous line (-), to comment the line (*) and to indicate the printer to skip to a new page while printing the source program (/)|
|8 - 11 |Area A|Used for special entries such as DIVISION, SECTION, Paragraph names and some items of the DATA DIVISION|
|12-72  |Area B|Used for most COBOL entries, including PROCEDURE DIVISION sentences|
|73-80  |Identification Area|Used in olden days for identification purposes (advise to omit this)|

## Divisions
### 1. IDENTIFICATION DIVISION
Used to name the program and, if wanted, give other identifying information.
Like the optional AUTHOR, INSTALLATION, DATE-WRITTEN and DATE-COMPILED paragraphs for descriprive information about the program.

The data entered on the DATE-COMPILED paragraph is replaced with the latest compilation date.

#### EXAMPLE
> IDENTIFICATION DIVISION.\
> &nbsp;PROGRAM-ID.&emsp;&emsp;&nbsp;PGMEP001.\
> &nbsp;AUTHOR.&emsp;&emsp;&emsp;&emsp;&ensp;ANDERSON.\
> &nbsp;DATE-WRITTEN.&emsp;&ensp;04/02/2026.\
> &nbsp;DATE-COMPILED.&emsp;04/02/2026.

### 2. ENVIRONMENT DIVISION
Is an optional DIVISION and comprises of the two sections namely CONFIGUTATION SECTION AND INPUT-OUTPUT SECTION.

Most of the entries in this DIVISION ar machine dependent.

Describes the computers where the source program is compiled and those where the object program is run. It also includes the Input-Output Section, which identifies the input and output files used by the program.

The section is further divided into two subsections:
- CONFIGURATION SECTION.
- INPUT-OUTPUT SECTION.

#### EXAMPLE
> ENVIRONMENT DIVISION.\
> CONFIGURATION SECTION.\
> &nbsp;SOURCE-COMPUTER.&ensp;IBM-ZOS.\
> &nbsp;OBJECT-COMPUTER.&ensp;&nbsp;IBM-ZOS.\
> INPUT-OUTPUT SECTION.\
> &nbsp;FILE-CONTROL.\
> &nbsp;&emsp;SELECT YOURNAMEFILE ASSIGN TO NAMEFILE.TYPE\
> &nbsp;&emsp;&emsp;&emsp;&emsp;&ensp;ORGANIZATION IS SEQUENTIAL\
> &nbsp;&emsp;&emsp;&emsp;&emsp;&ensp;ACCESS &emsp;&emsp;&emsp;&ensp;&nbsp;IS SEQUENTIAL.\
> &nbsp;I-O CONTROL.

### 3. DATA DIVISION
Used to declare the data items that will be processed in the PROCEDURE DIVISION of the source program. Though there are seven different sections in DATA DIVISION.

* **FILE SECTION**\
FD entries.\
SD entries.
* **WORKING-STORAGE SECTION**\
Declaration of temporary variables and record structures.
* **LOCAL-STORAGE SECTION**\
Declaration of temporary variables and record structures.
* **LINKAGE SECTION**\
Declaration of temporary variables and record structures.
* **COMMUNICATION SECTION**\
Communication section entries.
* **REPORT SECTION**\
RD entries.
* **SCREEN SECTION**\
Screen section entries.

For each file that a program reads or writes, you need to code one Select statement in the Environment Division and one FD statement in the Data Division.

Because you code a Select Statement for Personal COBOL differently than you do for mainframe COBOL, the syntax you use for each platform is presented separately.

#### EXAMPLE
> DATA DIVISION.\
> FILE SECTION.\
> FD YOURNAMEFILE.\
> &nbsp;&emsp;RECORD CONTAINS 80 CHARACTERS.\
> 01 YOURNAMEFILE-REC.\
> &nbsp;&emsp;05 YNF-EMP-ID&emsp;&emsp;&emsp;&emsp;&ensp;&nbsp;PIC X(10).\
> &nbsp;&emsp;05 YNF-EMP-NAME.\
> &nbsp;&emsp;&nbsp;&emsp;10 YNF-EMP-FNAME&emsp;PIC X(20).\
> &nbsp;&emsp;&nbsp;&emsp;10 FILLER&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;PIC X(01).\
> &nbsp;&emsp;&nbsp;&emsp;10 YNF-EMP-LNAME&emsp;PIC X(29).\
> &nbsp;&emsp;05 FILLER&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&nbsp;PIC X(29).\
> \
> WORKING-STORAGE SECTION.\
> 01 WS-EMP-NAME.\
> &nbsp;&emsp;02 WS-FNAME&emsp;&emsp;&emsp;&emsp;&emsp;PIC X(20)&emsp;VALUE 'ROGGER'.\
> &nbsp;&emsp;02 FILLER&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&nbsp;PIC X(02).\
> &nbsp;&emsp;02 WS-LNAME&emsp;&emsp;&emsp;&emsp;&emsp;PIC X(20).

### PROCEDURE DIVISION