# Build Notes

## Successful V1 Build

The `arm64-v8a` core-only build has completed successfully with:

```bash
export VCPKG_ROOT=/home/duino/ws/fires/2026-06-06/08-52-45_pid_14008/vcpkg
export ANDROID_NDK_HOME=/home/duino/opt/android-ndk-r26c
export ANDROID_NDK_ROOT=/home/duino/opt/android-ndk-r26c
./scripts/bootstrap-vcpkg-android.sh arm64-android
./scripts/build-android.sh arm64-v8a
```

Installed libraries after the default stripped install:

- `build/android/arm64-v8a/install/lib/libpinocchio_default.so` — about 6.2 MiB stripped
- `build/android/arm64-v8a/install/lib/libpinocchio_visualizers.so` — about 47 KiB stripped

`libpinocchio_default.so` is an ARM aarch64 Android shared object. Its dynamic dependencies are Android system libraries plus `libc++_shared.so`; Boost and Eigen are linked/header-provided through the vcpkg Android prefix.

## Strip Behavior

`scripts/build-android.sh` defaults to CMake's `install/strip` target:

```bash
./scripts/build-android.sh arm64-v8a
```

To keep debug symbols in the installed libraries:

```bash
PINOCCHIO_ANDROID_STRIP=OFF ./scripts/build-android.sh arm64-v8a
```

## Dependency Notes

Pinocchio's upstream public headers require more than `boost-filesystem` and `boost-serialization` during Android compilation. The current manifest explicitly includes:

- `eigen3`
- `boost-filesystem`
- `boost-serialization`
- `boost-math`
- `boost-asio`
- `boost-iostreams`
- `boost-foreach`

Earlier probes failed on missing Android Boost headers such as `boost/math/constants/constants.hpp` and `boost/foreach.hpp`; those are now covered by the manifest.
