       IDENTIFICATION DIVISION.
           PROGRAM-ID. EmployeeCounter.
           AUTHOR. ANDERSON PERES

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT EMPLOYEES ASSIGN TO "EMPLOYEE.DATA"
               ORGANIZATION IS LINE SEQUENTIAL.
       
       DATA DIVISION.
       FILE SECTION.
       FD EMPLOYEES.
       01 DETAILEMPLOYEE.
           88 FINALREGISTER VALUE HIGH-VALUES.
           05 REGISTER-EMPLOYEE    PIC 9(5).
           05 NAME-EMPLYEE.
               10 FIRST-NAME       PIC X(20).
               10 LAST-NAME        PIC X(20).
           05 GENDER               PIC X(1).
       
       WORKING-STORAGE SECTION.
       01 COUNTERS.
           05 TOTAL-MEN            PIC 9(3) VALUE 0.
           05 TOTAL-WOMEN          PIC 9(3) VALUE 0.
       01 END-READING              PIC X VALUE "N".

       PROCEDURE DIVISION.
       MAIN.
           DISPLAY "=============================================".
           DISPLAY " EMPLOYEES COUNTER ".
           DISPLAY "=============================================".
       
           OPEN INPUT EMPLOYEES.
           PERFORM PROCESS-REGISTERS.
           CLOSE EMPLOYEES.
           PERFORM SHOW-INFO.

           STOP RUN.

       PROCESS-REGISTERS.
           PERFORM UNTIL END-READING = "S"
               PERFORM READ-REGISTER
               IF END-READING NOT = "S"
                   PERFORM SHOW-EMPLOYEE 
                   PERFORM GENDER-COUNTER
               END-IF
           END-PERFORM.

       READ-REGISTER.
           READ EMPLOYEES INTO DETAILEMPLOYEE
               AT END
                   MOVE "S" TO END-READING
               NOT AT END
                   CONTINUE
           END-READ.

       SHOW-EMPLOYEE.
           DISPLAY REGISTER-EMPLOYEE " " GENDER " " 
               FIRST-NAME " " LAST-NAME.

       GENDER-COUNTER.
           IF GENDER = "M"
               ADD 1 TO TOTAL-MEN
           ELSE
               ADD 1 TO TOTAL-WOMEN
           END-IF.

       SHOW-INFO.
           DISPLAY "==============================================".
           DISPLAY "INFO: ".
           DISPLAY "   TOTAL MEN..: " TOTAL-MEN.
           DISPLAY "   TOTAL WOMEN: " TOTAL-WOMEN.
           DISPLAY "==============================================".
