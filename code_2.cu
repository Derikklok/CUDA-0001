# include <stdio.h>
# include <cuda.h>


__global__ void hello_from_gpu(void) {
    printf("Hello World from GPU!\n");
}

int main() {
    printf("Hello World from CPU!\n");
    hello_from_gpu<<<1, 1>>>();
    hello_from_gpu<<<1, 1>>>();
    hello_from_gpu<<<1, 1>>>();

    cudaDeviceSynchronize();

    printf("All GPU tasks are done!\n");
    return 0;
}