
! Module and subroutines implementing a fast algorithm for calculating the
! Delaunay graph in high dimensions.
!
! Modified version that counts the number of unique simplices needed to
! compute the solution.
!
! Forked from https://github.com/vtopt/VTMOP : 11/22 by XXX (XXX)
! Modified to batch interpolation points     : 11/22 (XXX)
! Modified to count simplices                : 11/22 (XXX)
!
MODULE DELAUNAYGRAPH_MOD
! Use the R8 data type from HOMPACK90 for approximately 64-bit precision on
! all known machines.
USE REAL_PRECISION, ONLY : R8

! Interfaces for external procedures.
INTERFACE

   ! DELAUNAYGRAPH interface.
   SUBROUTINE DELAUNAYGRAPH( D, N, PTS, GRAPH, IERR, EPS, IBUDGET, IBATCH, &
                             PMODE, NSIMPS, NEDGES )
      USE REAL_PRECISION
      ! Input arguments.
      INTEGER, INTENT(IN) :: D, N
      REAL(KIND=R8), INTENT(INOUT) :: PTS(:,:)
      ! Output arguments.
      LOGICAL, INTENT(OUT) :: GRAPH(:,:)
      INTEGER, INTENT(OUT) :: IERR
      ! Optional arguments.
      REAL(KIND=R8), OPTIONAL, INTENT(IN) :: EPS
      INTEGER, OPTIONAL, INTENT(IN) :: IBUDGET
      INTEGER, OPTIONAL, INTENT(IN) :: IBATCH
      LOGICAL, OPTIONAL, INTENT(IN) :: PMODE
      INTEGER, OPTIONAL, INTENT(OUT) :: NSIMPS
      INTEGER, OPTIONAL, INTENT(OUT) :: NEDGES
   END SUBROUTINE DELAUNAYGRAPH

END INTERFACE

END MODULE DELAUNAYGRAPH_MOD


! The subroutine DELAUNAYGRAPH is an external procedure, whose interface is
! defined in the DELAUNAYGRAPH_MOD module.

SUBROUTINE DELAUNAYGRAPH(D, N, PTS, GRAPH, IERR, EPS, IBUDGET, IBATCH, PMODE, &
                         NSIMPS, NEDGES)
