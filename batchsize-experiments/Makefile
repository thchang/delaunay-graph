FORT = ifort
CFLAGS = -c
LIBS = -mkl
OPTS = -qopenmp -O3
LEGACY = -nostand
DELGRAPHPATH = .
DELSPPATH = ../src/DelaunaySparse/src

all: initial_batchs initial_batchl time_batchsizes delgraph_count

initial_batchs: initial_test_batchsize_small.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) initial_test_batchsize_small.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o initial_batchs

initial_batchl: initial_test_batchsize_large.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) initial_test_batchsize_large.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o initial_batchl

time_batchsizes: time_batchsizes.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) time_batchsizes.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o time_batchsizes

delgraph_count: count_delgraph.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) count_delgraph.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o delgraph_count

delgraph.o: $(DELGRAPHPATH)/delgraph.f90 delsparse.o
	$(FORT) $(CFLAGS) $(OPTS) $(DELGRAPHPATH)/delgraph.f90 -o delgraph.o

delsparse.o: $(DELSPPATH)/delsparse.f90 
	$(FORT) $(CFLAGS) $(OPTS) $(DELSPPATH)/delsparse.f90 -o delsparse.o

slatec.o : $(DELSPPATH)/slatec.f
	$(FORT) $(CFLAGS) $(OPTS) $(LEGACY) $(DELSPPATH)/slatec.f -o slatec.o

clean:
	rm -f *.o *.mod delgraph_count time_batchsizes initial_batchs initial_batchl
