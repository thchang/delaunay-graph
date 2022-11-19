# DelaunayGraph: Computing the Delaunay Graph in High Dimensions

This subdirectory contains the Fortran 2008 source code implementing the
edge-checking algorithm described in the following submission to
SoCG 2023:

"Computing the Delaunay Graph in High Dimensions.
Anonymous Authors.
Under review for publication in Symposium on Computational Geometry (SoCG '23)."

## Dependencies

The dependencies are described in the ``REQUIREMENTS`` file in this
directory, but we also include them here for convenience:
 * A Fortran 2003+ compliant compiler (``ifort`` is used in our Makefiles)
 * An implementation of Blas and Lapack
 * GNU Make (if you want to use our provided Makefile)

In addition to these requirements, the primary requirement for building
the DelaunayGraph code is ``DelaunaySparse`` (ACM TOMS Alg.\ 1012).
However, it is automatically fetched with this repository via GitHub
submodules.

## Building and Testing

Using your favorite Fortran compiler as ``$(FORT)$``, the command to build
all object files, but not link is:

```
$(FORT) $(CFLAGS) $(OPTS) DelaunaySparse/src/delsparse.f90 delgraph.f90 DelaunaySparse/src/slatec.f $(LIBS)
```

where
 * ``$(CFLAGS)`` is the compiler flag to build without linking,
 * ``$(OPTS)`` are compiler options, which must contain the option to build
   with OpenMP and the compiler option for legacy code (since ``slatec.f``
   contains old-style Fortran), and
 * ``$(LIBS)`` must contain a link to your system's Blas and Lapack libraries.

To build and link, for example, to the sample program ``test_del_s.f90``,
use the following command:

```
$(FORT) $(OPTS) test_del_s.f90 DelaunaySparse/src/delsparse.f90 delgraph.f90 DelaunaySparse/src/slatec.f $(LIBS) -o test_del_s.o
```

Alternatively, you can use the included GNU ``Makefile`` to build and/or
link all binary files/executables in this directory.

### Testing

To check that the installation is correct, first make sure that the
sample data files in ``../data-files`` have been built.

Then, run the two test cases (serial and parallel) and make sure that they
produce identical output by using the ``diff`` command.
To do so, use the command:

```
make test
```

## File Contents

This directory contains the following files/subdirectories:
 * ``DelaunaySparse`` : GitHub submodule containing the ``DelaunaySparse``
   source code (as published in ACM TOMS Alg.\ 1012). Please note that this
   package has a different author list, preferred citation, and ``LICENSE``
   file;
 * ``delgraph.f90`` : the Fortran 2008 source code for the DelaunayGraph
   edge-checking algorithm;
 * ``LICENSE`` : the BSD 3-clause for the code in this directory (but no
   ``DelaunaySparse``,
 * ``Makefile`` : a sample GNU Makefile;
 * ``README.md`` : this file;
 * ``REQUIREMENTS`` : the list of all dependencies for this subdirectory;
 * ``test_del_s.f90`` : runs DelaunayGraph on one of the data files in
   ``../data-files`` using serial execution; and
 * ``test_del_p.f90`` : runs DelaunayGraph on one of the data files in
   ``../data-files`` using parallel execution.

## License

The ``delgraph.f90`` edge-checking code in this directory carries
a BSD 3-clause license.
See ``LICENSE``.

The ``DelaunaySparse`` submodule carries its own separate license.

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
