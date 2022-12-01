# DelaunayGraph: Computing the Delaunay Graph in High Dimensions

This repo contains the Fortran 2008 source code implementing the
edge-checking algorithm described in the following submission to
SoCG 2023:

"Computing the Delaunay Graph in High Dimensions.
Anonymous Authors.
Under review for publication in Symposium on Computational Geometry (SoCG '23)."

The ``*-experiments`` subdirectories also contain all of the
source code and scripts needed to reproduce the corresponding experiments in
Section 3, 4, 5, and 6 of the paper.

## Dependencies

Certain dependencies for the code and experiments are available from
GitHub.
These have been included as submodules of this repo for convenience.

To fetch all of these submodules, after cloning this repository use:

```
git pull --recurse-submodules
```

Please note that each of the submodules comes from its own separate
GitHub page, which is not affiliated with this page and may carry its
own license.

In addition to the sumbmodules, to build the ``DelaunayGraph`` code located
in the ``src`` directory, you will need the following dependencies:
 * A Fortran 2003+ compliant compiler (``ifort`` is used in our Makefiles)
 * An implementation of Blas and Lapack
 * GNU Make (if you want to use our provided Makefile)

To build/reproduce the CGAL experiments, you will also need the following:
 * A C++ 14+ compiler (gcc/g++ is used by CGAL's default cmake scripts)
 * CMake
 * GNU Make
 * Boost
 * GMP
 * MPFR
 * eigen3/Eigen

And to generate the 5 datasets at each problem dimension that we ran on
in our experiments, you will need:
 * Python 3.6+
 * numpy

## Building and Testing

### Cloning

First, clone this repository from GitHub.

### Building each subdirectory

Then, make sure that you have all of the required dependencies for
the specific subdirectory that you want to build.
If you are unsure, check the ``REQUIREMENTS`` list in that specific
subdirectory.

Finally, use the included GNU ``Makefile`` in each subdirectory to build
its binary files.

The exceptions to this rule are the submodule directories:
 * ``cgal``,
 * ``src/DelaunaySparse``, and
 * ``vtmop``
which are not explicitly part of this project, but fetched automatically
to reduce the dependency load.

Also the ``data-files`` subdirectory contains only a single Python script
for generating data files used by other directories.
You must generate these files before running the code in *any* of the
other subdirectories.

Finally, the ``results`` subdirectory contains only performance data.

### Testing

You can run the sample executables in the ``src`` directory to make sure
that ``DelaunayGraph`` has built correctly.

First, make sure that the ``data-files`` have been generated, then
run the following command:

```
make test
```

## Directory Structure

This repository is divided into the following subdirectories.
Each subdirectory contains its own ``README.md`` file, ``REQUIREMENTS``
list, and GNU ``Makefile``:
 * ``src`` : contains the main source code for building the ``DelaunayGraph``
   edge-checking code, described in the accompanying submission.
   This directory also contains 2 test-cases, testing each of the serial
   and (OpenMP) parallel implementations and checking their outputs against
   each other to confirm correctness.
   These tests are automatically called on a subset of the smallest problem
   in the ``data-files`` directory, so note that the sample data files
   must be built first or the ``Makefile``'s test commands will fail.
 * ``data-files`` : contains a copy of the real-world dataset used in
   Section 5 of the accompanying submission.
   Additionally, this subdirectory contains a Python script for generating
   all of the synthetic problems using a fixed random seed.
   The contents of ``data-files`` must be generated before the contents of
   ``src`` can be tested or any of the experiments can be run.
 * ``batchsize-experiments`` : contains the code for reproducing the
   experiments with varying batch sizes, described in Section 3.1 of the
   accompanying paper.
 * ``delgraph-experiments`` : contains the code for reproducing all serial
   experiments involving the ``DelaunayGraph`` code, as described in
   Sections 3.2 and 4 of the paper.
 * ``vtmop-experiments`` : contains the code for reproducing all serial
   experiments involving the ``VTMOP`` implementation, as described in
   Section 3.2 of the paper.
 * ``cgal-experiments`` : contains the code for reproducing all serial
   experiments involving ``CGAL`` implementation, as described in
   Section 4 of the paper.
 * ``parallel-experiments`` : contains the code for reproducing all parallel
   scaling experiments involving the ``data-files/homogeneous_fayans_pf.csv``
   dataset, as described in Section 5 of the paper.
 * ``topology-experiments`` : contains the code for reproducing the
   experiments counting edges and simplices in the solution, as described
   in Section 6 of the paper. This directory also contains a modification
   of the ``delgraph.f90`` file in ``src``, which allows us to record and
   return topological properties of the solution.
 * ``performance-results`` contains the raw output from our performance
   results, collected by running the code and scripts in the various
   experiment directories on the HPC machine ``XXX``.

Note that the following three subdirectories are submodules, which are not
explicitly part of this project:
 * ``src/DelaunaySparse`` -- used to build DelaunayGraph code
 * ``vtmop`` -- used for VTMOP experiments
 * ``cgal`` -- used for CGAL experiments

## License

The ``DelaunayGraph`` edge-checking code in the ``src`` directory carries
a BSD 3-clause license.
See ``src/LICENSE``.

All experiments repositories carry the same license as the libraries that
they reference.
See their specific GitHub repos for information on those.

## Support

To cite this work, please use:

```
@misc{delaunaygraph
    title={Computing the {D}elaunay Graph in High Dimensions},
    author={Anonymous Authors},
    note={Under review, will be updated in the future}
    }
```

For questions, please contact:
 * Anonymous Authors (anonymous@authors.net)
