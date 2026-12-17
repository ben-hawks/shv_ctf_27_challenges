# Build with whatever MPI compiler wrapper is first in PATH.
MPICC ?= mpicc
ring: ring.c
	$(MPICC) -O2 -o $@ $<
clean:
	rm -f ring
.PHONY: clean
