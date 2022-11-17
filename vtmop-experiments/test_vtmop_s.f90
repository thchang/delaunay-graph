! Use the serial implementation of DELAUNAYGRAPH from VTMOP to solve
! the test problems in base/data-files/
!
! Time results with OMP_GET_WTIME(), and dump to csv file:
!    vtmop_results_dD.csv
PROGRAM TEST_DELAUNAYGRAPH_S
USE VTMOP_LIB
USE OMP_LIB

IMPLICIT NONE

INTEGER :: D ! Problem dim
INTEGER :: N ! Problem size

REAL(KIND=R8), ALLOCATABLE :: PTS(:,:) ! Dataset
LOGICAL, ALLOCATABLE :: GRAPH(:,:) ! Resulting graph

CHARACTER(LEN=2) :: DIMNUM, FILENUM ! For constructing input filename
CHARACTER(LEN=30) :: OUTFILE ! Name of output file
CHARACTER(LEN=50) :: FILENAME ! Name of input file
INTEGER :: IERR ! Error flag
INTEGER :: I, J ! Iteration counters
INTEGER :: REPNUM ! Repetition counter
REAL(KIND=R8) :: TICK, TOCK ! Timing variables

! Loop over all valid dimensions
DO D = 4, 20, 4
!D = 2
    ! Generate filename for output file
    IF (D < 10) THEN
        WRITE(DIMNUM, "(I1)") D
    ELSE
        WRITE(DIMNUM, "(I2)") D
    END IF
    OUTFILE = "vtmop_results_" // TRIM(DIMNUM) // "d" // ".csv"
    OPEN(98, FILE=TRIM(OUTFILE), STATUS="new")
    WRITE(98,"(A)") "200,600,1000,1400,1800"
    CLOSE(98)
    ! 5 repetitions
    DO REPNUM = 1, 5
    !REPNUM = 1
        OPEN(98, FILE=TRIM(OUTFILE), STATUS="old", POSITION="append")
        ! loop over all valid problem sizes
        DO N = 200, 1800, 400
        !N = 2000
            ! Allocate memory for this problem size
            ALLOCATE(PTS(D, N), GRAPH(N, N), STAT=IERR)
            IF (IERR .NE. 0) PRINT *, "Error"
            ! Generate filename to open
            WRITE(FILENUM, "(I1)") REPNUM
            FILENAME = "../data-files/" // TRIM(DIMNUM) // "D_data_" // TRIM(FILENUM) // ".csv"
            ! Open and read data from csv file
            OPEN(99, FILE=TRIM(FILENAME), STATUS="old")
            DO I = 1, N
                READ(99, *) PTS(:,I)
            END DO
            CLOSE(99)
            ! Calculate the Delaunay graph and time it
            TICK = OMP_GET_WTIME()
            CALL DELAUNAYGRAPH(D, N, PTS, GRAPH, IERR, PMODE=.FALSE.)
            TOCK = OMP_GET_WTIME()
            TOCK = TOCK - TICK
            ! Write output to OUTFILE file
            WRITE(98, "(F12.3)", ADVANCE="no") TOCK
            IF (N < 1800) THEN
                WRITE(98, "(A)", ADVANCE="no") ","
            ELSE
                WRITE(98, "(A)", ADVANCE="no") "\n"
            END IF
            ! Free memory
            DEALLOCATE(PTS, GRAPH)
            PRINT *, "Finished rep ", REPNUM, " -- N: ", N, " D: ", D, &
                     " Time: ", TOCK
        END DO
        CLOSE(98)
    END DO
END DO
END PROGRAM TEST_DELAUNAYGRAPH_S
