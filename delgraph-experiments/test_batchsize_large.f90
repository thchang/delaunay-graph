PROGRAM TEST_BATCHSIZE_S
USE DELAUNAYGRAPH_MOD
USE OMP_LIB

IMPLICIT NONE

INTEGER :: D(4) ! Problem dims
INTEGER :: N(4) ! Problem sizes

REAL(KIND=R8), ALLOCATABLE :: PTS(:,:) ! Dataset
LOGICAL, ALLOCATABLE :: GRAPH(:,:) ! Resulting graph

CHARACTER(LEN=2) :: FILENUM ! For constructing input filename
CHARACTER(LEN=30) :: OUTFILE ! Name of output file
CHARACTER(LEN=50) :: FILENAME ! Name of input file
INTEGER :: BATCHSIZES(4) ! Short list of batch sizes to try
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
! Sparse sampling of batch sizes for most expensive problem
BATCHSIZES(1) = 250
BATCHSIZES(2) = 1000
BATCHSIZES(3) = 2000
BATCHSIZES(4) = 4000

! Test only largest problem size
I = 4
    ! Generate filename for output file
    OUTFILE = "batch_size_results_16_1000.csv"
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
            ! Allocate memory for this problem size
            ALLOCATE(PTS(D(I), N(I)), GRAPH(N(I), N(I)), STAT=IERR)
            IF (IERR .NE. 0) PRINT *, "Error"
            ! Generate filename to open
            WRITE(FILENUM, "(I1)") REPNUM
            FILENAME = "../data-files/16D_data_" // TRIM(FILENUM) // ".csv"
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
END PROGRAM TEST_BATCHSIZE_S
