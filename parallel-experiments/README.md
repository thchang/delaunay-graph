# DelaunayGraph: Computing the Delaunay Graph in High Dimensions

This directory contains the code for reproducing all parallel
scaling experiments involving the ``data-files/homogeneous_fayans_pf.csv``
dataset, as described in Section 5 of the paper.

## Dependencies

To build the DelaunayGraph tests in this directory, you will need
the following dependencies:
 * A Fortran 2003+ compliant compiler (``ifort`` is used in our Makefiles)
 * An implementation of Blas and Lapack
 * GNU Make (if you want to use our provided Makefile)

To build the CGAL tests in this directory (located in the ``cgal-run``
subdirectory), you will need the following dependencies:
 * A C++ 14+ compiler (gcc/g++ is used by CGAL's default cmake scripts)
 * CMake
 * GNU Make
 * Boost
 * GMP
 * MPFR
 * eigen3/Eigen

## Building

First, make sure that the ``cgal`` submodule has been properly
loaded in ``..`` and the ``DelaunaySparse`` submodule has been properly
loaded in ``../src``.
If cloning from GitHub, this can be done via the ``git`` command:

```
git pull --recurse-submodules
```

Next, adjust the environment variables in the included ``Makefile`` and
use the ``make`` command to build the binary executables, which
can be run to reproduce our results.

### Running Experiments

The directory ``cgal-run`` contains a single ``.cpp`` file for reproducing
the CGAL reference line in Section 6 of the paper.
When the ``make`` command is run, it generates the binary
``cgal-run/test_cgal_fayans``, which can be run to produce a result file
named ``cgal_results_fayans.csv``, as included
in ``../performance-results``.

The file ``test_delgraph_fayans.f90`` builds the binary
``delgraph_fayans_test``, which can be run to produce a result file named
``delgraph_fayans_results.csv``, as included
in ``../performance-results``.
