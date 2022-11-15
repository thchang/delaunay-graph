FORT = gfortran
CFLAGS = -c
LIBS = -lblas -llapack
OPTS = -fopenmp 
LEGACY = -std=legacy
DELSPPATH = ./DelaunaySparse/src

all: samples samplep
	./samples
	mv result.txt result1.txt
	export OMP_NUM_THREADS=4
	./samplep
	mv result.txt result2.txt
	diff result1.txt result2.txt

samples: test_del_s.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) test_del_s.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o samples

samplep: test_del_p.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) test_del_p.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o samplep

delgraph.o: delgraph.f90 delsparse.o
	$(FORT) $(CFLAGS) $(OPTS) delgraph.f90 -o delgraph.o

delsparse.o: $(DELSPPATH)/delsparse.f90 
	$(FORT) $(CFLAGS) $(OPTS) $(DELSPPATH)/delsparse.f90 -o delsparse.o

slatec.o : $(DELSPPATH)/slatec.f
	$(FORT) $(CFLAGS) $(OPTS) $(LEGACY) $(DELSPPATH)/slatec.f -o slatec.o

clean:
	rm -f *.o *.mod samples samplep result1.txt result2.txt
