PROGRAM TEST_BATCHSIZE_S
USE DELAUNAYGRAPH_MOD
USE OMP_LIB

IMPLICIT NONE

INTEGER :: D ! Problem dims
INTEGER :: N ! Problem sizes

REAL(KIND=R8), ALLOCATABLE :: PTS(:,:) ! Dataset
LOGICAL, ALLOCATABLE :: GRAPH(:,:) ! Resulting graph

CHARACTER(LEN=2) :: DIMNUM, FILENUM ! For constructing input filename
CHARACTER(LEN=10) :: NSIZE ! For constructing input filename
CHARACTER(LEN=30) :: OUTFILE ! Name of output file
CHARACTER(LEN=50) :: FILENAME ! Name of input file
INTEGER :: IBATCH ! Batch size
INTEGER :: BATCHSIZES(9) ! Batch size
INTEGER :: IERR ! Error flag
INTEGER :: I, J ! Iteration counters
INTEGER :: REPNUM ! Repetition counter
REAL(KIND=R8) :: TICK, TOCK ! Timing variables

! Loop over 3 smaller problem sizes
DO N = 100, 600, 100
    ! Set the 9 batch sizes to try for this problem size
    BATCHSIZES(1) = INT(0.25_R8 * REAL(N, KIND=R8))
    BATCHSIZES(2) = INT(0.5_R8 * REAL(N, KIND=R8))
    BATCHSIZES(3) = INT(1.0_R8 * REAL(N, KIND=R8))
    BATCHSIZES(4) = INT(2.0_R8 * REAL(N, KIND=R8))
    BATCHSIZES(5) = INT(4.0_R8 * REAL(N, KIND=R8))
    BATCHSIZES(6) = INT(8.0_R8 * REAL(N, KIND=R8))
    BATCHSIZES(7) = INT(16.0_R8 * REAL(N, KIND=R8))
    BATCHSIZES(8) = INT(32.0_R8 * REAL(N, KIND=R8))
    BATCHSIZES(9) = N*(N-1)/2
    DO D = 4, 20, 4
        ! Generate filename for input/output file
        IF (D < 10) THEN
            WRITE(DIMNUM, "(I1)") D
        ELSE
            WRITE(DIMNUM, "(I2)") D
        END IF
        IF (N < 1000) THEN
            WRITE(NSIZE, "(I3)") N
        ELSE
            WRITE(NSIZE, "(I4)") N
        END IF
        OUTFILE = "batch_size_results_"  // TRIM(DIMNUM) // "_" &
                  // TRIM(NSIZE) // ".csv"
        OPEN(98, FILE=TRIM(OUTFILE), STATUS="new")
        WRITE(98,*) BATCHSIZES(1), ",",  &
                    BATCHSIZES(2), ",",  &
                    BATCHSIZES(3), ",",  &
                    BATCHSIZES(4), ",",  &
                    BATCHSIZES(5), ",",  &
                    BATCHSIZES(6), ",",  &
                    BATCHSIZES(7), ",",  &
                    BATCHSIZES(8), ",",  &
                    BATCHSIZES(9)
        CLOSE(98)
        ! 5 repetitions
        DO REPNUM = 1, 5
        !REPNUM = 1
            PRINT *, "Rep: ", REPNUM, ",  N: ", N, ",  D: ", D
            OPEN(98, FILE=TRIM(OUTFILE), STATUS="old", POSITION="append")
            ! loop over all valid problem sizes
            DO I = 1, 9
            !N = 2000
                IBATCH = BATCHSIZES(I)
                ! Allocate memory for this problem size
                ALLOCATE(PTS(D, N), GRAPH(N, N), STAT=IERR)
                IF (IERR .NE. 0) PRINT *, "Error"
                ! Generate filename to open
                WRITE(FILENUM, "(I1)") REPNUM
                FILENAME = "../data-files/" // TRIM(DIMNUM) // "D_data_" &
                           // TRIM(FILENUM) // ".csv"
                ! Open and read data from csv file
                OPEN(99, FILE=TRIM(FILENAME), STATUS="old")
                DO J = 1, N
                    READ(99, *) PTS(:,J)
                END DO
                CLOSE(99)
                ! Calculate the Delaunay graph and time it
                TICK = OMP_GET_WTIME()
                CALL DELAUNAYGRAPH(D, N, PTS, GRAPH, IERR,     &
                                   IBATCH=IBATCH, PMODE=.FALSE.)
                TOCK = OMP_GET_WTIME()
                TOCK = TOCK - TICK
                ! Write output to OUTFILE file
                WRITE(98, "(F12.3)", ADVANCE="no") TOCK
                IF (I < 9) THEN
                    WRITE(98, "(A)", ADVANCE="no") ","
                ELSE
                    WRITE(98, "(A)") ""
                END IF
                ! Free memory
                DEALLOCATE(PTS, GRAPH)
                PRINT *, "      IBATCH: ", IBATCH, "Time: ", TOCK
            END DO
            CLOSE(98)
        END DO
    END DO
END DO
END PROGRAM TEST_BATCHSIZE_S
