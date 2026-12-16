all: threads mpi

threads: build/thomas build/pthread build/openmp
mpi:     build/thomas build/mpi

build/thomas:  thomas.c tridiag.h
	@mkdir -p build
	gcc -O2 -Wall -Wextra -std=gnu11 $< -o $@ -lm
build/pthread: pthread.c tridiag.h
	@mkdir -p build
	gcc -O2 -Wall -Wextra -std=gnu11 -pthread $< -o $@ -lm
build/openmp:  openmp.c tridiag.h
	@mkdir -p build
	gcc -O2 -Wall -Wextra -std=gnu11 -fopenmp $< -o $@ -lm
build/mpi:     mpi.c tridiag.h
	@mkdir -p build
	mpicc -O2 -Wall -Wextra -std=gnu11 $< -o $@ -lm

test: threads
	python3 bench.py --kind threads --procs 1,2,3,4,7 --sizes 8,14,15,1000,100003 --reps 1 --out results/test.csv

clean:
	rm -rf build

.PHONY: all threads mpi test clean
