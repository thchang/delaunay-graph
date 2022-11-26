PROGRAM TEST_DELAUNAYGRAPH_S
USE DELAUNAYGRAPH_MOD
USE OMP_LIB

IMPLICIT NONE

INTEGER :: D ! Problem dim
INTEGER :: N ! Problem size

REAL(KIND=R8), ALLOCATABLE :: PTS(:,:) ! Dataset
LOGICAL, ALLOCATABLE :: GRAPH(:,:) ! Resulting graph

CHARACTER(LEN=2) :: DIMNUM, FILENUM ! For constructing input filename
CHARACTER(LEN=4) :: PSIZE ! For constructing output filename
CHARACTER(LEN=30) :: OUTFILE1, OUTFILE2 ! Name of output file
CHARACTER(LEN=50) :: FILENAME ! Name of input file
INTEGER :: IERR ! Error flag
INTEGER :: I, J ! Iteration counters
INTEGER :: NSIMPS, NEDGES ! Simplex/edge counters
INTEGER :: REPNUM ! Repetition counter

! loop over all valid problem sizes
DO N = 100, 600, 100
    ! Generate filename for output file
    IF (N < 1000) THEN
        WRITE(PSIZE, "(I3)") N
    ELSE
        WRITE(PSIZE, "(I4)") N
    END IF
    OUTFILE1 = "delgraph_simp_counts_" // TRIM(PSIZE) // ".csv"
    OUTFILE2 = "delgraph_edge_counts_" // TRIM(PSIZE) // ".csv"
    ! Create a new file and write the csv headers
    OPEN(98, FILE=TRIM(OUTFILE1), STATUS="new")
    WRITE(98,"(A)") "     4,     8,    12,    16,    20"
    CLOSE(98)
    OPEN(97, FILE=TRIM(OUTFILE2), STATUS="new")
    WRITE(97,"(A)") "     4,     8,    12,    16,    20"
    CLOSE(97)
    ! 5 repetitions
    DO REPNUM = 1, 5
        ! Loop over all valid dimensions
        OPEN(98, FILE=TRIM(OUTFILE1), STATUS="old", POSITION="append")
        OPEN(97, FILE=TRIM(OUTFILE2), STATUS="old", POSITION="append")
        DO D = 4, 20, 4
            ! Allocate memory for this problem size
            ALLOCATE(PTS(D, N), GRAPH(N, N), STAT=IERR)
            IF (IERR .NE. 0) PRINT *, "Error"
            ! Generate filename for input file
            IF (D < 10) THEN
                WRITE(DIMNUM, "(I1)") D
            ELSE
                WRITE(DIMNUM, "(I2)") D
            END IF
            WRITE(FILENUM, "(I1)") REPNUM
            FILENAME = "../data-files/" // TRIM(DIMNUM) // "D_data_" // TRIM(FILENUM) // ".csv"
            ! Open and read data from csv file
            OPEN(99, FILE=TRIM(FILENAME), STATUS="old")
            DO I = 1, N
                READ(99, *) PTS(:,I)
            END DO
            CLOSE(99)
            ! Calculate the Delaunay graph and number of simps/edges
            CALL DELAUNAYGRAPH(D, N, PTS, GRAPH, IERR, PMODE=.FALSE., &
                               IBATCH=(N*(N-1)/2), NSIMPS=NSIMPS,     &
                               NEDGES=NEDGES)
            ! Write NSIMPS to OUTFILE1 file
            WRITE(98, "(I6)", ADVANCE="no") NSIMPS
            IF (D < 20) THEN
                WRITE(98, "(A)", ADVANCE="no") ","
            ELSE
                WRITE(98, "(A)") ""
            END IF
            ! Write NEDGES to OUTFILE2 file
            WRITE(97, "(I6)", ADVANCE="no") NEDGES
            IF (D < 20) THEN
                WRITE(97, "(A)", ADVANCE="no") ","
            ELSE
                WRITE(97, "(A)") ""
            END IF
            ! Free memory
            DEALLOCATE(PTS, GRAPH)
            PRINT *, "Finished rep ", REPNUM, " -- N: ", N, " D: ", D
            PRINT *, "      Num simplices: ", NSIMPS, "Num edges: ", NEDGES
        END DO
        CLOSE(98)
        CLOSE(97)
    END DO
END DO
END PROGRAM TEST_DELAUNAYGRAPH_S