! This subroutine produces the Delaunay graph for a set of N points in R^D
! using DELAUNAYSPARSE. Run times have been observed empirically; a worst-case
! run-time bound for the algorithm has not been established. If DELAUNAYSPARSE
! reports that PTS
! is embedded in a lower-dimensional linear manifold (error code 31), then
! PTS is projected onto the span of its left singular vectors with nonzero
! singular values (i.e., principle component analysis).
!
!
! On input:
!
! D is the dimension of the space for PTS.
!
! N is the number of data points in PTS.
!
! PTS(1:D,1:N) is a real matrix with N columns, each containing the
!    coordinates of a single data point in R^D.
!
!
! On output:
!
! PTS has been rescaled and shifted. All the data points in PTS are now
!    contained in the unit hyperball in R^D.
!
! GRAPH(1:N,1:N) is a symmetric matrix of type LOGICAL containing the
!    Delaunay graph structure. If GRAPH(I,J) is .TRUE., then the vertices
!    PTS(:,I) and PTS(:,J) are Delaunay neighbors in some Delaunay
!    triangulation. Otherwise, if GRAPH(I,J) is .FALSE., then PTS(:,I) and
!    PTS(:,J) are not neighbors in some Delaunay triangulation.
!
! IERR is an integer error flag. For the most part, IERR relays
!    error codes from DELAUNAYSPARSE{S|P}.
!    The error codes are:
!
! 00 : Successfully interpolated all midpoints and constructed the Delaunay
!      graph structure.
! 01 : Too few points were provided to compute a complete triangulation.
!      The Delaunay graph was still computed, under the assumption that
!      all points are Delaunay neighbors.
! 02 : The input set PTS is embedded in a lower dimensional linear manifold.
!      The Delaunay graph was still computed for a dimension reduced copy of
!      PTS.
!
! 10 : The dimension D must be positive.
! 12 : The supplied LOGICAL matrix GRAPH(:,:) is not of dimension N x N.
! 13 : The first dimension of PTS does not agree with the dimension D.
! 14 : The second dimension of PTS does not agree with the number of points N.
!
! 26 : The budget supplied in IBUDGET does not contain a positive
!      integer.
! 27 : The batch size supplied in IBATCH does not contain a positive
!      integer or exceeds the maximum number of edges N*(N-1)/2.
!
! 30 : Two or more points in the data set PTS are too close together with
!      respect to the working precision (EPS), which would result in a
!      numerically degenerate simplex.
!
! 40 : An error caused DELAUNAYSPARSE to terminate before the entire
!      Delaunay graph could be computed.
!
! 50 : A memory allocation error occurred while allocating the internal
!      work array for DELAUNAYSPARSE.
! 51 : A memory allocation error occurred while allocating the work arrays
!      for DGESVD, for performing dimension reduction.
! 52 : A memory deallocation error occurred while freeing work arrays for
!      DGESVD.
!
! 60 : The budget was exceeded before the algorithm converged for at least
!      one of the simplices. If the dimension is high, try increasing IBUDGET.
!      This error can also be caused by a working precision EPS that is too
!      small for the conditioning of the problem.
!
! 61 : A value that was judged appropriate later caused LAPACK to encounter a
!      singularity. Try increasing the value of EPS.
!
! 70 : Allocation error for the extrapolation work arrays.
! 71 : The SLATEC subroutine DWNNLS failed to converge during the projection
!      of an extrapolation point onto the convex hull.
! 72 : The SLATEC subroutine DWNNLS has reported a usage error.
! 73 : At least one of the midpoints was ruled significantly outside the
!      convex hull of PTS by DELAUNAYSPARSE. This is a numerical precision
!      issue that should never occur. Consider increasing EPS.
!
!      The errors 72, 80--83, and 90 should never occur, and likely indicate
!      a compiler bug or hardware failure.
! 80 : The LAPACK subroutine DGEQP3 has reported an illegal value.
! 81 : The LAPACK subroutine DGETRF has reported an illegal value.
! 82 : The LAPACK subroutine DGETRS has reported an illegal value.
! 83 : The LAPACK subroutine DORMQR has reported an illegal value.
!
! 90 : The LAPACK subroutine DGESVD has reported an illegal value.
! 91 : The LAPACK subroutine DGESVD has failed to converge.
!
!
! Optional arguments:
!
! EPS contains the working precision for the problem on input. By default,
!    EPS is assigned \sqrt{\mu} where \mu denotes the unit roundoff for the
!    machine. In general, any values that differ by less than EPS are judged
!    as equal, and any weights that are greater than -EPS are judged as
!    nonnegative.  EPS cannot take a value less than the default value of
!    \sqrt{\mu}. If any value less than \sqrt{\mu} is supplied, the default
!    value will be used instead automatically. 
! 
! IBUDGET contains the integer budget for performing flips while
!    iterating toward the simplex containing each interpolation point in Q.
!    This prevents DelaunayFan from falling into an infinite loop when
!    supplied with degenerate or near degenerate data.  By default,
!    IBUDGET=50000. However, for extremely high-dimensional problems and
!    pathological data sets, the default value may be insufficient.
!
! IBATCH contains the integer batch size for chunking out the number of
!    edges to check per call to DELAUNAYSPARSES. When this number is large,
!    redundant computations may be saved since future edges may be found
!    "along the way", however, the overall problem complexity is increased
!    since the cost of checking ahead is proportional to the batch size.
!    Defaults to N/2.
!
! PMODE is a logical value specifying whether to compute the Delaunay graph
!    serially or in parallel.
!
! NSIMPS is an integer-valued output that returns the total number of
!    simplices computed during the construction of the Delaunay graph,
!    when present. When omitted, this value is not computed.
!
! NEDGES is an integer-valued output that returns the total number of
!    edges found during the construction of the Delaunay graph,
!    when present. When omitted, this value is not computed.
!
USE DELSPARSE_MOD
IMPLICIT NONE

! Input arguments.
INTEGER, INTENT(IN) :: D, N
REAL(KIND=R8), INTENT(INOUT) :: PTS(:,:)
! Output arguments.
LOGICAL, INTENT(OUT) :: GRAPH(:,:)
INTEGER, INTENT(OUT) :: IERR
! Optional arguments.
REAL(KIND=R8), OPTIONAL, INTENT(IN) :: EPS
INTEGER, OPTIONAL, INTENT(IN) :: IBUDGET
INTEGER, OPTIONAL, INTENT(IN) :: IBATCH
LOGICAL, OPTIONAL, INTENT(IN) :: PMODE
INTEGER, OPTIONAL, INTENT(OUT) :: NSIMPS
INTEGER, OPTIONAL, INTENT(OUT) :: NEDGES

