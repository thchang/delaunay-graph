#!/bin/bash

make delgraph_fayans_test

export OMP_NUM_THREADS=1
./delgraph_fayans_test

export OMP_NUM_THREADS=8
./delgraph_fayans_test

export OMP_NUM_THREADS=16
./delgraph_fayans_test

export OMP_NUM_THREADS=24
./delgraph_fayans_test

export OMP_NUM_THREADS=32
./delgraph_fayans_test

export OMP_NUM_THREADS=40
./delgraph_fayans_test

export OMP_NUM_THREADS=48
./delgraph_fayans_test

export OMP_NUM_THREADS=56
./delgraph_fayans_test

export OMP_NUM_THREADS=64
./delgraph_fayans_test
