# include <stdio.h>
# include <cuda.h>

# define N 100

__global__ void kernel() {
    for (int i = 0; i < N; i++) {
        printf("%d\n", i*i);
    }
}

# define N 100

int main() {
    kernel<<<1, 1>>>();
    cudaDeviceSynchronize();
    return 0;
}