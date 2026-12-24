# Mosaic-Maker
A desktop application to make mosaics of images easily.

## Build project

### Requirements

1. OpenCV >= 5.1.0
2. Qt >= 6.12.1

You can use the helper scripts in the directory scripts to install OpenCV and Qt.

Example to install the version 5.0.0 of opencv in debug mode:
```
./scripts/install_opencv.sh 5.0.0 Debug
```

By default, opencv scripts install the version 5.1.0 in release mode. </br>
By default, qt scripts install the version 6.12.1 in release mode.

### Build

```
cmake -S . -B build
cmake --build build
```

If you have install OpenCV and/or Qt in a custom path (like by using the helper scripts), set the cmake variables OpenCV_DIR and Qt_DIR to build.