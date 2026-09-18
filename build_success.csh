#!/bin/csh
#
if ( $1 == "" ) then
    echo "No arguments: compiler <ifx|gfortran> and optimization <debug|release>"
    exit
endif
#
set compiler = $1
set debug    = $2
#
eecho
#
foreach project ( "`cat scripts/progs.dat`" )
#
    chdir $project
    printf "Build log for Project %-21s: %s\n" ${project} "`tail -n 1 build_${compiler}_${debug}.log`"
    chdir ..
#
end
#
