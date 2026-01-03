#!/bin/csh
#
foreach project ( "`cat scripts/progs.dat`" )
    echo "GIT Clone for Project -$project-"
    git clone git@gitlab.com:robert.singleterry-group/${project}.git
    echo
end
#