! Local variables.
INTEGER :: IBATCHL ! Local copy of IBATCH.
INTEGER :: IBUDGETL ! Local copy of IBUDGET.
INTEGER :: I, J, K, L ! Loop iteration variables.
INTEGER :: ISTART, IEND ! Batch start/end indices.
INTEGER :: SIMPS(D+1,N*(N-1)/2) ! Matrix of simplices.
INTEGER :: IERR_LIST(N*(N-1)/2) ! Array of error codes for DELAUNAYSPARSE.
LOGICAL :: NEWSIMP ! Track whether each simplex encountered is new or old.
LOGICAL :: PMODEL ! Local copy of PMODE.
REAL(KIND=R8) :: EPSL ! Local copy of EPS.
REAL(KIND=R8) :: WEIGHTS(D+1,N*(N-1)/2) ! Matrix of interpolation weights.
REAL(KIND=R8) :: Q(D,N*(N-1)/2) ! Matrix of interpolation points.

! Work arrays for DGESVD, only referenced if dimension reduction is required.
INTEGER :: LWORK ! Length of the work array.
REAL(KIND=R8), ALLOCATABLE :: LSV(:,:) ! Left singular vectors.
REAL(KIND=R8), ALLOCATABLE :: PTS_TMP(:,:) ! Copy of points for batching.
REAL(KIND=R8), ALLOCATABLE :: RED_PTS(:,:) ! Dimension reduced PTS.
REAL(KIND=R8), ALLOCATABLE :: RED_Q(:,:) ! Dimension reduced Q.
REAL(KIND=R8), ALLOCATABLE :: S(:) ! Singular values.
REAL(KIND=R8), ALLOCATABLE :: WORK(:) ! Work array.
REAL(KIND=R8) :: U(1), VT(1) ! Optional outputs, not referenced by DGESVD.

! Check whether GRAPH is a legal size.
IF (SIZE(GRAPH, 1) .NE. N .OR. SIZE(GRAPH, 2) .NE. N) THEN
   IERR = 12
   RETURN
END IF
! Compute the machine precision.
EPSL = SQRT(EPSILON(1.0_R8))
! Check for the optional value EPS, and ensure that EPS is large enough.
IF (PRESENT(EPS)) THEN
   IF(EPSL < EPS) EPSL = EPS
END IF
! Set the budget.
IBUDGETL = 50000
! Check for the optional input IBUDGET, and ensure that it is valid.
IF (PRESENT(IBUDGET)) THEN
   IF (IBUDGET < 1) THEN; IERR = 26; RETURN; END IF
   IBUDGETL = IBUDGET
END IF
! Check for the optional input IBATCH, and ensure that it is valid.
IBATCHL = N
IF (PRESENT(IBATCH)) THEN
   IF (IBATCH < 1 .OR. IBATCH > N*(N-1)/2) THEN; IERR = 27; RETURN; END IF
   IBATCHL = IBATCH
END IF
! Get optional input PMODE.
PMODEL = .FALSE.
IF (PRESENT(PMODE)) PMODEL = PMODE

! Initialize the interpolation points.
K = 0
DO I = 1, N
   DO J = I+1, N
      ! Interpolate the midpoint between PTS(:,I) and PTS(:,J).
      Q(:,K+J-I) = (PTS(:,I) + PTS(:,J)) / 2.0_R8
   END DO
   ! Track the offset K.
   K = K + N - I
END DO

! Create a temporary array for copying the contents of the PTS matrix.
ALLOCATE(PTS_TMP(D, N), STAT=IERR)
IF (IERR .NE. 0) THEN
   IERR = 51; RETURN; END IF
! Begin parallel region (over batches of interpolation points in Q).
!$OMP PARALLEL DO &
!
!$OMP& IF(PMODEL), SCHEDULE(DYNAMIC), &
!
! The PRIVATE list specifies uninitialized variables, of which each
! thread has a private copy.
!$OMP& PRIVATE(I, ISTART, IEND, PTS_TMP), &
!
! Any variables not explicitly listed above receive the SHARED scope
! by default and are visible across all threads.
!$OMP& DEFAULT(SHARED)
! Calculate Delaunay interpolant in batch sizes of IBATCHL.
DO I = 1, N*(N-1)/2, IBATCHL
   ! Calculate the batch size for this iteration.
   ISTART = I
   IEND = MIN(ISTART + IBATCHL-1, N*(N-1)/2)
   ! Copy the contents of PTS into PTS_TMP.
   PTS_TMP(:,:) = PTS(:,:)
   ! Compute the Delaunay simplices containing the midpoints serially.
   CALL DELAUNAYSPARSES( D, N, PTS_TMP, IEND-ISTART+1, Q(:,ISTART:IEND), &
                         SIMPS(:,ISTART:IEND), WEIGHTS(:,ISTART:IEND),   &
                         IERR_LIST(ISTART:IEND), EPS=EPSL,               &
                         IBUDGET=IBUDGETL, EXACT=.FALSE. )
