#include <stdio.h>
#include <cuda.h>

__global__ void initZeros(int *d) {
    int i = threadIdx.x;
    d[i] = 0;
}

int main() {
    const int N = 32;
    int h[N], *d;

    // allocate GPU memory
    cudaMalloc(&d, N * sizeof(int));

    // initialize GPU array to zeros
    initZeros<<<1, N>>>(d);
    cudaDeviceSynchronize();

    // copy results back to host
    cudaMemcpy(h, d, N * sizeof(int), cudaMemcpyDeviceToHost);

    for (int i = 0; i < N; i++)
        printf("%d ", h[i]);
    printf("\n");

    // free GPU memory
    cudaFree(d);
    return 0;
}
