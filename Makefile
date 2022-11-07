# Set the compiler and flags here
F90 = gfortran -std=f2008 -fopenmp
F77 = gfortran -std=legacy -fopenmp
# Set the build flags here
COMP = -c
#LIBS = -llapack -lblas
# List of object files
OBJS = vtmop.o linear_shepard.o svtdirect.o bvtdirect.o \
	shared_modules.o delsparse.o qnstop.o slatec.o lapack.o blas.o

# Execute both serial and parallel
all : delaunay_graph_test_s delaunay_graph_test_p cgal_build
	#cd experiments && python3 generate_data.py
	#./delaunay_graph_test_s
	#export OMP_NESTED=TRUE && export OMP_NUM_THREADS=2,2 && ./delaunay_graph_test_p

experiments/test_cgal : experiments/test_cgal.cpp
	cd experiments && ../cgal/Scripts/scripts/cgal_create_CMakeLists -s test_cgal && cmake -DCGAL_DIR=../cgal -DCMAKE_BUILD_TYPE=Debug . && make

delaunay_graph_test_s : experiments/test_del_s.f90 $(OBJS)
	$(F90) experiments/test_del_s.f90 $(OBJS) $(LIBS) -o delaunay_graph_test_s

delaunay_graph_test_p : experiments/test_del_p.f90 $(OBJS)
	$(F90) experiments/test_del_p.f90 $(OBJS) $(LIBS) -o delaunay_graph_test_p

vtmop.o : vtmop/src/vtmop.f90 delsparse.o linear_shepard.o svtdirect.o \
	bvtdirect.o qnstop.o
	$(F90) $(COMP) vtmop/src/vtmop.f90 -o vtmop.o

delsparse.o : vtmop/src/delsparse.f90 shared_modules.o
	$(F90) $(COMP) vtmop/src/delsparse.f90 -o delsparse.o

linear_shepard.o : vtmop/src/linear_shepard.f90 shared_modules.o
	$(F90) $(COMP) vtmop/src/linear_shepard.f90 -o linear_shepard.o

qnstop.o : vtmop/src/qnstop.f90 shared_modules.o
	$(F90) $(COMP) vtmop/src/qnstop.f90 -o qnstop.o

svtdirect.o : vtmop/src/sVTdirect.f90 shared_modules.o
	$(F90) $(COMP) vtmop/src/sVTdirect.f90 -o svtdirect.o

bvtdirect.o : vtmop/src/bVTdirect.f90 shared_modules.o
	$(F90) $(COMP) vtmop/src/bVTdirect.f90 -o bvtdirect.o

shared_modules.o : vtmop/src/shared_modules.f90
	$(F90) $(COMP) vtmop/src/shared_modules.f90 -o shared_modules.o

slatec.o : vtmop/src/slatec.f
	$(F77) $(COMP) vtmop/src/slatec.f -o slatec.o

lapack.o : vtmop/src/lapack.f
	$(F77) $(COMP) vtmop/src/lapack.f -o lapack.o

blas.o : vtmop/src/blas.f
	$(F77) $(COMP) vtmop/src/blas.f -o blas.o

clean :
	rm -f *.o *.mod delaunay_graph_test_s delaunay_graph_test_p
	rm -rf experiments/CMakeCache.txt experiments/CMakeLists.txt experiments/Makefile experiments/CMakeFiles experiments/CMakeLists.txt.bak experiments/cmake_install.cmake
