       IDENTIFICATION DIVISION.
           PROGRAM-ID. STUDENTS.
           AUTHOR. ANDERSON PERES.
       
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT FILE-STUDENTS ASSIGN TO "students.data"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD FILE-STUDENTS.
       01 REGISTER-STUDENT.
           05 NAME-STUDENT     PIC X(20).
           05 GRADE-1          PIC 9(2)V9(2).
           05 GRADE-2          PIC 9(2)V9(2).
           05 FINAL-GRADE      PIC 9(2)V9(2).
           05 RESULT           PIC X(10).

       WORKING-STORAGE SECTION.
       01 WS-NAME-STUDENT      PIC X(20).
       01 WS-GRADE-1           PIC 9(2)V9(2).
       01 WS-GRADE-2           PIC 9(2)V9(2).
       01 WS-FINAL-GRADE       PIC 9(2).9(2).
       01 WS-RESULT            PIC X(10).
       01 OPTION               PIC X VALUE SPACE.

       PROCEDURE DIVISION.
       MAIN.
           DISPLAY "==================================================".
           DISPLAY "REGISTER OF STUDENTS AND GRADES".
           DISPLAY "==================================================".

           OPEN OUTPUT FILE-STUDENTS.
           PERFORM UNTIL-END.
           CLOSE FILE-STUDENTS.

           DISPLAY "==================================================".
           DISPLAY "PROCESS ENDED. FILE 'STUDENTS.DATA' CREATED.".
           DISPLAY "==================================================".

           STOP RUN.

       UNTIL-END.
           PERFORM UNTIL OPTION = "N" OR OPTION = "n"
               PERFORM GET-DATA
               PERFORM CALCULATE-FGRADE
               PERFORM WRITE-FILE

               DISPLAY "DO YOU WANT REGISTER ANOTHER STUDENT? (S/N): "
                   WITH NO ADVANCING
               ACCEPT OPTION
           END-PERFORM.
       
       GET-DATA.
           DISPLAY "ENTER STUDENT'S NAME: " WITH NO ADVANCING.
           ACCEPT WS-NAME-STUDENT.
           DISPLAY "ENTER FIRST GRADE: " WITH NO ADVANCING.
           ACCEPT WS-GRADE-1.
           DISPLAY "ENTER SECOND GRADE: " WITH NO ADVANCING.
           ACCEPT WS-GRADE-2.

       CALCULATE-FGRADE.
           COMPUTE WS-FINAL-GRADE = (WS-GRADE-1 + WS-GRADE-2) / 2.
           IF WS-FINAL-GRADE >= 5.00
               MOVE "APPROVED" TO WS-RESULT
           ELSE
               MOVE "FAILED" TO WS-RESULT
           END-IF.

       WRITE-FILE.
           MOVE WS-NAME-STUDENT TO NAME-STUDENT.
           MOVE WS-GRADE-1 TO GRADE-1.
           MOVE WS-GRADE-2 TO GRADE-2.
           MOVE WS-FINAL-GRADE TO FINAL-GRADE.
           MOVE WS-RESULT TO RESULT.

           WRITE REGISTER-STUDENT.
