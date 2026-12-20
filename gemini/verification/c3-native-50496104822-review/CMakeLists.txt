cmake_minimum_required(VERSION 3.22)
# -P builds immediately. A configured build uses the same compilation rule.
if(NOT DEFINED CMAKE_SCRIPT_MODE_FILE)
    project(c3-native-50496104822-review LANGUAGES NONE)
endif()
set(port "${CMAKE_CURRENT_LIST_DIR}")
get_filename_component(root "${port}/../../../" ABSOLUTE)
set(sources support/c3/common.c3 gemini/c3-coastal_kelvin_wave/wave.c3 support/c3/runtime.c3 gemini/verification/c3-native-50496104822-review/decimal.c3 gemini/verification/c3-native-50496104822-review/main.c3)
include("${root}/support/c3/Build.cmake")
