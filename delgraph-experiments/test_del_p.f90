PROGRAM TEST_DELAUNAYGRAPH_P
USE DELAUNAYGRAPH_MOD
USE OMP_LIB

IMPLICIT NONE

INTEGER, PARAMETER :: D = 8 ! Problem dim
INTEGER, PARAMETER :: N = 1406 ! Problem size
CHARACTER(LEN=50), PARAMETER :: FILENAME = &
                            "../data-files/homogeneous_fayans_pf.csv"
CHARACTER(LEN=30), PARAMETER :: OUTFILE = "fayans_timing_results.csv"

REAL(KIND=R8) :: PTS(D,N) ! Matrix for holding dataset
LOGICAL :: GRAPH(N,N) ! Matrix for holding graph

INTEGER :: IERR ! Error flag
INTEGER :: I ! Iteration counters
INTEGER :: NTHREADS ! Number of threads in the current team
REAL(KIND=R8) :: TICK, TOCK ! Timing variables

! Open and read data from input file
OPEN(99, FILE=TRIM(FILENAME), STATUS="old")
DO I = 1, N
    READ(99, *) PTS(:,I)
END DO
CLOSE(99)
! Calculate the Delaunay graph and time it
TICK = OMP_GET_WTIME()
CALL DELAUNAYGRAPH(D, N, PTS, GRAPH, IERR, PMODE=.TRUE.)
TOCK = OMP_GET_WTIME()
TOCK = TOCK - TICK
! Print error messages
IF (IERR .NE. 0) WRITE(*,*) "An error has occurred: ", IERR
! Get the number of threads in this team
NTHREADS = OMP_GET_MAX_THREADS()
! Write output to OUTFILE file
IF (NTHREADS .EQ. 1) THEN
    OPEN(98, FILE=TRIM(OUTFILE), STATUS="new")
ELSE
    OPEN(98, FILE=TRIM(OUTFILE), STATUS="old", POSITION="append")
END IF
WRITE(98, "(I3)", ADVANCE="no") NTHREADS
WRITE(98, "(A)", ADVANCE="no") ","
WRITE(98, "(F10.3)", ADVANCE="no") TOCK
CLOSE(98)
PRINT *, "Finished rep with NTHREADS=", NTHREADS, " in ", TOCK
END PROGRAM TEST_DELAUNAYGRAPH_P
