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
    echo "% source compile_all.csh <release|debug> <ifx|gfortran>"
    echo "   Your Input: -${debug}- -${compiler}-"
    exit
endif
#
if ( $compiler != "ifx"  &&  $compiler != "gfortran" ) then
    echo "% source compile_all.csh <release|debug> <ifx|gfortran>"
    echo "   Your Input: -${debug}- -${compiler}-"
    exit
endif
#
if ( $compiler != "ifx" ) then
    module purge
    module add compiler/latest
    ifx --version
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
# Get the total num,ber of files for each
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
    echo "Project $project with Compiler $compiler and Optimization $debug at $count out of $progs_count -- Wiping unnecessary directories and files and pulling the latest version"
    echo "===================================================================================================="
    echo "===================================================================================================="
    echo
#
    chdir $project
#
    echo "****************************************************************************************************"
    echo "Wiping out all previous compiles"
    foreach file ( "build.log" "run.log" "install.log" )
	if ( -e $file ) then
	    rm $file
	endif
    end
    foreach direct ( "build" "lst" "yaml" )
	if ( -d $direct ) then
	    rm -rf $direct
	endif
    end
    foreach direct ( "lst" "yaml" )
	rm *.${direct} >& /dev/null
    end
    echo "****************************************************************************************************"
    echo "Pulling down the latest git repository"
    echo "****************************************************************************************************"
    if ( -e pull.log ) then
	rm pull.log
    endif
    git pull >& pull.log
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
    echo "Project $project with Compiler $compiler and Optimization $debug at $count out of $progs_count -- Building, running, and installing the latest version if necessary"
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
    if ( $compiler == "gfortran" ) then
	setenv FPM_FC "gfortran"
	unsetenv FPM_LDFLAGS
	if ( $debug == "release" ) then
	    setenv FPM_FFLAGS "-ffree-form -ffree-line-length-0 -fbacktrace -g  -O3"
	else if ( $debug == "debug" ) then
	    setenv FPM_FFLAGS "-ffree-form -ffree-line-length-0 -fbacktrace -g1 -O0 -fcheck=all"
	endif
	gfortran --version
    else if ( $compiler == "ifx" ) then
	setenv FPM_FC "ifx"
	unsetenv FPM_LDFLAGS
	if ( $debug == "release" ) then
	    setenv FPM_FFLAGS "-list -list-line-len=132 -show all -traceback -heap-arrays -g  -O3 -fp-model=strict -check none                            -qopt-report=3 -mtune=corei7-avx -WB -align array64byte -fno-alias -finline-functions -pad    -funroll-loops "
	else if ( $debug == "debug" ) then
	    setenv FPM_FFLAGS "-list -list-line-len=132 -show all -traceback -heap-arrays -g1 -O0 -fp-model=strict -check all,nouninit,noarg_temp_created "
	endif
	ifx --version
    endif
#
    echo "****************************************************************************************************"
    echo "Building"
    if ( -e build.log ) then
	rm build.log
    endif
    source build.csh >& build.log
#
    echo "****************************************************************************************************"
    echo "Running"
    if ( -e run.log ) then
	rm run.log
    endif
    source run.csh >& run.log
#
    echo "****************************************************************************************************"
    echo "Moving Files"
    foreach move_file ( "lst" "yaml" )
	set cnt = "`( ls -1 *.${move_file} > /dev/null ) |& wc -l`"
	if ( $cnt == "0" ) then
	    if ( -d ${move_file} ) then
		rm -rf ${move_file}
	    endif
	    mkdir ${move_file}
	    mv *.${move_file} ${move_file}
	endif
    end
#
    if ( -e "install.csh" ) then
        echo "****************************************************************************************************"
	echo "Installing"
	if ( -e install.log ) then
	    rm install.log
	endif
	source install.csh >& install.log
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
foreach project ( "`cat scripts/progs.dat`" )
#
#
    chdir $project
    printf "Build log for Executable Project %-20s: %s\n" ${project} "`tail -n 1 build.log`"
    chdir ..
#
end
#
echo "===================================================================================================="
echo "===================================================================================================="
echo "Print out the runing success"
echo "===================================================================================================="
echo "===================================================================================================="
echo
#
foreach project ( "`cat scripts/progs.dat`" )
#
    chdir $project
    printf "Run log for Executable Project %-20s: %i\n" ${project} "`grep -i -c '<ERROR>' run.log`"
    chdir ..
#
end
#
exit
