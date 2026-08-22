#!/bin/csh
#
foreach opt  ( "debug" "release" )
    foreach comp ( "gfortran" "ifx" )
	if ( -e compile_${opt}_${comp}.log ) then
	    rm  compile_${opt}_${comp}.log
	endif
	echo
	echo
	echo "Compiling with ${opt} and ${comp}"
	source scripts/compile_all.csh ${opt} ${comp} >& compile_${opt}_${comp}.log
	echo "===================================================================================================="
	echo "Print out the building success"
	echo "===================================================================================================="
	echo
#
	foreach project ( "`cat scripts/progs.dat`" )
#
#
	    chdir $project
	    printf "Build log for Executable Project %-20s: %s\n" ${project} "`tail -n 1 build.log`"
	    chdir ..
#
	end
#
	echo "===================================================================================================="
	echo "Print out the runing success"
	echo "===================================================================================================="
	echo
#
	foreach project ( "`cat scripts/progs.dat`" )
#
	    chdir $project
	    printf "Run log for Executable Project %-20s: %i\n" ${project} "`grep -i -c '<ERROR>' run.log`"
	    chdir ..
#
	end
    end
end