END DO
!$OMP END PARALLEL DO
! Free the temporary memory.
DEALLOCATE(PTS_TMP, STAT=IERR)
IF (IERR .NE. 0) THEN
   IERR = 52; RETURN; END IF
! Check for errors in DELAUNAYSPARSES calls.
DO I = 1, N*(N-1)/2
   IF(IERR_LIST(I) .GT. 2) THEN
      IERR = IERR_LIST(I) ! Pass the error code on.
   ELSE IF(IERR_LIST(I) .EQ. 2) THEN
      IERR = 73; END IF ! Error code 2 -> 73.
END DO

! Handle relevant error codes for DELAUNAYGRAPH.
IF (IERR .EQ. 11) THEN
   ! N is too small to triangulate PTS, so all PTS are considered neighbors.
   GRAPH(:,:) = .TRUE.
   FORALL ( I = 1 : N ) GRAPH(I,I) = .FALSE.
   IERR = 1
ELSE IF (IERR .EQ. 31) THEN
   ! PTS lie in a lower dimensional linear manifold. Reduce the dimension
   ! and retry the triangulation.

   ! Allocate the left singular vectors and singular values.
   ALLOCATE(LSV(D,N), S(D), STAT=IERR)
   IF (IERR .NE. 0) THEN
      IERR = 51; RETURN; END IF
   ! Query the optimal size for WORK and store in LWORK.
   LWORK = -1
   CALL DGESVD('O', 'N', D, N, LSV, D, S, VT, 1, VT, 1, U, LWORK, IERR)
   IF (IERR < 0) THEN
      IERR = 90; RETURN
   ELSE IF (IERR > 0) THEN
      IERR = 91; RETURN; END IF
   LWORK = INT(U(1))
   ! Allocate the input/output matrix.
   ALLOCATE(WORK(LWORK), STAT=IERR)
   IF (IERR .NE. 0) THEN
      IERR = 51; RETURN; END IF
   ! Copy the input array.
   LSV(:,:) = PTS(:,:)
   ! Compute the SVD and overwrite LSV with the left singular vectors.
   ! The dummy arguments U and VT are not referenced for these settings.
   CALL DGESVD('O', 'N', D, N, LSV, D, S, U, 1, VT, 1, WORK, LWORK, IERR)
   IF (IERR < 0) THEN
      IERR = 90; RETURN
   ELSE IF (IERR > 0) THEN
      IERR = 91; RETURN; END IF
   ! Perform the dimension reduction by eliminating directions with small
   ! singular values.
   DO I = 1, D; IF (S(I) < EPSL) EXIT; END DO
   I = I - 1
   ! Free the memory that was used for the SVD.
   DEALLOCATE(S, WORK, STAT=IERR)
   IF (IERR .NE. 0) THEN
      IERR = 52; RETURN; END IF
   ! Allocate and initialize the reduced data and interpolation point sets.
   ALLOCATE(RED_PTS(I,N), RED_Q(I,N*(N-1)/2), STAT=IERR)
   IF (IERR .NE. 0) THEN
      IERR = 51; RETURN; END IF
   RED_PTS(:,:) = 0.0_R8
   RED_Q(:,:) = 0.0_R8
   ! Compute the projection RED_PTS(1:I,1:N) = LSV(1:D,1:I)^T PTS(1:D,1:N).
   CALL DGEMM('T', 'N', I, N, D, 1.0_R8, LSV, D, PTS, D, 0.0_R8, RED_PTS, I)
   ! Compute the projection RED_Q(1:I,1:N) = LSV(1:D,1:I)^T Q(1:D,:)
   CALL DGEMM('T', 'N', I, N*(N-1)/2, D, 1.0_R8, LSV, D, Q, D, 0.0_R8, RED_Q, I)
   ! Create a temporary array for copying the contents of the PTS matrix.
   ALLOCATE(PTS_TMP(I, N), STAT=IERR)
   IF (IERR .NE. 0) THEN
      IERR = 51; RETURN; END IF
   ! Begin parallel region (over batches of interpolation points in Q).
   !$OMP PARALLEL DO &
   !
   !$OMP& IF(PMODEL), SCHEDULE(DYNAMIC), &
   !
   ! The PRIVATE list specifies uninitialized variables, of which each
   ! thread has a private copy.
   !$OMP& PRIVATE(J, ISTART, IEND, PTS_TMP), &
   !
   ! Any variables not explicitly listed above receive the SHARED scope
   ! by default and are visible across all threads.
   !$OMP& DEFAULT(SHARED)
   ! Calculate Delaunay interpolant in batch sizes of IBATCHL.
   DO J = 1, N*(N-1)/2, IBATCHL
      ! Calculate the batch size for this iteration.
      ISTART = J
      IEND = MIN(ISTART + IBATCHL-1, N*(N-1)/2)
      ! Copy the contents of PTS into PTS_TMP.
      PTS_TMP(:,:) = RED_PTS(:,:)
      ! Compute the Delaunay simplices containing the midpoints serially.
      CALL DELAUNAYSPARSES( I, N, PTS_TMP, IEND-ISTART+1, RED_Q(:,ISTART:IEND), &
                            SIMPS(:,ISTART:IEND), WEIGHTS(1:I+1,ISTART:IEND),   &
                            IERR_LIST(ISTART:IEND), EPS=EPSL,                   &
                            IBUDGET=IBUDGETL, EXACT=.FALSE. )
   END DO
   !$OMP END PARALLEL DO
   SIMPS(I+2:D+1,:) = 0
   ! Free temporary memory.
   DEALLOCATE(PTS_TMP, STAT=IERR)
   IF (IERR .NE. 0) THEN
      IERR = 52; RETURN; END IF
   ! Check for errors.
   IERR = 2
   DO I = 1, N
      IF(IERR_LIST(I) > 2) THEN
         IERR = IERR_LIST(I) ! Pass the error code on.
      ELSE IF(IERR_LIST(I) .EQ. 2) THEN
         IERR = 73; END IF ! Error code 2 -> 73.
   END DO

   ! Free the temporary data matrices used for dimension reduction.
   DEALLOCATE(RED_PTS, RED_Q, LSV, STAT=IERR)
   IF (IERR .NE. 0) THEN
      IERR = 52; RETURN; END IF
