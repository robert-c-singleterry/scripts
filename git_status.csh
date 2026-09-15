#!/bin/csh
#
foreach project ( "`cat scripts/progs.dat`" )
    chdir $project
    printf "********************  git status for Project     %-21s\n" ${project}
    git status
    sleep 0.5
    chdir ..
    echo
end
#
