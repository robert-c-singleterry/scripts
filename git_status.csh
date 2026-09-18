#!/bin/csh
#
foreach project ( "`cat scripts/progs.dat`" )
    chdir $project
    printf "********************  git status for Project     %-21s\n" ${project}
    if ( `git status | wc --lines` == 4 ) then
        echo "     Project correct"
    else
	echo "************************************************************  UNSAVED FILES EXIST"
	git status
    endif
    sleep 0.5
    chdir ..
    echo
end
#
