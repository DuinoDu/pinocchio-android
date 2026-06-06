# pinocchio-android

Android build wrapper for [stack-of-tasks/pinocchio](https://github.com/stack-of-tasks/pinocchio).

Version 1 intentionally builds Pinocchio as a C++ core-only Android library:

- `BUILD_WITH_URDF_SUPPORT=OFF`
- `BUILD_WITH_COLLISION_SUPPORT=OFF`
- `BUILD_WITH_SDF_SUPPORT=OFF`
- `BUILD_PYTHON_INTERFACE=OFF`
- `BUILD_WITH_AUTODIFF_SUPPORT=OFF`
- `BUILD_WITH_CASADI_SUPPORT=OFF`
- `BUILD_WITH_OPENMP_SUPPORT=OFF`

This is intended for FK, Jacobian, dynamics, IK and QP problem construction when the robot model is created manually or loaded through an app-specific format.

## Requirements

- Android NDK r26+ or SDK-managed NDK
- CMake 3.22+
- Ninja
- Git
- vcpkg, recommended for Android dependencies

Pinocchio core still requires Android builds of `Eigen3` and several Boost modules. This project installs the Boost modules that are needed by upstream public headers and CMake targets through `vcpkg.json`.

## Quick Start

```bash
export ANDROID_NDK_ROOT=/path/to/android-ndk
export VCPKG_ROOT=/path/to/vcpkg

./scripts/fetch-pinocchio.sh
./scripts/bootstrap-vcpkg-android.sh arm64-android
./scripts/build-android.sh arm64-v8a
```

Artifacts are installed under `build/android/arm64-v8a/install`. The main V1 library is `build/android/arm64-v8a/install/lib/libpinocchio_default.so`.

`scripts/build-android.sh` runs CMake's `install/strip` target by default for Release-sized shared libraries. To keep debug symbols in the installed `.so` files, run with `PINOCCHIO_ANDROID_STRIP=OFF`.

## Use From An Android CMake Project

After building, point your app CMake project at the install prefix:

```cmake
list(APPEND CMAKE_PREFIX_PATH "/path/to/pinocchio-android/build/android/arm64-v8a/install")
find_package(pinocchio REQUIRED CONFIG)
target_link_libraries(your_native_lib PRIVATE pinocchio::pinocchio)
```

Use `c++_shared` consistently in the app and this project.

## Build Test Binary

Build the Android GTest smoke-test executable with:

```bash
PINOCCHIO_ANDROID_BUILD_TESTS=ON ./scripts/build-android.sh arm64-v8a
# or
./scripts/build-android-tests.sh arm64-v8a
```

The test binary is `build/android/arm64-v8a/tests/pinocchio_android_smoke_test`. Run it on a device with `adb` after pushing the binary, `libpinocchio_default.so`, and `libc++_shared.so` to the same app-writable directory.

## Scope Of V1

V1 does not parse URDF and does not perform collision or distance queries. See `docs/roadmap.md` for the planned URDF and Coal/collision phases.
