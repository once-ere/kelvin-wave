cmake_minimum_required(VERSION 3.22)
# -P builds immediately. A configured build uses the same compilation rule.
if(NOT DEFINED CMAKE_SCRIPT_MODE_FILE)
    project(kelvin_c3_support LANGUAGES NONE)
endif()
set(port "${CMAKE_CURRENT_LIST_DIR}")
get_filename_component(root "${port}/../../" ABSOLUTE)
set(sources support/c3/common.c3 support/c3/runtime.c3 support/c3/inventory.c3 support/c3/main.c3)
include("${root}/support/c3/Build.cmake")
