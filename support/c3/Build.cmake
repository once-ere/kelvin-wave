# Both CMake entry points use the installed C3 standard library and linker.
# Use the local installation even when another compiler appears first on PATH.
file(TO_CMAKE_PATH "$ENV{USERPROFILE}/.c3" home)
set(c3 "${home}/c3c.exe")
set(stdlib "${home}/lib")
if(NOT EXISTS "${c3}" OR NOT IS_DIRECTORY "${stdlib}" OR NOT IS_DIRECTORY "${home}/c3c_rt")
    message(FATAL_ERROR "Expected c3c.exe, lib and c3c_rt together in ${home}")
endif()
set(inputs "")
foreach(src IN LISTS sources)
    if(NOT EXISTS "${root}/${src}")
        message(FATAL_ERROR "Missing source: ${root}/${src}. Keep the complete checkout together.")
    endif()
    list(APPEND inputs "${root}/${src}")
endforeach()

# In project mode Ninja runs the same CMake script as the one-line commands.
# Recompile on every request, including after a source with an older timestamp
# is restored. Never invoke the calculator, packager or Lab while configuring.
if(NOT DEFINED CMAKE_SCRIPT_MODE_FILE)
    if(DEFINED RUN)
        message(FATAL_ERROR "RUN is a script option. Place -DRUN=... before -P in a separate CMake call.")
    endif()
    if(CMAKE_CURRENT_BINARY_DIR STREQUAL port)
        message(FATAL_ERROR "Use a separate build directory with -B, for example -B build.")
    endif()
    add_custom_target(kelvin ALL
        COMMAND "${CMAKE_COMMAND}" -P "${port}/CMakeLists.txt"
        WORKING_DIRECTORY "${root}" SOURCES ${inputs}
        COMMENT "Compile and link ${PROJECT_NAME} in ${port}/build" VERBATIM)
    return()
endif()

set(out "${port}/build")
file(MAKE_DIRECTORY "${out}/calculations" "${out}/claims" "${out}/hypotheses" "${out}/verification"
    "${out}/graphs" "${out}/figures" "${out}/videos")
# The Sandbox instructions install the Microsoft SDK libraries via NuGet.
# C3 cannot discover that installation in the Windows registry. Use the
# verified x64 libraries on the current PowerShell LIB search path when
# present. Leave the normal desktop discovery in place otherwise.
set(override)
set(sdk_root "")
set(msvc_lib "")
file(TO_CMAKE_PATH "$ENV{LIB}" library_dirs)
foreach(dir IN LISTS library_dirs)
    if(EXISTS "${dir}/kernel32.lib" AND NOT sdk_root)
        get_filename_component(candidate "${dir}/../.." ABSOLUTE)
        if(EXISTS "${candidate}/um/x64/kernel32.lib" AND EXISTS "${candidate}/ucrt/x64/ucrt.lib")
            set(sdk_root "${candidate}")
        endif()
    endif()
    if(EXISTS "${dir}/libcmt.lib" AND EXISTS "${dir}/vcruntime.lib" AND NOT msvc_lib)
        set(msvc_lib "${dir}")
    endif()
endforeach()
if(sdk_root AND msvc_lib)
    # C3 expects the SDK root and MSVC library directory in one argument.
    # Escape the separator so CMake does not turn it into two arguments.
    list(APPEND override --win-vs-dirs "${sdk_root}\;${msvc_lib}")
    message(STATUS "C3 x64 libraries from ${sdk_root} and ${msvc_lib}")
endif()
execute_process(COMMAND "${c3}" compile ${inputs} --stdlib "${stdlib}" --linker=builtin ${override}
    --wincrt=dynamic --single-module=yes -O1 -o kelvin
    WORKING_DIRECTORY "${out}" COMMAND_ERROR_IS_FATAL ANY)
if(NOT EXISTS "${out}/kelvin.exe")
    message(FATAL_ERROR "C3 did not create ${out}/kelvin.exe")
endif()
# RUN defined with an empty value requests a run with no arguments.
# Leaving RUN undefined builds the executable without starting it.
if(DEFINED RUN)
    execute_process(COMMAND "${out}/kelvin.exe" ${RUN} WORKING_DIRECTORY "${root}"
        COMMAND_ERROR_IS_FATAL ANY)
endif()
