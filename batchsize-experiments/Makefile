FORT = ifort
CFLAGS = -c
LIBS = -mkl
OPTS = -qopenmp -O3
LEGACY = -nostand
DELGRAPHPATH = ../src
DELSPPATH = $(DELGRAPHPATH)/DelaunaySparse/src

all: batchs batchl

batchs: test_batchsize_small.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) test_batchsize_small.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o batchs

batchl: test_batchsize_large.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) test_batchsize_large.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o batchl

delgraph.o: $(DELGRAPHPATH)/delgraph.f90 delsparse.o
	$(FORT) $(CFLAGS) $(OPTS) $(DELGRAPHPATH)/delgraph.f90 -o delgraph.o

delsparse.o: $(DELSPPATH)/delsparse.f90 
	$(FORT) $(CFLAGS) $(OPTS) $(DELSPPATH)/delsparse.f90 -o delsparse.o

slatec.o : $(DELSPPATH)/slatec.f
	$(FORT) $(CFLAGS) $(OPTS) $(LEGACY) $(DELSPPATH)/slatec.f -o slatec.o

clean:
	rm -f *.o *.mod samples samplep batchs batchl
