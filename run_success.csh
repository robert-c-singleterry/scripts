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
foreach project ( "`cat scripts/progs.dat`" )
#
    chdir $project
    printf "Run log for Executable Project %-21s: %i\n" ${project} "`grep -i -c '<ERROR>' run_${compiler}_${debug}.log`"
    chdir ..
#
end
#
