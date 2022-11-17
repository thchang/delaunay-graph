PROGRAM TEST_DELAUNAYGRAPH_P
USE DELAUNAYGRAPH_MOD

IMPLICIT NONE

INTEGER :: D ! Problem dim
INTEGER :: N ! Problem size

REAL(KIND=R8), ALLOCATABLE :: PTS(:,:) ! Dataset
LOGICAL, ALLOCATABLE :: GRAPH(:,:) ! Resulting graph

CHARACTER(LEN=2) :: DIMNUM, FILENUM ! For constructing input filename
CHARACTER(LEN=50) :: FILENAME ! Name of input file
INTEGER :: IERR ! Error flag
INTEGER :: I, J ! Iteration counters
INTEGER :: REPNUM ! Repetition counter
REAL(KIND=R8) :: TICK, TOCK ! Timing variables

REPNUM = 1
    D = 4
        N = 500
            ! Allocate memory for this problem size
            ALLOCATE(PTS(D, N), GRAPH(N, N), STAT=IERR)
            IF (IERR .NE. 0) PRINT *, "Error"
            ! Generate filename to open
            WRITE(DIMNUM, "(I1)") D
            WRITE(FILENUM, "(I1)") REPNUM
            FILENAME = "../data-files/" // TRIM(DIMNUM) // "D_data_" // TRIM(FILENUM) // ".csv"
            ! Open and read data from csv file
            OPEN(99, FILE=TRIM(FILENAME), STATUS="old")
            DO I = 1, N
                READ(99, *) PTS(:,I)
            END DO
            CLOSE(99)
            ! Calculate the Delaunay graph and time it
            CALL CPU_TIME(TICK)
            CALL DELAUNAYGRAPH(D, N, PTS, GRAPH, IERR, IBATCH=N/2, PMODE=.TRUE.)
            CALL CPU_TIME(TOCK)
            TOCK = TOCK - TICK
            ! Write summary stats to std out
            WRITE(*, "(A,I1,A,I4,A,I1,A)", ADVANCE="no") "Finished rep #", REPNUM, " with N=", N, ", D=", D, " in "
            WRITE(*, "(F10.3)") TOCK
            ! Print the graph to OUTPUT file
            OPEN(98, FILE="result_parallel.txt", STATUS="new")
            DO I = 1, N
               DO J = 1, N
                  IF (GRAPH(I, J)) THEN
                     WRITE(98, "(A)", ADVANCE="no") "T "
                  ELSE
                     WRITE(98, "(A)", ADVANCE="no") "F "
                  END IF
               END DO
               WRITE (98,*) ""
            END DO
            CLOSE(98)
            ! Free memory
            DEALLOCATE(PTS, GRAPH)
END PROGRAM TEST_DELAUNAYGRAPH_P
