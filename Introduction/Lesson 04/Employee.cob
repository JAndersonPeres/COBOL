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
       
      *Abrir o aquivo
           OPEN INPUT EMPLOYEES.
      *Processamento dos registros do arquivo
           PERFORM UNTIL END-READING = "S"
               READ EMPLOYEES INTO DETAILEMPLOYEE
                   AT END
                       MOVE "S" TO END-READING
                   NOT AT END
                       INSPECT FIRST-NAME REPLACING ALL " " BY
                           LOW-VALUES
                       INSPECT LAST-NAME REPLACING ALL " " BY LOW-VALUES
                       DISPLAY REGISTER-EMPLOYEE " " GENDER " " 
                           FIRST-NAME " " LAST-NAME
                       
                       IF GENDER = "M"
                           ADD 1 TO TOTAL-MEN
                       ELSE
                           ADD 1 TO TOTAL-WOMEN
                       END-IF
               END-READ
           END-PERFORM.

           CLOSE EMPLOYEES.

           DISPLAY "==============================================".
           DISPLAY "INFO: ".
           DISPLAY "   TOTAL MEN..: " TOTAL-MEN.
           DISPLAY "   TOTAL WOMEN: " TOTAL-WOMEN.
           DISPLAY "==============================================".

           STOP RUN.
           END PROGRAM EmployeeCounter.
