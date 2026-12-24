#!/bin/sh
set -e

OPENCV_VERSION=${1:-"5.1.0"}

BUILD_TYPE=${2:-"Release"}

mkdir -p libs && cd libs

if [ ! -f "opencv-${OPENCV_VERSION}.tar.gz" ]; then
    curl -L -o opencv.tar.gz "https://github.com/opencv/opencv/archive/refs/tags/${OPENCV_VERSION}.tar.gz"
fi

if [ ! -d "opencv-${OPENCV_VERSION}" ]; then
    tar -xvf opencv.tar.gz
fi

cmake -S opencv-${OPENCV_VERSION} -B build -DCMAKE_CXX_STANDARD=17\
                                  -DCMAKE_BUILD_TYPE=${BUILD_TYPE} \
                                  -DCMAKE_INSTALL_PREFIX="$(pwd)/opencv" \
                                  -DBUILD_SHARED_LIBS=OFF \
                                  -DBUILD_TESTS=OFF \
                                  -DBUILD_PERF_TESTS=OFF \
                                  -DBUILD_EXAMPLES=OFF \
                                  -DBUILD_opencv_apps=OFF \
                                  -DBUILD_LIST="core,imgproc,imgcodecs" \
                                  -DWITH_OPENCL=OFF \
                                  -DWITH_IMGCODEC_HDR=OFF \
                                  -DWITH_IMGCODEC_SUNRASTER=OFF \
                                  -DWITH_IMGCODEC_PXM=OFF \
                                  -DWITH_IMGCODEC_PFM=OFF \
                                  -DWITH_IMGCODEC_GIF=OFF \
                                  -DWITH_OPENEXR=OFF \
                                  -DWITH_JPEGXL=OFF \
                                  -DWITH_AVIF=OFF \
                                  -DWITH_V4L=OFF \
                                  -DWITH_FFMPEG=OFF \
                                  -DWITH_GSTREAMER=OFF \
                                  -DWITH_MSMF=OFF \
                                  -DWITH_DSHOW=OFF \
                                  -DWITH_AVFOUNDATION=OFF \
                                  -DWITH_ANDROID_MEDIANDK=OFF \
                                  -DVIDEOIO_ENABLE_PLUGINS=OFF \
                                  -DWITH_GTK=OFF \
                                  -DWITH_WIN32UI=OFF \
                                  -DWITH_QT=OFF \
                                  -DWITH_OPENGL=OFF \
                                  -DHIGHGUI_ENABLE_PLUGINS=OFF \
                                  -DWITH_PROTOBUF=OFF \
                                  -DBUILD_PROTOBUF=OFF \
                                  -DOPENCV_DNN_OPENCL=OFF \
                                  -DONNXRUNTIME_PREFER_STATIC=OFF \
                                  -DBUILD_JAVA=OFF \
                                  -DBUILD_FAT_JAVA_LIBS=OFF \
                                  -DBUILD_opencv_python2=OFF \
                                  -DBUILD_opencv_python3=OFF
cmake --build build --target install --config ${BUILD_TYPE} --parallel $(nproc)

rm -rf build opencv.tar.gz opencv-${OPENCV_VERSION}
