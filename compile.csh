#!/bin/csh
#
foreach opt  ( "debug" "release" )
    foreach comp ( "gfortran" "ifx" )
	if ( -e compile_${opt}_${comp}.log ) then
	    rm  compile_${opt}_${comp}.log
	endif
	echo "Compiling with ${opt} and ${comp}"
	source scripts/compile_all.csh ${opt} ${comp} >& compile_${opt}_${comp}.log
    end
end