END IF

! If an error code persists, quit.
IF (IERR .GE. 10) RETURN

! Initialize the Delaunay graph.
GRAPH(:,:) = .FALSE.
! Construct the Delaunay graph from the resulting simplices.
K = 0
DO I = 1, N
   DO J = I+1, N
      ! Check SIMPS(:,K+J-I) for any edge between PTS(:,I) and PTS(:,J).
      IF (ANY(SIMPS(:,K+J-I) .EQ. I) .AND. ANY(SIMPS(:,K+J-I) .EQ. J)) THEN
         GRAPH(I,J) = .TRUE.; GRAPH(J,I) = .TRUE.;  END IF

      ! If SIMPS(:,K+J-I) does not contain the edge ( PTS(:,I), PTS(:,J) ),
      ! then SIMPS(:,K+J-I) serves as a certificate of separation in some
      ! Delaunay triangulation of PTS.
   END DO
   ! Track the offset K.
   K = K + N - I
END DO

! Only perform this O(N^4) check if the optional output NSIMPS is requested.
IF (PRESENT(NSIMPS)) THEN
   ! Initialize the offset counter K and number of unique simplices to 0.
   NSIMPS = 0
   K = 0
   DO I = 1, N
      DO J = I+1, N
         ! Check SIMPS(:,K+J-I) to see if it contains the vertices of a
         ! "new" simplex.
         NEWSIMP = .TRUE.
         DO L = 1, K+J-I-1
            IF (ALL(SIMPS(:,K+J-I) .EQ. SIMPS(:,L))) THEN
               NEWSIMP = .FALSE.
               EXIT
            END IF
         END DO
         IF (NEWSIMP) NSIMPS = NSIMPS + 1
      END DO
      ! Track the offset K.
      K = K + N - I
   END DO
END IF

IF (PRESENT(NEDGES)) THEN
   ! Count up the number of edges in the final graph.
   NEDGES = 0
   DO I = 1, N
      DO J = I+1, N
         ! Check whether this is an edge in the graph.
         IF (GRAPH(I,J)) THEN
            NEDGES = NEDGES + 1
         END IF
      END DO
   END DO
END IF

RETURN
END SUBROUTINE DELAUNAYGRAPH
