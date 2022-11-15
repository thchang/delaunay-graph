PROGRAM TEST_DELAUNAYGRAPH_P
USE VTMOP_LIB

IMPLICIT NONE

CHARACTER(LEN=22), PARAMETER :: OUTFILE = "vtmop_dgp_results.csv"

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

! 5 repetitions
DO REPNUM = 1, 5
!REPNUM = 1
    ! Loop over all valid dimensions
    DO D = 2, 10, 2
    !D = 2
        ! loop over all valid problem sizes
        DO N = 2000, 10000, 2000
        !N = 2000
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
            CALL DELAUNAYGRAPH(D, N, PTS, GRAPH, IERR, PMODE=.TRUE.)
            CALL CPU_TIME(TOCK)
            TOCK = TOCK - TICK
            ! Write output to OUTFILE file
            OPEN(98, FILE=TRIM(OUTFILE), STATUS="old", POSITION="append")
            WRITE(98, "(F10.3)", ADVANCE="no") TOCK
            IF (D .LT. 10 .OR. N .LT. 10000) THEN
                WRITE(98, "(A)", ADVANCE="no") ","
            ELSE
                WRITE(98, "(A)", ADVANCE="no") "\n"
            END IF
            CLOSE(98)
            ! Free memory
            DEALLOCATE(PTS, GRAPH)
        END DO
    END DO
END DO
END PROGRAM TEST_DELAUNAYGRAPH_P
