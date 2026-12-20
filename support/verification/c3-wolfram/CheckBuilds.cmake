cmake_minimum_required(VERSION 3.22)
# Run with cmake -P. This builds the ports without running any publication,
# packaging or browser action. Each project owns its own build folder.
get_filename_component(root "${CMAKE_CURRENT_LIST_DIR}/../../.." ABSOLUTE)
set(projects
    01-shallow-water/c3
    02-baroclinic-ocean/c3
    03-rotating-channel/c3
    04-equatorial-topology/c3
    05-warming-climate/c3
    06-fjords-lakes/c3
    c3-gemini-calculator
    c3-gemini-tests
    c3-gemini-verify
    support/c3
    c3-windows-build-lab-typeset
    gemini/c3-coastal_kelvin_wave
    gemini/verification/c3-native-50496104822-review
    support/c3-windows
    windows-build-lab/c3-python-test-fit
    windows-build-lab/c3-rust)
if(CHECK_NINJA)
    find_program(ninja ninja REQUIRED)
endif()

foreach(folder IN LISTS projects)
    set(source "${root}/${folder}")
    set(build "${source}/build")
    if(CHECK_NINJA)
        execute_process(COMMAND "${CMAKE_COMMAND}" -S "${source}" -B "${build}" -G Ninja
            WORKING_DIRECTORY "${root}" COMMAND_ERROR_IS_FATAL ANY)
        execute_process(COMMAND "${CMAKE_COMMAND}" --build "${build}" --target kelvin
            WORKING_DIRECTORY "${root}" COMMAND_ERROR_IS_FATAL ANY)
    else()
        execute_process(COMMAND "${CMAKE_COMMAND}" -P "${source}/CMakeLists.txt"
            WORKING_DIRECTORY "${root}" COMMAND_ERROR_IS_FATAL ANY)
    endif()
    # Check the Windows executable header as well as the compiler exit status.
    file(READ "${build}/kelvin.exe" signature LIMIT 2 HEX)
    if(NOT signature STREQUAL "4d5a")
        message(FATAL_ERROR "Missing MZ header in ${build}/kelvin.exe")
    endif()
    message(STATUS "PASS ${folder}")
endforeach()
list(LENGTH projects count)
message(STATUS "PASS ${count} C3 ports compiled and linked")
