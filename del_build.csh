#!/bin/csh
#
ln -s libs_intel.dat  libs.dat
ln -s progs_intel.dat progs.dat
#
foreach line ( "`cat libs.dat`" )
#
    set argv = ( ${line} )
    set compiler=$1
    set opt=$2
    set version=$3
    set project=$4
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
foreach line ( "`cat progs.dat`" )
#
    set argv = ( ${line} )
    set compiler=$1
    set opt=$2
    set version=$3
    set project=$4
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
rm libs.dat
rm progs.dat
#
