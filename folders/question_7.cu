#include <stdio.h>
#include <cuda.h>

__global__ void add10(int *d) {
    int i = threadIdx.x;
    d[i] = d[i] + 10;
}

int main() {
    int h[5] = {1, 2, 3, 4, 5};
    int *d;    // device pointer

    // allocate device memory
    cudaMalloc(&d, 5 * sizeof(int));

    // copy data from host to device
    cudaMemcpy(d, h, 5 * sizeof(int), cudaMemcpyHostToDevice);

    add10<<<1, 5>>>(d);
    cudaDeviceSynchronize();

    // copy data from device to host
    cudaMemcpy(h, d, 5 * sizeof(int), cudaMemcpyDeviceToHost);

    for (int i = 0; i < 5; i++)
        printf("%d ", h[i]);
    printf("\n");

    cudaFree(d);
    return 0;
}
