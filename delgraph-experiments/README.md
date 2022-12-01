# DelaunayGraph: Computing the Delaunay Graph in High Dimensions

This directory contains the code for reproducing all serial
experiments involving the ``DelaunayGraph`` code, as described in
Sections 3.2 and 4 of the paper.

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

Each filename ``test_delgraph_*d.f90`` contains the source code for
recreating our tests in a certain dimension.
Note that the range of problem sizes have been adjusted in accordance
with problems that could be completed within 24 hrs walltime on our
HPC machines.

The ``make`` command generates binaries named
``delgraph_test_*d``, which can be run to produce the result files
``delgraph_results_*d.csv``, as seen in ``../performance-results``.
