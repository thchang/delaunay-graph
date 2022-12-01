# DelaunayGraph: Computing the Delaunay Graph in High Dimensions

This directory contains the code for reproducing the experiments
that count simplices and edge density ratios, described in Section 6 of the
accompanying paper.

## Dependencies

To build this directory, you will need the following dependencies:
 * A Fortran 2003+ compliant compiler (``ifort`` is used in our Makefiles)
 * An implementation of Blas and Lapack
 * GNU Make (if you want to use our provided Makefile)

## Building

First, make sure that the ``DelaunaySparse`` submodule has been properly
loaded in ``../src``.
If cloning from GitHub, this can be done via the ``git`` command:

```
git pull --recurse-submodules
```

Next, make sure that you have run the Python script in ``../data-files``
to generate the data sets that we are using.

Finally, modify the environment variables at the top of the included GNU
``Makefile`` in order to reference your preferred Fortran compiler.
Then use the ``make`` command to build the binary executables, which can be
run to reproduce our results.

### Running Experiments

The file ``delsparse.f90`` is a modification of ``../src/delsparse.f90``,
which has been made to count edges and unique simplices in the solution
set returned by DelaunaySparse.
Users should not need to concern themselves with this file, other than
ensuring that it is contained in this directory.

The file ``count_delgraph.f90`` builds the binary ``delgraph_count``
via the ``make`` command.
This binary can be run to produce the output files of the form
``delgraph_simp_counts_*.csv`` and ``delgraph_edge_counts_*.csv``,
as seen in ``../performance-results``.
