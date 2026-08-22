#!/bin/csh
#
echo
#
foreach project ( "`cat scripts/progs.dat`" )
#
    chdir $project
    printf "Build log for Project %-21s: %s\n" ${project} "`tail -n 1 build.log`"
    chdir ..
#
end
#
