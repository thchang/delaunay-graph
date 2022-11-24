FORT = ifort
CFLAGS = -c
LIBS = -mkl
OPTS = -qopenmp -O3
LEGACY = -nostand
DELGRAPHPATH = ../src
DELSPPATH = $(DELGRAPHPATH)/DelaunaySparse/src

all: delgraph_test_4d delgraph_test_8d delgraph_test_12d delgraph_test_16d delgraph_test_20d

delgraph_test_4d: test_delgraph_4d.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) test_delgraph_4d.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o delgraph_test_4d

delgraph_test_8d: test_delgraph_8d.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) test_delgraph_8d.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o delgraph_test_8d

delgraph_test_12d: test_delgraph_12d.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) test_delgraph_12d.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o delgraph_test_12d

delgraph_test_16d: test_delgraph_16d.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) test_delgraph_16d.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o delgraph_test_16d

delgraph_test_20d: test_delgraph_20d.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) test_delgraph_20d.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o delgraph_test_20d

delgraph.o: $(DELGRAPHPATH)/delgraph.f90 delsparse.o
	$(FORT) $(CFLAGS) $(OPTS) $(DELGRAPHPATH)/delgraph.f90 -o delgraph.o

delsparse.o: $(DELSPPATH)/delsparse.f90 
	$(FORT) $(CFLAGS) $(OPTS) $(DELSPPATH)/delsparse.f90 -o delsparse.o

slatec.o : $(DELSPPATH)/slatec.f
	$(FORT) $(CFLAGS) $(OPTS) $(LEGACY) $(DELSPPATH)/slatec.f -o slatec.o

clean:
	rm -f *.o *.mod delgraph_test_4d delgraph_test_8d delgraph_test_12d delgraph_test_16d delgraph_test_20d
