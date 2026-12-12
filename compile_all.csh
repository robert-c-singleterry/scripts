#!/bin/csh
#
#####################################################################################################
# Set input types
#####################################################################################################
#
unset debug
unset compiler
set debug = "$1"
set compiler = "$2"
#
#####################################################################################################
# Check input for valid values
#####################################################################################################
#
if ( $debug != "release"  &&  $debug != "debug" ) then
    echo "% source compile_all.csh <release|debug> <ifx|gfortran|flang|lfortran>"
    echo "   Your Input: -${debug}- -${compiler}-"
    exit
endif
#
if ( $compiler != "ifx"  &&  $compiler != "gfortran"  &&  $compiler != "flang"  &&  $compiler != "lfortran" ) then
    echo "% source compile_all.csh <release|debug> <ifx|gfortran|flang|lfortran>"
    echo "   Your Input: -${debug}- -${compiler}-"
    exit
endif
#
echo "Compiler Details for ${compiler} with optimization: ${debug}:"
if ( $compiler != "ifx" ) then
    module purge
    module add compiler/latest
    ifx --version
    echo
    gfortran --version
else if ( $compiler != "flang" ) then
    flang --version
else if ( $compiler != "lfortran" ) then
    lfortran --version
else if ( $compiler != "gfortran" ) then
    gfortran --version
endif
#
echo
echo "****************************************************************************************************"
echo "****************************************************************************************************"
echo "Compiling the system with the $compiler compiler in $debug mode"
echo "****************************************************************************************************"
echo "****************************************************************************************************"
echo
#
#####################################################################################################
# Get the total number of files for each
#####################################################################################################
#
set progs_count = `cat scripts/progs.dat | wc -l`
#
#####################################################################################################
# Wiping out the build  data and pulling the latest from the git repository
#####################################################################################################
#
set count = 0
foreach project ( "`cat scripts/progs.dat`" )
#
    @ count = $count + 1
#
    echo
    echo "===================================================================================================="
    echo "===================================================================================================="
    echo "Wiping unnecessary directories and files and pulling the latest version for $count out of $progs_count -- Project $project"
    echo "===================================================================================================="
    echo "===================================================================================================="
    echo
#
    chdir $project
#
    echo "****************************************************************************************************"
    echo "Wiping out all previous compiles"
    foreach file ( "build_${compiler}_${debug}.log" "run_${compiler}_${debug}.log" "install_${compiler}_${debug}.log" "pull_${compiler}_${debug}.log" )
	if ( -e $file ) then
	    rm $file
	endif
    end
    foreach direct ( "build" "lst_${compiler}_${debug}" "yaml_${compiler}_${debug}" "optrpt_${compiler}_${debug}" )
	if ( -d $direct ) then
	    rm -rf $direct
	endif
    end
    foreach direct ( "lst" "yaml" "optrpt" )
	rm *.${direct} >& /dev/null
    end
    echo "****************************************************************************************************"
    echo "Pulling down the latest git repository to pull_${compiler}_${debug}.log"
    echo "****************************************************************************************************"
    git pull >& pull_${compiler}_${debug}.log
#
    chdir ..
#
end
#
#####################################################################################################
# Compiling projects and installing programs
#####################################################################################################
#
set count = 0
foreach project ( "`cat scripts/progs.dat`" )
#
    @ count = $count + 1
#
    echo
    echo "===================================================================================================="
    echo "===================================================================================================="
    echo "Building, running, and installing (if necessary) for $count out of $progs_count with Compiler $compiler and Optimization $debug for Project $project"
    echo "===================================================================================================="
    echo "===================================================================================================="
    echo
#
    chdir $project
#
    echo "****************************************************************************************************"
    echo "Setting up the compiler"
    echo 
#
    setenv FPM_FC "$compiler"
    unsetenv FPM_LDFLAGS
    setenv FPM_FFLAGS "`cat ../scripts/${FPM_FC}_${debug}_fflags.txt`"
    $FPM_FC --version
#
    echo "****************************************************************************************************"
    echo "Building with  =*=${FPM_FC}=*=  with  ${debug}  which are flags  =*=${FPM_FFLAGS}=*="
    set start = `date +%s`
    source build.csh >& build_${compiler}_${debug}.log
    set end   = `date +%s`
    @ delta = $end - $start
    printf "Build log for Project %-21s and took %-10s seconds: %s\n" "${project}" "${delta}" "`tail -n 1 build_${compiler}_${debug}.log`"
#
    echo "****************************************************************************************************"
    echo "Running to  run_${compiler}_${debug}.log"
    set start = `date +%s`
    source run.csh >& run_${compiler}_${debug}.log
    set end   = `date +%s`
    @ delta = $end - $start
    set num = `grep -i -c '<ERROR>' run_${compiler}_${debug}.log`
    if ( $num == 0 ) then
       set flag = "    good   "
    else
	set flag = "**  BAD  **"
    endif
    set check = `echo "${flag}" | cut -c1-2`
    if ( "${check}" == "**" ) then
	printf "Run log for Executable Project %-21s and took %-10s seconds: %s   %s\n" "${project}" "${delta}" "${flag}" "${project}"
    else
	printf "Run log for Executable Project %-21s and took %-10s seconds: %s     \n" "${project}" "${delta}" "${flag}"
    endif
#
    echo "****************************************************************************************************"
    echo "Moving Files to  lst_${compiler}_${debug}  and/or  yaml_${compiler}_${debug}  and/or  optrpt_${compiler}_${debug}  if necessary"
    foreach move_file ( "lst" "yaml" "optrpt" )
	set cnt = "`( ls -1 *.${move_file} > /dev/null ) |& wc -l`"
	if ( $cnt == "0" ) then
	    if ( -d ${move_file}_${compiler}_${debug} ) then
		rm -rf ${move_file}_${compiler}_${debug}
	    endif
	    mkdir ${move_file}_${compiler}_${debug}
	    mv *.${move_file} ${move_file}_${compiler}_${debug}
	endif
    end
#
    if ( -e "install.csh" ) then
        echo "****************************************************************************************************"
	echo "Installing to  install_${compiler}_${debug}.log"
	source install.csh >& install_${compiler}_${debug}.log
    endif
#
    echo "****************************************************************************************************"
#
    chdir ..
#
end
#
echo "===================================================================================================="
echo "===================================================================================================="
echo "Print out the building success"
echo "===================================================================================================="
echo "===================================================================================================="
echo
#
source scripts/build_success.csh ${compiler} ${debug}
#
echo "===================================================================================================="
echo "===================================================================================================="
echo "Print out the runing success"
echo "===================================================================================================="
echo "===================================================================================================="
echo
#
source scripts/run_success.csh ${compiler} ${debug}
#
exit
