# Testing

## Build Android GTest Binary

```bash
export VCPKG_ROOT=/home/duino/ws/fires/2026-06-06/08-52-45_pid_14008/vcpkg
export ANDROID_NDK_HOME=/home/duino/opt/android-ndk-r26c
export ANDROID_NDK_ROOT=/home/duino/opt/android-ndk-r26c
./scripts/build-android-tests.sh arm64-v8a
```

This builds:

- `build/android/arm64-v8a/tests/pinocchio_android_smoke_test`
- `build/android/arm64-v8a/install/lib/libpinocchio_default.so`

## Test Coverage

The smoke tests cover core-only features that should work with URDF and Coal disabled:

- sample manipulator model creation
- forward kinematics and frame placements
- joint Jacobian computation
- inverse dynamics through RNEA

## Run On Device

```bash
adb shell mkdir -p /data/local/tmp/pinocchio-android
adb push build/android/arm64-v8a/tests/pinocchio_android_smoke_test /data/local/tmp/pinocchio-android/
adb push build/android/arm64-v8a/install/lib/libpinocchio_default.so /data/local/tmp/pinocchio-android/
adb push "$ANDROID_NDK_ROOT/sources/cxx-stl/llvm-libc++/libs/arm64-v8a/libc++_shared.so" /data/local/tmp/pinocchio-android/
adb shell 'cd /data/local/tmp/pinocchio-android && chmod +x pinocchio_android_smoke_test && LD_LIBRARY_PATH=. ./pinocchio_android_smoke_test'
```
