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
    set num = `grep -i -c '<ERROR>' run_${compiler}_${debug}.log`
    if ( $num == 0 ) then
       set flag = "    good   "
    else
	set flag = "**  BAD  **"
    endif
    set check = `echo "${flag}" | cut -c1-2`
    if ( "${check}" == "**" ) then
	printf "Run log for Executable Project %-21s: %s   %s\n" "${project}" "${flag}" "${project}"
    else
	printf "Run log for Executable Project %-21s: %s\n" "${project}" "${flag}"
    endif
    chdir ..
#
end
#
