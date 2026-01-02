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
    chdir $project
    echo "********************  git status for Project $project  ********************"
    git status
    sleep 0.5
    chdir ..
    echo
end
#
foreach line ( "`cat progs.dat`" )
    set argv = ( ${line} )
    set compiler=$1
    set opt=$2
    set version=$3
    set project=$4
    chdir $project
    echo "********************  git status for Project $project  ********************"
    git status
    sleep 0.5
    chdir ..
    echo
end
#
rm libs.dat
rm progs.dat
#
