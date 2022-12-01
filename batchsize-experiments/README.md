# DelaunayGraph: Computing the Delaunay Graph in High Dimensions

This directory contains the code for reproducing the
experiments with varying batch sizes, described in Section 3.1 of the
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

The files ``initial_test_batchsize_small.f90`` and
``initial_test_batchsize_large.f90`` contains the source code for
recreating our initial round of batch size experiments, appearing in Figure 1
of the paper.
The ``make`` command generates binaries named
``initial_batchs`` and ``initial_batchl``.
Running these tests will produce the output files
``initial_batch_size_results_*_*.csv``, as seen in
``../performance-results``.

The file ``time_batchsizes.f90`` produces the binary ``time_batchsizes``,
which can be run to generate the result files ``batch_size_results_*_*.csv``,
as seen in ``../performance-results``, and appearing in Table 1 and
the Appendix of the paper.
