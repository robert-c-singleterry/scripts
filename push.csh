#!/bin/csh
#
foreach project ( "`cat scripts/progs.dat`" )
    chdir $project
    echo "\noptrpt*/*" >> .gitignore
    echo "GIT commit/push for Project -$project-"
    git commit -a -m "Update .gitignore for project"
    git push
    echo
    chdir ..
end
#
