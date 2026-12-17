/* hybrid.c: each task (rank) runs an OpenMP loop and reports its layout. Not MPI: ranks are srun tasks. */
#define _GNU_SOURCE
#include <omp.h>
#include <sched.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

int main(void)
{
    const char *e;
    long jobid = (e = getenv("SLURM_JOB_ID")) ? atol(e) : 0;
    int rank = (e = getenv("SLURM_PROCID")) ? atoi(e) : 0;
    int ntasks = (e = getenv("SLURM_NTASKS")) ? atoi(e) : 1;
    char host[256], list[256] = "";
    gethostname(host, sizeof host);

    /* The cores this rank may use: the union of its threads' masks (OMP_PROC_BIND narrows
       each thread, including the initial one, to a single place before main() runs). */
    cpu_set_t set;
    CPU_ZERO(&set);

    long m = 20000000 + jobid % 1000;
    long long sum = 0;
    int threads = 1;
    double t0 = omp_get_wtime();
#pragma omp parallel reduction(+ : sum)
    {
#pragma omp single
        threads = omp_get_num_threads();
        cpu_set_t mine;
        sched_getaffinity(0, sizeof mine, &mine);
#pragma omp critical
        CPU_OR(&set, &set, &mine);
#pragma omp for schedule(static)
        for (long i = 0; i < m; i++)
            sum += i % 1000;
    }
    double dt = omp_get_wtime() - t0;
    int ncpu = 0;
    for (int c = 0; c < CPU_SETSIZE; c++)
        if (CPU_ISSET(c, &set)) {
            char b[16];
            snprintf(b, sizeof b, ncpu ? ",%d" : "%d", c);
            strncat(list, b, sizeof list - strlen(list) - 1);
            ncpu++;
        }
    printf("rank=%d ntasks=%d host=%s threads=%d cpus=%d cpulist=%s jobid=%ld sum=%lld time=%.3f\n",
           rank, ntasks, host, threads, ncpu, list, jobid, sum, dt);
    return 0;
}
