# include <stdio.h>
# include <cuda.h>

# define N 100

__global__ void kernel() {
    printf("%d\n", threadIdx.x * threadIdx.x); // print square of thread index
}

int main() {
    kernel<<<1, N>>>();
    cudaDeviceSynchronize();
    return 0;
}