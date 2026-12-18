# CMake delegates C3 compilation to c3c. The Microsoft C toolchain provides
# link.exe and the Windows libraries. No C source is substituted for C3.
function(build_c3 name)
    if(NOT MSVC OR NOT CMAKE_SIZEOF_VOID_P EQUAL 8)
        message(FATAL_ERROR "Open x64 Developer PowerShell with the Microsoft tools.")
    endif()
    find_program(C3_COMPILER c3c REQUIRED)
    set(obj "${CMAKE_CURRENT_BINARY_DIR}/${name}.obj")
    set(src "${CMAKE_CURRENT_SOURCE_DIR}/${name}.c3")
    add_custom_command(OUTPUT "${obj}"
        COMMAND "${C3_COMPILER}" compile-only "${src}" --target windows-x64
                --single-module=yes --wincrt=dynamic -o "${name}.obj"
        DEPENDS "${src}" VERBATIM)
    set_source_files_properties("${obj}" PROPERTIES EXTERNAL_OBJECT TRUE)
    add_executable(${name} "${obj}")
    set_target_properties(${name} PROPERTIES LINKER_LANGUAGE C)
    target_link_libraries(${name} PRIVATE msvcrt dbghelp ws2_32 legacy_stdio_definitions)
    add_test(NAME ${name} COMMAND ${name})
endfunction()
