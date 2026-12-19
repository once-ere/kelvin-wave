cmake_minimum_required(VERSION 3.22)
# Script mode uses no generator, make utility or separate C compiler.
set(port "${CMAKE_CURRENT_LIST_DIR}")
get_filename_component(root "${port}/../" ABSOLUTE)
set(sources c3-support/common.c3 c3-support/runtime.c3 c3-support/inventory.c3 c3-support/diagrams.c3 c3-support/media.c3 c3-support/tables.c3 c3-support/publication.c3 c3-04-equatorial-topology/model.c3)
include("${root}/c3-support/Build.cmake")
