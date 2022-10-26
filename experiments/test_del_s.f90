PROGRAM TEST_DELAUNAYGRAPH_S
USE VTMOP_LIB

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

! Loop over all valid dimensions
DO D = 2, 10, 2
    ! loop over all valid problem sizes
    N = 2000
        ! 5 repetitions
        REPNUM = 1
            ! Allocate memory for this problem size
            ALLOCATE(PTS(D, N), GRAPH(N, N), STAT=IERR)
            IF (IERR .NE. 0) PRINT *, "Error"
            ! Generate filename to open
            WRITE(DIMNUM, "(I1)") D
            WRITE(FILENUM, "(I1)") REPNUM
            FILENAME = "experiments/" // TRIM(DIMNUM) // "D_data_" // TRIM(FILENUM) // ".csv"
            ! Open and read data from csv file
            OPEN(99, FILE=TRIM(FILENAME), STATUS="old")
            DO I = 1, N
                READ(99, *) PTS(:,I)
                WRITE(*,*) PTS(:,I)
            END DO
            CLOSE(99)
            ! Calculate the Delaunay graph
            CALL CPU_TIME(TICK)
            CALL DELAUNAYGRAPH(D, N, PTS, GRAPH, IERR, PMODE=.FALSE.)
            CALL CPU_TIME(TOCK)
            PRINT *, "Time = ", TOCK-TICK, " seconds"
            DEALLOCATE(PTS, GRAPH)
END DO
END PROGRAM TEST_DELAUNAYGRAPH_S
