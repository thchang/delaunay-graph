# DelaunayGraph: Computing the Delaunay Graph in High Dimensions

This directory contains the code for reproducing all serial
experiments involving CGAL, as described in Section 4 of the paper.

## Dependencies

To build this directory, you will need the following dependencies:
 * A C++ 14+ compiler (gcc/g++ is used by CGAL's default cmake scripts)
 * CMake
 * GNU Make
 * Boost
 * GMP
 * MPFR
 * eigen3/Eigen

## Building

First, make sure that the ``cgal`` submodule has been properly
loaded in ``..``.
If cloning from GitHub, this can be done via the ``git`` command:

```
git pull --recurse-submodules
```

Next, make sure that you have run the Python script in ``../data-files``
to generate the data sets that we are using.

Finally, use the ``make`` command to build the binary executables, which
can be run to reproduce our results.

### Running Experiments

Each directory ``*d-graph`` contains a single ``.cpp`` file for reproducing
the experiments in Section 4 of the paper, at that dimension.
The directory ``12d-graph-small`` contains a modification of ``12d-graph``,
which only runs the smallest problem size since all larger problem
sizes produced a memory error on our HPC machines.

The ``make`` command generates a binary named
``test_cgal_*d`` in each of the corresponding directories.
This executable can be run to produce the result files named ``results.csv``,
which corresponds to the file ``cgal_results_*d.csv``,
in ``../performance-results``.
