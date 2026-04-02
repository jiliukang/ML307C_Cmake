## Description

使用CMAKE构建ML307C-CN应用

## Prerequisites

```
Ninja 
```

## Building

ML307c_CMake支持在Windows系统下构建

将ML307C-DC-CN_OpenCPU放于根目录，并且更名为SDK 

```
mkdir build 
cd build 
cmake -G Ninja --toolchain ../cmake/toolchain.cmake ..
```

产物位于build/out/image/ML307C_APP.zip



