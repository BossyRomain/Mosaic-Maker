set(sources
    src/gui/main_window.cpp
    src/gui/main_window.h
    ui/main_window.ui
)
set(resources
)

qt_standard_project_setup()
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTOUIC ON)
set(CMAKE_AUTOUIC_SEARCH_PATHS ${CMAKE_CURRENT_SOURCE_DIR}/ui)

qt_add_library(mosaic-maker-lib STATIC ${sources})
qt_add_resources(mosaic-maker-lib "res"
    PREFIX "/"
    FILES ${resources}
)
target_include_directories(mosaic-maker-lib PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/src ${OpenCV_INCLUDE_DIRS})
target_link_libraries(mosaic-maker-lib PUBLIC ${OpenCV_LIBS} Qt6::Core Qt6::Gui Qt6::Widgets)

qt_add_executable(mosaic-maker src/main.cpp)
target_link_libraries(mosaic-maker PRIVATE mosaic-maker-lib)
set_target_properties(mosaic-maker PROPERTIES
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)
if(LINUX)
    qt_import_plugins(mosaic-maker INCLUDE_BY_TYPE platforms Qt6::QXcbIntegrationPlugin Qt6::QWaylandIntegrationPlugin)
elseif(WIN32)
    qt_import_plugins(mosaic-maker INCLUDE_BY_TYPE platforms Qt6::QWindowsIntegrationPlugin)
endif()
