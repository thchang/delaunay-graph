# DelaunayGraph, VTMOP, and CGAL Performance Results

This repo contains the raw performance results from all experiments,
as described in Section 3, 4, and 5 of the SoCG '23 submission:

"Computing the Delaunay Graph in High Dimensions.
Anonymous Authors.
Under review for publication in Symposium on Computational Geometry (SoCG '23)."

All files are in CSV format (although due to unformatted print dumps,
each cell may contain additional whitespace).
The filenames indicate which experiments the results correspond to,
with the following convention:
 - ``initial_batch_size_results_*_*.csv`` correspond to the first rount of
   batchsize experiments from Section 3.1;
 - ``batch_size_results_*_*.csv`` correspond to the second round of
    batchsize experiments from Section 3.1;
 - ``*_results_*d.csv`` correspond to the serial scaling experiments, from
   Sections 3.2 and 4;
 - ``*_results_fayans.csv`` correspond to the parallel scaling experiments,
   from Section 5; and
 - ``delgraph_simp_counts_*.csv`` and ``delgraph_edge_counts_*.csv``
   correspond to the simplex/edge counts from Section 6.

All corresponding input data files, whose Delaunay graph computation was
timed to produce these results either exist or can be generated from the
``../data-files`` directory.
