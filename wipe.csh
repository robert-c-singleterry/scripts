#!/bin/csh
#
foreach project ( "`cat scripts/progs.dat`" )
#
    chdir $project
#
    echo "Wiping out all previous compiles for Project $project"
#
    foreach file ( "build.log" "run.log" "pull.log" "install.log" )
	if ( -e $file ) then
	    rm $file
	endif
    end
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
