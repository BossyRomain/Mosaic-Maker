param(
    [string]$openCVVersion = "5.1.0",
    [string]$buildType = "Release"
)

$ErrorActionPreference = "Stop"

$libsDir = Join-Path -Path $PWD.Path -ChildPath "libs"
$srcDir = Join-Path -Path $libsDir -ChildPath "opencv-$openCVVersion"
$buildDir = Join-Path -Path $srcDir -ChildPath "build"
$installDir = Join-Path -Path $libsDir -ChildPath "opencv"
$zipPath = Join-Path -Path $libsDir -ChildPath "opencv.zip"

New-Item -Path $libsDir -ItemType Directory -Force | Out-Null

if(-not(Test-Path -Path $zipPath))
{
    Invoke-WebRequest -Uri "https://github.com/opencv/opencv/archive/refs/tags/$openCVVersion.zip" -OutFile $zipPath
}

if(-not(Test-Path -Path $srcDir))
{
    Expand-Archive -Path $zipPath -DestinationPath $libsDir
}

cmake -S $srcDir -B $buildDir -DCMAKE_BUILD_TYPE="$buildType" `
                              -DCMAKE_INSTALL_PREFIX="$installDir" `
                              -G "Ninja" `
                              -DCMAKE_C_COMPILER=gcc `
                              -DCMAKE_CXX_COMPILER=g++ `
                              -DCMAKE_RC_COMPILER=windres `
                              -DBUILD_SHARED_LIBS=OFF `
                              -DBUILD_TESTS=OFF `
                              -DBUILD_PERF_TESTS=OFF `
                              -DBUILD_EXAMPLES=OFF `
                              -DBUILD_opencv_apps=OFF `
                              -DBUILD_LIST="core,imgproc,imgcodecs" `
                              -DCPU_DISPATCH= `
                              -DCPU_BASELINE= `
                              -DCV_DISABLE_OPTIMIZATION=ON `
                              -DCV_ENABLE_INTRINSICS=OFF `
                              -DWITH_OPENCL=OFF `
                              -DWITH_IMGCODEC_HDR=OFF `
                              -DWITH_IMGCODEC_SUNRASTER=OFF `
                              -DWITH_IMGCODEC_PXM=OFF `
                              -DWITH_IMGCODEC_PFM=OFF `
                              -DWITH_IMGCODEC_GIF=OFF `
                              -DWITH_OPENEXR=OFF `
                              -DWITH_JPEGXL=OFF `
                              -DWITH_AVIF=OFF `
                              -DWITH_V4L=OFF `
                              -DWITH_FFMPEG=OFF `
                              -DWITH_GSTREAMER=OFF `
                              -DWITH_MSMF=OFF `
                              -DWITH_DSHOW=OFF `
                              -DWITH_AVFOUNDATION=OFF `
                              -DWITH_ANDROID_MEDIANDK=OFF `
                              -DVIDEOIO_ENABLE_PLUGINS=OFF `
                              -DWITH_GTK=OFF `
                              -DWITH_WIN32UI=OFF `
                              -DWITH_QT=OFF `
                              -DWITH_OPENGL=OFF `
                              -DHIGHGUI_ENABLE_PLUGINS=OFF `
                              -DWITH_PROTOBUF=OFF `
                              -DBUILD_PROTOBUF=OFF `
                              -DOPENCV_DNN_OPENCL=OFF `
                              -DONNXRUNTIME_PREFER_STATIC=OFF `
                              -DBUILD_JAVA=OFF `
                              -DBUILD_FAT_JAVA_LIBS=OFF `
                              -DBUILD_opencv_python2=OFF `
                              -DBUILD_opencv_python3=OFF
cmake --build $buildDir --config $buildType --target install

Remove-Item -Path $srcDir, $zipPath -Force -Recurse
