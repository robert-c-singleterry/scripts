#!/bin/csh
#
foreach project ( "`cat scripts/progs.dat`" )
    chdir $project
    echo "********************  git status for Project $project  ********************"
    git status
    sleep 0.5
    chdir ..
    echo
end
#
