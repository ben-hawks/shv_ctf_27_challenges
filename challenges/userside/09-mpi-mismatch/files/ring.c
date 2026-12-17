/* ring.c: pass a token around all ranks RING_ROUNDS times; each rank adds rank+1 per pass. */
#include <mpi.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

int main(int argc, char **argv)
{
    int rank, size, len;
    char host[256], lib[MPI_MAX_LIBRARY_VERSION_STRING];
    MPI_Init(&argc, &argv);
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);
    MPI_Comm_size(MPI_COMM_WORLD, &size);
    MPI_Get_library_version(lib, &len);
    lib[strcspn(lib, ",\n")] = '\0';
    gethostname(host, sizeof host);

    const char *j = getenv("SLURM_JOB_ID"), *r = getenv("RING_ROUNDS");
    long jobid = j ? atol(j) : 0;
    int rounds = r ? atoi(r) : 1;
    long token = jobid % 1000 + 1;

    printf("rank %d of %d on %s\n", rank, size, host);
    fflush(stdout);
    for (int k = 0; k < rounds; k++) {
        if (size == 1) {
            token += rank + 1;
            continue;
        }
        if (rank == 0) {
            token += 1;
            MPI_Send(&token, 1, MPI_LONG, 1, 0, MPI_COMM_WORLD);
            MPI_Recv(&token, 1, MPI_LONG, size - 1, 0, MPI_COMM_WORLD, MPI_STATUS_IGNORE);
        } else {
            MPI_Recv(&token, 1, MPI_LONG, rank - 1, 0, MPI_COMM_WORLD, MPI_STATUS_IGNORE);
            token += rank + 1;
            MPI_Send(&token, 1, MPI_LONG, (rank + 1) % size, 0, MPI_COMM_WORLD);
        }
    }
    if (rank == 0)
        printf("ring: size=%d rounds=%d token=%ld jobid=%ld lib=%s\n", size, rounds, token, jobid, lib);
    MPI_Finalize();
    return 0;
}
