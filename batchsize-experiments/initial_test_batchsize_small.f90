PROGRAM TEST_BATCHSIZE_S
USE DELAUNAYGRAPH_MOD
USE OMP_LIB

IMPLICIT NONE

INTEGER :: D(4) ! Problem dims
INTEGER :: N(4) ! Problem sizes

REAL(KIND=R8), ALLOCATABLE :: PTS(:,:) ! Dataset
LOGICAL, ALLOCATABLE :: GRAPH(:,:) ! Resulting graph

CHARACTER(LEN=2) :: DIMNUM, FILENUM ! For constructing input filename
CHARACTER(LEN=10) :: NSIZE ! For constructing input filename
CHARACTER(LEN=50) :: OUTFILE ! Name of output file
CHARACTER(LEN=50) :: FILENAME ! Name of input file
INTEGER :: IBATCH ! Batch size
INTEGER :: IERR ! Error flag
INTEGER :: I, J ! Iteration counters
INTEGER :: REPNUM ! Repetition counter
REAL(KIND=R8) :: TICK, TOCK ! Timing variables

! Problem sizes: (4, 200), (4, 1000), (16, 200), (16, 1000)
D(1) = 4
D(2) = 4
D(3) = 16
D(4) = 16
N(1) = 200
N(2) = 1000
N(3) = 200
N(4) = 1000

! Loop over 3 smaller problem sizes
DO I = 1, 3
    ! Generate filename for output file
    IF (D(I) < 10) THEN
        WRITE(DIMNUM, "(I1)") D(I)
    ELSE
        WRITE(DIMNUM, "(I2)") D(I)
    END IF
    IF (N(I) < 1000) THEN
        WRITE(NSIZE, "(I3)") N(I)
    ELSE
        WRITE(NSIZE, "(I4)") N(I)
    END IF
    OUTFILE = "initial_batch_size_results_"  // TRIM(DIMNUM) // "_" // &
              TRIM(NSIZE) // ".csv"
    OPEN(98, FILE=TRIM(OUTFILE), STATUS="new")
    WRITE(98,*) N(I) / 4, ",", N(I) / 2, ",", 3 * N(I) / 4, ",", N(I),   &
                ",", 5 * N(I) / 4, ",", 3 * N(I) / 2, ",", 7 * N(I) / 4, &
                ",", 2 * N(I), ",",  9 * N(I) / 4, ",", 5 * N(I) / 2,    &
                ",", 11 * N(I) / 4, ",", 3 * N(I), ",", 13 * N(I) / 4,   &
                ",", 7 * N(I) / 2, ",", 15 * N(I) / 4, ",", 4 * N(I)
    CLOSE(98)
    ! 5 repetitions
    DO REPNUM = 1, 5
    !REPNUM = 1
        OPEN(98, FILE=TRIM(OUTFILE), STATUS="old", POSITION="append")
        ! loop over all valid problem sizes
        DO IBATCH = N(I) / 4, 4 * N(I), N(I) / 4
        !N = 2000
            ! Allocate memory for this problem size
            ALLOCATE(PTS(D(I), N(I)), GRAPH(N(I), N(I)), STAT=IERR)
            IF (IERR .NE. 0) PRINT *, "Error"
            ! Generate filename to open
            WRITE(FILENUM, "(I1)") REPNUM
            FILENAME = "../data-files/" // TRIM(DIMNUM) // "D_data_" // TRIM(FILENUM) // ".csv"
            ! Open and read data from csv file
            OPEN(99, FILE=TRIM(FILENAME), STATUS="old")
            DO J = 1, N(I)
                READ(99, *) PTS(:,J)
            END DO
            CLOSE(99)
            ! Calculate the Delaunay graph and time it
            TICK = OMP_GET_WTIME()
            CALL DELAUNAYGRAPH(D(I), N(I), PTS, GRAPH, IERR, IBATCH=IBATCH, &
                               PMODE=.FALSE.)
            TOCK = OMP_GET_WTIME()
            TOCK = TOCK - TICK
            ! Write output to OUTFILE file
            WRITE(98, "(F12.3)", ADVANCE="no") TOCK
            IF (IBATCH < 4 * N(I)) THEN
                WRITE(98, "(A)", ADVANCE="no") ","
            ELSE
                WRITE(98, "(A)", ADVANCE="no") "\n"
            END IF
            ! Free memory
            DEALLOCATE(PTS, GRAPH)
            PRINT *, "Finished rep ", REPNUM, " -- N: ", N(I), " D: ", D(I), &
                     "IBATCH: ", IBATCH, "Time: ", TOCK
        END DO
        CLOSE(98)
    END DO
END DO
END PROGRAM TEST_BATCHSIZE_S
