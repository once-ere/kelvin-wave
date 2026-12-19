cmake_minimum_required(VERSION 3.22)
# -P builds immediately. A configured build uses the same compilation rule.
if(NOT DEFINED CMAKE_SCRIPT_MODE_FILE)
    project(c3-gemini-calculator LANGUAGES NONE)
endif()
set(port "${CMAKE_CURRENT_LIST_DIR}")
get_filename_component(root "${port}/../" ABSOLUTE)
set(sources c3-support/common.c3 gemini/c3-coastal_kelvin_wave/wave.c3 c3-gemini-calculator/calculator.c3 c3-gemini-calculator/main.c3)
include("${root}/c3-support/Build.cmake")
