#!/bin/csh
#
ln -s libs_intel.dat  libs.dat
ln -s progs_intel.dat progs.dat
#
foreach line ( "`cat libs.dat`" )
    set argv = ( ${line} )
    set compiler=$1
    set opt=$2
    set version=$3
    set project=$4
    echo "GIT Clone for Project -$project-"
    git clone git@gitlab.larc.nasa.gov:singleterry/${project}.git
    echo
end
#
foreach line ( "`cat progs.dat`" )
    set argv = ( ${line} )
    set compiler=$1
    set opt=$2
    set version=$3
    set project=$4
    echo "GIT Clone for Project -$project-"
    git clone git@gitlab.larc.nasa.gov:singleterry/${project}.git
    echo
end
#
rm libs.dat
rm progs.dat
#
