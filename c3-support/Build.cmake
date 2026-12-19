# The only program invoked to compile and link is this c3c, using its own LLVM linker.
set(c3 "C:/Users/nsh/.c3/c3c.exe")
set(stdlib "C:/Users/nsh/.c3/lib")
set(out "${port}/build")
file(MAKE_DIRECTORY "${out}/calculations" "${out}/claims" "${out}/hypotheses" "${out}/verification"
    "${out}/graphs" "${out}/figures" "${out}/videos")
set(inputs "")
foreach(src IN LISTS sources)
    list(APPEND inputs "${root}/${src}")
endforeach()
execute_process(COMMAND "${c3}" compile ${inputs} --stdlib "${stdlib}" --linker=builtin
    --wincrt=dynamic --single-module=yes -O1 -o kelvin
    WORKING_DIRECTORY "${out}" COMMAND_ERROR_IS_FATAL ANY)
if(DEFINED RUN)
    execute_process(COMMAND "${out}/kelvin.exe" ${RUN} WORKING_DIRECTORY "${root}"
        COMMAND_ERROR_IS_FATAL ANY)
endif()
