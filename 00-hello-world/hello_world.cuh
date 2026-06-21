#pragma once

#include <cstdio>
#include <stdexcept>

#include <cuda_device_runtime_api.h>
#include <cuda_helpers.h>

__global__ void HelloWorldKernel() {
    printf("Hello, world!");
}

void CallHelloWorld() {
    HelloWorldKernel<<<1, 1>>>();

    cudaDeviceSynchronize();
}
