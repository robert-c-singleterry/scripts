#/bin/csh
#
foreach opt ( "debug" "release" )
#    foreach compiler ( "gfortran" "lfortran" "flang" "ifx" )
    foreach compiler ( "lfortran" "ifx" )
	echo "Build times for ${compiler} with ${opt}"
    	grep --no-filename "Build log for Project" compile_${opt}_${compiler}.log | grep "and took"
	echo "----------------------------------------------------------------------------------------------------"
    end
end
#
foreach opt ( "debug" "release" )
#    foreach compiler ( "gfortran" "lfortran" "flang" "ifx" )
    foreach compiler ( "lfortran" "ifx" )
	echo "Run times for ${compiler} with ${opt}"
	grep --no-filename "Run log for Executable Project" compile_${opt}_${compiler}.log | grep "and took"
	echo "----------------------------------------------------------------------------------------------------"
    end
end
#
