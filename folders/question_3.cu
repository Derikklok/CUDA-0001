# include <stdio.h>

# define N 100

__global__ void kernel(int *a) { // parameter which is pointer to device memory
        a[threadIdx.x] = threadIdx.x * threadIdx.x;
}

int main() {
    int a[N], *da;
    int i;

    cudaMalloc(&da, N * sizeof(int)); // allocate device memory
    kernel<<<1, N>>>(da);
    cudaMemcpy(a, da, N * sizeof(int), cudaMemcpyDeviceToHost); // copy device memory to host memory

    for (i = 0; i < N; ++i) {
        printf("%d\n", a[i]);
    }
}
