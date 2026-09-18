#!/bin/csh
#
foreach project ( "`cat scripts/progs.dat`" )
#
    chdir $project
#
    echo "Wiping out all previous compiles for Project $project"
#
    rm *.log >& /dev/null
#
    foreach direct ( "build" "lst" "yaml" )
	if ( -d $direct ) then
	    rm -rf $direct
	endif
    end
#
    chdir ..
#
end
#
