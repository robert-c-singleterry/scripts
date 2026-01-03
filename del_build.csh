#!/bin/csh
#
foreach project ( "`cat scripts/progs.dat`" )
#
    chdir $project
#
    echo "Wiping out build/lst/yaml directory for Project $project"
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
