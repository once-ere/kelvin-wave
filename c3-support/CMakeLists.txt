cmake_minimum_required(VERSION 3.22)
# -P builds immediately. A configured build uses the same compilation rule.
if(NOT DEFINED CMAKE_SCRIPT_MODE_FILE)
    project(c3-support LANGUAGES NONE)
endif()
set(port "${CMAKE_CURRENT_LIST_DIR}")
get_filename_component(root "${port}/../" ABSOLUTE)
set(sources c3-support/common.c3 c3-support/runtime.c3 c3-support/inventory.c3 c3-support/main.c3)
include("${root}/c3-support/Build.cmake")
