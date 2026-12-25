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

if(LINUX)
    install(
        FILES ${CMAKE_CURRENT_SOURCE_DIR}/res/packages/mosaic_maker.desktop
        DESTINATION /usr/share/applications
    )
    install(
        FILES ${CMAKE_CURRENT_SOURCE_DIR}/res/packages/mosaic_maker.svg
        DESTINATION /usr/share/icons/hicolor/scalable/apps
    )
endif()

install(TARGETS mosaic-maker
    BUNDLE  DESTINATION .
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

qt_generate_deploy_app_script(
    TARGET mosaic-maker
    OUTPUT_SCRIPT deploy_script
    NO_UNSUPPORTED_PLATFORM_ERROR
)

install(SCRIPT ${deploy_script})

set(CPACK_PACKAGE_NAME "mosaic-maker")
set(CPACK_PACKAGE_FILE_NAME "${CPACK_PACKAGE_NAME}-${CPACK_PACKAGE_VERSION}")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "A desktop application to make mosaics by placing images on a grid.")
set(CPACK_PACKAGE_VENDOR "Romain BOSSY")
set(CPACK_PACKAGE_INSTALL_DIRECTORY ${CPACK_PACKAGE_NAME})
set(CPACK_VERBATIM_VARIABLES ON)
set(CPACK_DEBIAN_PACKAGE_MAINTAINER "Package Maintainer")
set(CPACK_DEBIAN_PACKAGE_DEPENDS "libc6, libstdc++6, libgcc-s1, libfontconfig1, libfreetype6, libgtk-3-0t64, libx11-6, libx11-xcb1, libxcb-cursor0, libxcb-glx0, libxcb-icccm4, libxcb-image0, libxcb-keysyms1, libxcb-randr0, libxcb-render-util0, libxcb-shape0, libxcb-shm0, libxcb-sync1, libxcb-util1, libxcb-xfixes0, libxcb-xkb1, libxcb1, libxext6, libxfixes3, libxi6, libxkbcommon0, libxkbcommon-x11-0, libxrender1")
include(CPack)
