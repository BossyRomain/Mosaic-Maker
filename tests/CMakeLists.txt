set(tests-sources
    src/tests_button_click.cpp
)
set(tests-resources
)

find_package(Qt6 REQUIRED COMPONENTS Test)

include(FetchContent)
FetchContent_Declare(
  googletest
  URL https://github.com/google/googletest/archive/063de7e9578f82b369302001269680b4b1553359.zip
  EXCLUDE_FROM_ALL
)
# For Windows: Prevent overriding the parent project's compiler/linker settings
set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
FetchContent_MakeAvailable(googletest)

qt_add_executable(mosaic-maker-tests src/main.cpp ${tests-sources})
qt_add_resources(mosaic-maker-tests "tests-res"
    PREFIX "/"
    FILES ${tests-resources}
)
target_include_directories(mosaic-maker-tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/src)
target_link_libraries(mosaic-maker-tests PRIVATE mosaic-maker-lib Qt6::Test GTest::gtest_main)
set_target_properties(mosaic-maker-tests PROPERTIES
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)
qt_import_plugins(mosaic-maker-tests INCLUDE_BY_TYPE platforms Qt6::QOffscreenIntegrationPlugin)
