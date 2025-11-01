# include <stdio.h>
# include <cuda.h>

# define msg "Hello, World"

__global__ void kernel() {
    printf("%s\n", msg);
}

int main() {
    kernel<<<1, 32>>>();
    cudaDeviceSynchronize();
    return 0;
}

