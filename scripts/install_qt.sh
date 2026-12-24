#!/bin/sh
set -e

QT_VERSION=${1:-"6.12.1"}
QT_MINOR_VERSION="${QT_VERSION%.*}"

BUILD_TYPE=${2:-"Release"}
if [ "${BUILD_TYPE}" == "Release" ]; then
    BUILD_TYPE_FLAG="-release"
elif [ "${BUILD_TYPE}" == "Debug" ]; then
    BUILD_TYPE_FLAG="-debug"
fi

if command -v dnf > /dev/null 2>&1; then
    sudo dnf install -y fontconfig-devel \
                        freetype-devel \
                        gtk3-devel \
                        libX11-devel \
                        libxcb-devel \
                        libXext-devel \
                        libXfixes-devel \
                        libXi-devel \
                        libxkbcommon-devel \
                        libxkbcommon-x11-devel \
                        libXrender-devel
elif command -v apt-get > /dev/null 2>&1; then
    sudo apt-get update && sudo apt-get install -y libfontconfig1-dev \
                                                   libfreetype-dev \
                                                   libgtk-3-dev \
                                                   libx11-dev \
                                                   libx11-xcb-dev \
                                                   libxcb-cursor-dev \
                                                   libxcb-glx0-dev \
                                                   libxcb-icccm4-dev \
                                                   libxcb-image0-dev \
                                                   libxcb-keysyms1-dev \
                                                   libxcb-randr0-dev \
                                                   libxcb-render-util0-dev \
                                                   libxcb-shape0-dev \
                                                   libxcb-shm0-dev \
                                                   libxcb-sync-dev \
                                                   libxcb-util-dev \
                                                   libxcb-xfixes0-dev \
                                                   libxcb-xkb-dev \
                                                   libxcb1-dev \
                                                   libxext-dev \
                                                   libxfixes-dev \
                                                   libxi-dev \
                                                   libxkbcommon-dev \
                                                   libxkbcommon-x11-dev \
                                                   libxrender-dev
else
    echo "Unsupported package manager. Please install dependencies manually."
    exit 1
fi

mkdir -p libs && cd libs

if [ ! -f "qtbase-everywhere-src-${QT_VERSION}.tar.xz" ]; then
    curl -L -o qtbase.tar.xz "https://download.qt.io/archive/qt/${QT_MINOR_VERSION}/${QT_VERSION}/submodules/qtbase-everywhere-src-${QT_VERSION}.tar.xz"
fi

if [ ! -d "qtbase-everywhere-src-${QT_VERSION}" ]; then
    tar -xf qtbase.tar.xz
fi

INSTALL_PREFIX="$(pwd)/qt"

mkdir -p build && cd build

../qtbase-everywhere-src-${QT_VERSION}/configure -prefix ${INSTALL_PREFIX} \
                                                 ${BUILD_TYPE_FLAG} \
                                                 -static \
                                                 -platform linux-g++ \
                                                 -nomake examples \
                                                 -nomake tests \
                                                 -nomake manual-tests \
                                                 -nomake benchmarks \
                                                 -nomake minimal-static-tests \
                                                 -nomake doc-snippets \
                                                 -gui \
                                                 -widgets \
                                                 -no-dbus \
                                                 -force-bundled-libs \
                                                 -qt-doubleconversion \
                                                 -no-glib \
                                                 -no-inotify \
                                                 -no-icu \
                                                 -no-jemalloc \
                                                 -qt-pcre \
                                                 -qt-zlib \
                                                 -no-journald \
                                                 -no-syslog \
                                                 -no-slog2 \
                                                 -no-ssl \
                                                 -no-openssl \
                                                 -no-sctp \
                                                 -no-libproxy \
                                                 -qt-freetype \
                                                 -qt-harfbuzz \
                                                 -no-gtk \
                                                 -no-opengl \
                                                 -no-egl \
                                                 -qpa "xcb;wayland" \
                                                 -xcb \
                                                 -qt-libpng \
                                                 -qt-libjpeg
cmake --build . --target install --parallel $(nproc)

cd ..
rm -rf build qtbase.tar.xz qtbase-everywhere-src-${QT_VERSION}
