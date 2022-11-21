FORT = ifort
CFLAGS = -c
LIBS = -mkl
OPTS = -qopenmp -O3
LEGACY = -nostand
DELGRAPHPATH = ../src
DELSPPATH = $(DELGRAPHPATH)/DelaunaySparse/src
CGALPATH = ../../cgal

all: delgraph_fayans_test cgal-run/test_cgal_fayans

delgraph_fayans_test: test_delgraph_fayans.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) test_delgraph_fayans.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o delgraph_fayans_test

delgraph.o: $(DELGRAPHPATH)/delgraph.f90 delsparse.o
	$(FORT) $(CFLAGS) $(OPTS) $(DELGRAPHPATH)/delgraph.f90 -o delgraph.o

delsparse.o: $(DELSPPATH)/delsparse.f90 
	$(FORT) $(CFLAGS) $(OPTS) $(DELSPPATH)/delsparse.f90 -o delsparse.o

slatec.o : $(DELSPPATH)/slatec.f
	$(FORT) $(CFLAGS) $(OPTS) $(LEGACY) $(DELSPPATH)/slatec.f -o slatec.o

cgal-run/test_cgal_fayans : cgal-run/test_cgal_fayans.cpp
	cd cgal-run && $(CGALPATH)/Scripts/scripts/cgal_create_CMakeLists -s test_cgal_fayans && cmake -DCGAL_DIR=$(CGALPATH) -DCMAKE_BUILD_TYPE=Release . && make

clean:
	rm -f *.o *.mod delgraph_fayans_test
	rm -rf cgal-run/CMakeCache.txt cgal-run/CMakeLists.txt cgal-run/Makefile cgal-run/CMakeFiles cgal-run/CMakeLists.txt.bak cgal-run/cmake_install.cmake cgal-run/test_cgal_fayans
