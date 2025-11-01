# include <stdio.h>
# include <cuda.h>


__global__ void hello_from_gpu1(void) {
    printf("Hello World from GPU 1!\n");
}

__global__ void hello_from_gpu2(void) {
    printf("Hello World from GPU 2!\n");
}

int main() {
    printf("Hello World from CPU!\n");
    hello_from_gpu1<<<1, 1>>>();
    hello_from_gpu2<<<1, 1>>>();

    cudaDeviceSynchronize();

    printf("All GPU tasks are done!\n");
    return 0;
}