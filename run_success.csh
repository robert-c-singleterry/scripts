#!/bin/csh
#
ln -s libs_intel.dat  libs.dat
ln -s progs_intel.dat progs.dat
#
echo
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
    printf "Run log for Library    Project %-20s: %i\n" ${project} "`grep -i -c '<ERROR>' run.log`"
    chdir ..
#
end
#
echo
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
    printf "Run log for Executable Project %-20s: %i\n" ${project} "`grep -i -c '<ERROR>' run.log`"
    chdir ..
#
end
#
rm libs.dat
rm progs.dat
#
