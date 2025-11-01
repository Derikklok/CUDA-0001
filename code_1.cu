# include <stdio.h>
# include <cuda.h>


__global__ void hello_from_gpu(void) {
    printf("Hello World from GPU!\n");
}

int main() {
    hello_from_gpu<<<1, 1>>>();

    cudaDeviceSynchronize();
    
    return 0;
}
