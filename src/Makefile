FORT = ifort
CFLAGS = -c
LIBS = -mkl
OPTS = -qopenmp -O3
LEGACY = -nostand
DELSPPATH = ./DelaunaySparse/src

all: test_del_s test_del_p

test: test_del_s test_del_p
	./test_del_s
	export OMP_NUM_THREADS=4 && ./test_del_p
	diff result_serial.txt result_parallel.txt

test_del_s: test_del_s.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) test_del_s.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o test_del_s

test_del_p: test_del_p.f90 delgraph.o delsparse.o slatec.o
	$(FORT) $(OPTS) test_del_p.f90 delgraph.o delsparse.o slatec.o $(LIBS) -o test_del_p

delgraph.o: delgraph.f90 delsparse.o
	$(FORT) $(CFLAGS) $(OPTS) delgraph.f90 -o delgraph.o

delsparse.o: $(DELSPPATH)/delsparse.f90 
	$(FORT) $(CFLAGS) $(OPTS) $(DELSPPATH)/delsparse.f90 -o delsparse.o

slatec.o : $(DELSPPATH)/slatec.f
	$(FORT) $(CFLAGS) $(OPTS) $(LEGACY) $(DELSPPATH)/slatec.f -o slatec.o

clean:
	rm -f *.o *.mod test_del_s test_del_p result_serial.txt result_parallel.txt
