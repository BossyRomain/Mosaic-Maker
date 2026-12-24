param(
    [string]$qtVersion = "6.12.1",
    [string]$buildType = "Release"
)

$ErrorActionPreference = "Stop"

$qtMinorVersion = $qtVersion.Split(".")[0..1] -join "."

$root = $PWD.Path
$libsDir = Join-Path -Path $PWD.Path -ChildPath "libs"
$srcDir = Join-Path -Path $libsDir -ChildPath "qtbase-everywhere-src-$qtVersion"
$buildDir = Join-Path -Path $srcDir -ChildPath "build"
$installDir = Join-Path -Path $libsDir -ChildPath "qt"
$zipPath = Join-Path -Path $libsDir -ChildPath "qt.zip"

New-Item -Path $libsDir -ItemType Directory -Force | Out-Null

if(-not(Test-Path -Path $zipPath))
{
    Invoke-WebRequest -Uri "https://download.qt.io/archive/qt/$qtMinorVersion/$qtVersion/submodules/qtbase-everywhere-src-$qtVersion.zip" -OutFile $zipPath
}

if(-not(Test-Path -Path $srcDir))
{
    Expand-Archive -Path $zipPath -DestinationPath $libsDir
}

$qtBuildFlag = if ($buildType -eq "Release") { "-release" } else { "-debug" }

New-Item -Path $buildDir -ItemType Directory -Force | Out-Null
Set-Location -Path $buildDir

& "$srcDir\configure.bat" -prefix "$installDir" `
                          $qtBuildFlag `
                          -static `
                          -static-runtime `
                          -platform win32-g++ `
                          -nomake examples `
                          -nomake tests `
                          -nomake manual-tests `
                          -nomake benchmarks `
                          -nomake minimal-static-tests `
                          -nomake doc-snippets `
                          -gui `
                          -widgets `
                          -no-dbus `
                          -force-bundled-libs `
                          -qt-doubleconversion `
                          -no-glib `
                          -no-inotify `
                          -no-icu `
                          -no-jemalloc `
                          -qt-pcre `
                          -qt-zlib `
                          -no-journald `
                          -no-syslog `
                          -no-slog2 `
                          -no-ssl `
                          -no-openssl `
                          -no-sctp `
                          -no-libproxy `
                          -qt-freetype `
                          -qt-harfbuzz `
                          -no-gtk `
                          -no-opengl `
                          -no-egl `
                          -qpa windows `
                          -default-qpa windows `
                          -qt-libpng `
                          -qt-libjpeg
cmake --build $buildDir --target install

Set-Location -Path $root
Remove-Item -Path $srcDir, $zipPath -Force -Recurse
