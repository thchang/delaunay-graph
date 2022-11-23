FORT = ifort
CFLAGS = -c
LIBS = -mkl
OPTS = -qopenmp -O3
LEGACY = -nostand
VTMOPPATH = ../vtmop/src
OBJS = vtmop.o linear_shepard.o svtdirect.o bvtdirect.o \
	shared_modules.o delsparse.o qnstop.o slatec.o

all: vtmop_test_4d vtmop_test_8d vtmop_test_12d vtmop_test_16d vtmop_test_20d

vtmop_test_4d : test_vtmop_4d.f90 $(OBJS)
	$(FORT) test_vtmop_4d.f90 $(OPTS) $(OBJS) $(LIBS) -o vtmop_test_4d

vtmop_test_8d : test_vtmop_8d.f90 $(OBJS)
	$(FORT) test_vtmop_8d.f90 $(OPTS) $(OBJS) $(LIBS) -o vtmop_test_8d

vtmop_test_12d : test_vtmop_12d.f90 $(OBJS)
	$(FORT) test_vtmop_12d.f90 $(OPTS) $(OBJS) $(LIBS) -o vtmop_test_12d

vtmop_test_16d : test_vtmop_16d.f90 $(OBJS)
	$(FORT) test_vtmop_16d.f90 $(OPTS) $(OBJS) $(LIBS) -o vtmop_test_16d

vtmop_test_20d : test_vtmop_20d.f90 $(OBJS)
	$(FORT) test_vtmop_20d.f90 $(OPTS) $(OBJS) $(LIBS) -o vtmop_test_20d

vtmop.o : $(VTMOPPATH)/vtmop.f90 delsparse.o linear_shepard.o svtdirect.o \
	bvtdirect.o qnstop.o
	$(FORT) $(CFLAGS) $(OPTS) $(VTMOPPATH)/vtmop.f90 -o vtmop.o

delsparse.o : $(VTMOPPATH)/delsparse.f90 shared_modules.o
	$(FORT) $(CFLAGS) $(OPTS) $(VTMOPPATH)/delsparse.f90 -o delsparse.o

linear_shepard.o : $(VTMOPPATH)/linear_shepard.f90 shared_modules.o
	$(FORT) $(CFLAGS) $(OPTS) $(VTMOPPATH)/linear_shepard.f90 -o linear_shepard.o

qnstop.o : $(VTMOPPATH)/qnstop.f90 shared_modules.o
	$(FORT) $(CFLAGS) $(OPTS) $(VTMOPPATH)/qnstop.f90 -o qnstop.o

svtdirect.o : $(VTMOPPATH)/sVTdirect.f90 shared_modules.o
	$(FORT) $(CFLAGS) $(OPTS) $(VTMOPPATH)/sVTdirect.f90 -o svtdirect.o

bvtdirect.o : $(VTMOPPATH)/bVTdirect.f90 shared_modules.o
	$(FORT) $(CFLAGS) $(OPTS) $(VTMOPPATH)/bVTdirect.f90 -o bvtdirect.o

shared_modules.o : $(VTMOPPATH)/shared_modules.f90
	$(FORT) $(CFLAGS) $(OPTS) $(VTMOPPATH)/shared_modules.f90 -o shared_modules.o

slatec.o : $(VTMOPPATH)/slatec.f
	$(FORT) $(CFLAGS) $(LEGACY) $(OPTS) $(VTMOPPATH)/slatec.f -o slatec.o

clean :
	rm -f *.o *.mod vtmop_test_*d
