FORT = ifort
CFLAGS = -c
LIBS = -mkl
OPTS = -qopenmp -O3
LEGACY = -nostand
DELGRAPHPATH = ../src
DELSPPATH = $(DELGRAPHPATH)/DelaunaySparse/src

all: delgraph_serial_test delgraph_parallel_test

delgraph_serial_test: test_del_s.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) test_del_s.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o delgraph_serial_test

delgraph_parallel_test: test_del_p.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) test_del_p.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o delgraph_parallel_test

delgraph.o: $(DELGRAPHPATH)/delgraph.f90 delsparse.o
	$(FORT) $(CFLAGS) $(OPTS) $(DELGRAPHPATH)/delgraph.f90 -o delgraph.o

delsparse.o: $(DELSPPATH)/delsparse.f90 
	$(FORT) $(CFLAGS) $(OPTS) $(DELSPPATH)/delsparse.f90 -o delsparse.o

slatec.o : $(DELSPPATH)/slatec.f
	$(FORT) $(CFLAGS) $(OPTS) $(LEGACY) $(DELSPPATH)/slatec.f -o slatec.o

clean:
	rm -f *.o *.mod delgraph_serial_test delgraph_parallel_test
