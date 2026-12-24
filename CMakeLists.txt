cmake_minimum_required(VERSION 4.3)
project(Mosaic-Maker LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(OpenCV REQUIRED)
find_package(Qt6 REQUIRED COMPONENTS Core Gui Widgets)

add_subdirectory(app)
add_subdirectory(tests)
