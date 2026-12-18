#!/bin/csh
#
source scripts/git_status.csh
#
set counter = 1
set tot = 6
#
foreach opt  ( "debug" "release" )
#    foreach comp ( "gfortran" "flang" "lfortran" "ifx" )
    foreach comp ( "lfortran" "gfortran" "ifx" )
#
	if ( -e compile_${opt}_${comp}.log ) then
	    rm  compile_${opt}_${comp}.log
	endif
#
	echo
	echo
	echo "${counter} out of ${tot} - Compiling with ${opt} and ${comp} at `date`"
	source scripts/compile_all.csh ${opt} ${comp} >& compile_${opt}_${comp}.log
#
	echo "===================================================================================================="
	echo "Print out the building success for  -${FPM_FC}-  with optimization  -${debug}-"
	echo "  Fortran flags  =*=${FPM_FFLAGS}=*="
	echo "===================================================================================================="
	source scripts/build_success.csh ${comp} ${opt}
#
	echo "===================================================================================================="
	echo "Print out the running success for  -${FPM_FC}-  with optimization  -${debug}-"
	echo "  Fortran flags  =*=${FPM_FFLAGS}=*="
	echo "===================================================================================================="
	source scripts/run_success.csh ${comp} ${opt}
#
	@ counter ++
#
    end
end
