cmake_minimum_required(VERSION 3.24)
project(Buoy LANGUAGES C)
enable_testing()
include(../BuildC3.cmake)
find_package(ZLIB REQUIRED)
build_c3(buoy)
target_link_libraries(buoy PRIVATE ZLIB::ZLIB)
# Use the exact release DLL from this manifest, even if PATH has another zlib.
add_custom_command(TARGET buoy POST_BUILD
    COMMAND "${CMAKE_COMMAND}" -E copy_if_different
        "${VCPKG_INSTALLED_DIR}/x64-windows/bin/z.dll" "$<TARGET_FILE_DIR:buoy>"
    VERBATIM)
