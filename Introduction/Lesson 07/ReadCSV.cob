       IDENTIFICATION DIVISION.
           PROGRAM-ID. READCSV.
           AUTHOR. ANDERSON PERES.
       
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT FILE-CSV ASSIGN TO 'input.csv' ORGANIZATION IS LINE
               SEQUENTIAL ACCESS IS SEQUENTIAL.
       
       DATA DIVISION.
       FILE SECTION.
       FD FILE-CSV.
       01 REGISTER-CSV         PIC X(100).

       WORKING-STORAGE SECTION.
       01 WS-END-FILE          PIC X(01) VALUE 'N'.
       01 WS-COUNTER           PIC 9(05) VALUE ZEROS.
       01 WS-RESGISTER         PIC 9(05) VALUE ZEROS.
       01 WS-DETAIL.
           05 WS-DATA          PIC X(50) OCCURS 3 TIMES.

       PROCEDURE DIVISION.
       MAIN.
           OPEN INPUT FILE-CSV.
           PERFORM READ-HEADER.
           PERFORM PROCESS-REGISTER UNTIL WS-END-FILE = 'S'.
           CLOSE FILE-CSV.
           STOP RUN.

       READ-HEADER.
           READ FILE-CSV INTO REGISTER-CSV
               NOT AT END
                   PERFORM SPLIT-DATA THRU END-SPLIT-DATA
                   DISPLAY "HEADER:"
                   PERFORM SHOW-DATA THRU END-SHOW-DATA
           END-READ.

       SPLIT-DATA.
           MOVE SPACES TO WS-DETAIL.
           UNSTRING REGISTER-CSV DELIMITED BY ',' INTO WS-DATA(1)
               WS-DATA(2) WS-DATA(3)
           END-UNSTRING.
       END-SPLIT-DATA.
           EXIT.

       PROCESS-REGISTER.
           READ FILE-CSV INTO REGISTER-CSV
               AT END
                   MOVE 'S' TO WS-END-FILE
               NOT AT END
                   ADD 1 TO WS-RESGISTER
                   PERFORM SPLIT-DATA THRU END-SPLIT-DATA
                   DISPLAY "REGISTER #" WS-RESGISTER ":"
                   PERFORM SHOW-DATA THRU END-SHOW-DATA
           END-READ.
       
       SHOW-DATA.
           PERFORM VARYING WS-COUNTER FROM 1 BY 1 UNTIL WS-COUNTER > 3
               DISPLAY "DATA " WS-COUNTER ": " WS-DATA(WS-COUNTER)
           END-PERFORM.
       END-SHOW-DATA.
           EXIT.
