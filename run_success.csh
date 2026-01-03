#!/bin/csh
#
foreach project ( "`cat scripts/progs.dat`" )
#
    chdir $project
    printf "Run log for Executable Project %-20s: %i\n" ${project} "`grep -i -c '<ERROR>' run.log`"
    chdir ..
#
end
#
