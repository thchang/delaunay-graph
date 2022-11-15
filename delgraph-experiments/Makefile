FORT = gfortran
CFLAGS = -c
LIBS = -lblas -llapack
OPTS = -fopenmp 
LEGACY = -std=legacy
DELGRAPHPATH = ../src
DELSPPATH = $(DELGRAPHPATH)/DelaunaySparse/src

all: samples samplep batchs

batchs: test_batchsize.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) test_batchsize.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o batchs

samples: test_del_s.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) test_del_s.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o samples

samplep: test_del_p.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) test_del_p.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o samplep

delgraph.o: $(DELGRAPHPATH)/delgraph.f90 delsparse.o
	$(FORT) $(CFLAGS) $(OPTS) $(DELGRAPHPATH)/delgraph.f90 -o delgraph.o

delsparse.o: $(DELSPPATH)/delsparse.f90 
	$(FORT) $(CFLAGS) $(OPTS) $(DELSPPATH)/delsparse.f90 -o delsparse.o

slatec.o : $(DELSPPATH)/slatec.f
	$(FORT) $(CFLAGS) $(OPTS) $(LEGACY) $(DELSPPATH)/slatec.f -o slatec.o

clean:
	rm -f *.o *.mod samples samplep batchs
