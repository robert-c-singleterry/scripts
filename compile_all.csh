#!/bin/csh
#
#####################################################################################################
# set my host name (first letter of the hostname : k or h
#####################################################################################################
#
set my_host = `hostname | cut -c1-1`
#
#####################################################################################################
# Set latest compilers for K
#####################################################################################################
#
set latest_k_gcc = "14.2.0"
set latest_k_int = "2024.2.1"
set latest_k_flg = "21.0.0"
#
#####################################################################################################
# Set input types
#####################################################################################################
#
unset type
set type = "$1"
set gcc_comp = "$2"
#
#####################################################################################################
# Check input for valid values
#####################################################################################################
#
if ( $type != "release"  &&  $type != "debug" ) then
    echo "% source compile_all.csh <release|debug> <intel|gcc|flang>"
    echo "   Your Input: -${type}- -${gcc_comp}-"
    exit
endif
#
if ( $gcc_comp != "intel"  &&  $gcc_comp != "gcc"  &&  $gcc_comp != "flang" ) then
    echo "% source compile_all.csh <release|debug> <intel|gcc|flang>"
    echo "   Your Input: -${type}- -${gcc_comp}-"
    exit
endif
#
echo
echo "****************************************************************************************************"
echo "****************************************************************************************************"
echo "Compiling the system with the $gcc_comp compiler in $type mode"
echo "****************************************************************************************************"
echo "****************************************************************************************************"
echo
#
#####################################################################################################
# Set the correct libs/pros.dat
#####################################################################################################
#
if ( -e libs.dat ) then
	echo "****************************************************************************************************"
	echo 'libs.dat exists'
	echo "****************************************************************************************************"
else
	if      ( $type == "debug"    &&  $gcc_comp == "intel" ) then
	    ln -s libs_nopt_intel.dat libs.dat
	else if ( $type == "release"  &&  $gcc_comp == "intel" ) then
	    ln -s libs_intel.dat      libs.dat
	else if ( $type == "debug"    &&  $gcc_comp == "gcc"   ) then
	    ln -s libs_nopt_gcc.dat   libs.dat
	else if ( $type == "release"  &&  $gcc_comp == "gcc"   ) then
	    ln -s libs_gcc.dat        libs.dat
	else if ( $type == "debug"    &&  $gcc_comp == "flang" ) then
	    ln -s libs_nopt_flg.dat   libs.dat
	else if ( $type == "release"  &&  $gcc_comp == "flang" ) then
	    ln -s libs_flg.dat        libs.dat
	endif
endif
if ( -e progs.dat ) then
	echo "****************************************************************************************************"
	echo 'progs.dat exists'
	echo "****************************************************************************************************"
else
	if      ( $type == "debug"    &&  $gcc_comp == "intel" ) then
	    ln -s progs_nopt_intel.dat progs.dat
	else if ( $type == "release"  &&  $gcc_comp == "intel" ) then
	    ln -s progs_intel.dat      progs.dat
	else if ( $type == "debug"    &&  $gcc_comp == "gcc"   ) then
	    ln -s progs_nopt_gcc.dat   progs.dat
	else if ( $type == "release"  &&  $gcc_comp == "gcc"   ) then
	    ln -s progs_gcc.dat        progs.dat
	else if ( $type == "debug"    &&  $gcc_comp == "flang" ) then
	    ln -s progs_nopt_flg.dat   progs.dat
	else if ( $type == "release"  &&  $gcc_comp == "flang" ) then
	    ln -s progs_flg.dat        progs.dat
	endif
endif
#
#####################################################################################################
# Get the total num,ber of files for each
#####################################################################################################
#
set libs_count  = `cat libs.dat  | wc -l`
set progs_count = `cat progs.dat | wc -l`
#
#####################################################################################################
# Wiping out the not git data
#####################################################################################################
#
set count = 0
foreach line ( "`cat libs.dat`" )
#
    set argv = ( ${line} )
    set compiler=$1
    set opt=$2
    set version=$3
    set project=$4
#
    @ count = $count + 1
#
    echo
    echo "===================================================================================================="
    echo "===================================================================================================="
    echo "Project $project with Compiler $compiler $version and Optimization $type at $count out of $libs_count"
    echo "===================================================================================================="
    echo "===================================================================================================="
    echo
#
    chdir $project
#
    echo "****************************************************************************************************"
    echo "Wiping out all previous compiles"
    foreach file ( "build.log" "run.log" )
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
set count = 0
foreach line ( "`cat progs.dat`" )
#
    set argv = ( ${line} )
    set compiler=$1
    set opt=$2
    set version=$3
    set project=$4
#
    @ count = $count + 1
#
    echo
    echo "===================================================================================================="
    echo "===================================================================================================="
    echo "Project $project with Compiler $compiler $version and Optimization $type at $count out of $progs_count"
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
#
#####################################################################################################
# Compiling the libraries
#####################################################################################################
#
set count = 0
foreach line ( "`cat libs.dat`" )
#
    set argv = ( ${line} )
    set compiler=$1
    set opt=$2
    set version=$3
    set project=$4
#
    @ count = $count + 1
#
    echo
    echo "===================================================================================================="
    echo "===================================================================================================="
    echo "Project $project with Compiler $compiler $version and Optimization $type at $count out of $libs_count"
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
	if ( $my_host == 'k' ) then
	    module purge
	    module add FastX-server/3.2.34
	    if ( $version == "latest" ) then
		module add gcc/$latest_k_gcc
	    else
		module add gcc/$version
	    endif
	endif
    	setenv FPM_FC "gfortran"
	unsetenv FPM_LDFLAGS
	if ( $type == "release"  &&  $opt == "opt" ) then
	    setenv FPM_FFLAGS "-ffree-form -ffree-line-length-0 -std=f2018 -fbacktrace -O3"
	else if ( $type == "debug"  ||  $opt == "nopt" ) then
	    setenv FPM_FFLAGS "-ffree-form -ffree-line-length-0 -std=f2018 -fbacktrace -O0 -fcheck=all"
	endif
	gfortran --version
    else if ( $compiler == "ifx" ) then
	if ( $my_host == 'k' ) then
	    module purge
	    module add FastX-server/3.2.34
	    if ( $version == "latest" ) then
		module add intel_oneAPI/$latest_k_int
	    else
		module add intel/$version
	    endif
	endif
	setenv FPM_FC "ifx"
	unsetenv FPM_LDFLAGS
	if ( $type == "release"  &&  $opt == "opt" ) then
	    setenv FPM_FFLAGS "-list -list-line-len=132 -show all -traceback -heap-arrays -g  -O3 -check none          -qopt-report=3                        -mtune=corei7-avx -WB -align array64byte -fno-alias -finline-functions -pad    -funroll-loops "
	else if ( $type == "debug"  ||  $opt == "nopt" ) then
	    setenv FPM_FFLAGS "-list -list-line-len=132 -show all -traceback -heap-arrays -g1 -O0 -check all,nouninit "
	endif
	ifx --version
    else if ( $compiler == "flang" ) then
	if ( $my_host == 'k' ) then
	    module purge
	    module add FastX-server/3.2.34
	    if ( $version == "latest" ) then
		module add flang/$latest_k_flg
	    else
		module add flang/$version
	    endif
	endif
	setenv FPM_FC "flang-new"
	unsetenv FPM_LDFLAGS
	if ( $type == "release"  &&  $opt == "opt" ) then
	    setenv FPM_FFLAGS "-g  -O3 -mtune=corei7-avx "
	else if ( $type == "debug"  ||  $opt == "nopt" ) then
	    setenv FPM_FFLAGS "-g1 -O0 "
	endif
	flang --version
    else if ( $compiler == "ifort" ) then
	if ( $my_host == 'k' ) then
	    module purge
	    module add FastX-server/3.2.34
	    if ( $version == "latest" ) then
		module add intel_oneAPI/$latest_k_int
	    else
		module add intel/$version
	    endif
	endif
	setenv FPM_FC "ifort"
	unsetenv FPM_LDFLAGS
	if ( $type == "release"  &&  $opt == "opt" ) then
	    setenv FPM_FFLAGS "-list -list-line-len=132 -show all -traceback -heap-arrays -g  -O3 -check none                  -qopt-report=5 -qopt-report-phase=all -mtune=corei7-avx -WB -align array64byte -fno-alias -finline-functions -pad    -unroll-aggressive -ipo -diag-disable 10346,10397,11021 -no-inline-max-size -no-inline-max-total-size -no-inline-max-per-routine -no-inline-max-per-compile "
	else if ( $type == "debug"  ||  $opt == "nopt" ) then
	    setenv FPM_FFLAGS "-list -list-line-len=132 -show all -traceback -heap-arrays -g1 -O0 -check all "
	endif
	ifort --version
    else
	echo "The first item is not gfortran|ifx|ifort"
	exit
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
    source run.csh   >& run.log
#
    echo "****************************************************************************************************"
    echo "Moving Files"
    echo "****************************************************************************************************"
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
    chdir ..
#
end
#
#####################################################################################################
# Compiling and installing the programs
#####################################################################################################
#
set count = 0
foreach line ( "`cat progs.dat`" )
#
    set argv = ( ${line} )
    set compiler=$1
    set opt=$2
    set version=$3
    set project=$4
#
    @ count = $count + 1
#
    echo
    echo "===================================================================================================="
    echo "===================================================================================================="
    echo "Project $project with Compiler $compiler $version and Optimization $type at $count out of $progs_count"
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
	if ( $my_host == 'k' ) then
	    module purge
	    module add FastX-server/3.2.34
	    if ( $version == "latest" ) then
		module add gcc/$latest_k_gcc
	    else
		module add gcc/$version
	    endif
	endif
	setenv FPM_FC "gfortran"
	unsetenv FPM_LDFLAGS
	if ( $type == "release"  &&  $opt == "opt" ) then
	    setenv FPM_FFLAGS "-ffree-form -ffree-line-length-0 -std=f2018 -fbacktrace -O3"
	else if ( $type == "debug"  ||  $opt == "nopt" ) then
	    setenv FPM_FFLAGS "-ffree-form -ffree-line-length-0 -std=f2018 -fbacktrace -O0 -fcheck=all"
	endif
	gfortran --version
    else if ( $compiler == "ifx" ) then
	if ( $my_host == 'k' ) then
	    module purge
	    module add FastX-server/3.2.34
	    if ( $version == "latest" ) then
		module add intel_oneAPI/$latest_k_int
	    else
		module add intel/$version
	    endif
	endif
	setenv FPM_FC "ifx"
	unsetenv FPM_LDFLAGS
	if ( $type == "release"  &&  $opt == "opt" ) then
	    setenv FPM_FFLAGS "-list -list-line-len=132 -show all -traceback -heap-arrays -g  -O3 -check none          -qopt-report=3                        -mtune=corei7-avx -WB -align array64byte -fno-alias -finline-functions -pad    -funroll-loops "
	else if ( $type == "debug"  ||  $opt == "nopt" ) then
	    setenv FPM_FFLAGS "-list -list-line-len=132 -show all -traceback -heap-arrays -g1 -O0 -check all,nouninit "
	endif
	ifx --version
    else if ( $compiler == "flang" ) then
	if ( $my_host == 'k' ) then
	    module purge
	    module add FastX-server/3.2.34
	    if ( $version == "latest" ) then
		module add flang/$latest_k_flg
	    else
		module add flang/$version
	    endif
	endif
	setenv FPM_FC "flang-new"
	unsetenv FPM_LDFLAGS
	if ( $type == "release"  &&  $opt == "opt" ) then
	    setenv FPM_FFLAGS "-g  -O3 -mtune=corei7-avx "
	else if ( $type == "debug"  ||  $opt == "nopt" ) then
	    setenv FPM_FFLAGS "-g1 -O0 "
	endif
	flang --version
    else if ( $compiler == "ifort" ) then
	if ( $my_host == 'k' ) then
	    module purge
	    module add FastX-server/3.2.34
	    if ( $version == "latest" ) then
		module add intel_oneAPI/$latest_k_int
	    else
		module add intel/$version
	    endif
	endif
	setenv FPM_FC "ifort"
	unsetenv FPM_LDFLAGS
	if ( $type == "release"  &&  $opt == "opt" ) then
	    setenv FPM_FFLAGS "-list -list-line-len=132 -show all -traceback -heap-arrays -g  -O3 -check none                  -qopt-report=5 -qopt-report-phase=all -mtune=corei7-avx -WB -align array64byte -fno-alias -finline-functions -pad    -unroll-aggressive -ipo -diag-disable 10346,10397,11021 -no-inline-max-size -no-inline-max-total-size -no-inline-max-per-routine -no-inline-max-per-compile "
	else if ( $type == "debug"  ||  $opt == "nopt" ) then
	    setenv FPM_FFLAGS "-list -list-line-len=132 -show all -traceback -heap-arrays -g1 -O0 -check all "
	endif
	ifort --version
    else
	echo "The first item is not gfortran|ifx|ifort"
	exit
    endif
#
    echo "****************************************************************************************************"
    echo "Building"
    if ( -e build.log ) then
	rm build.log
    endif
    source build.csh   >& build.log
#
    echo "****************************************************************************************************"
    echo "Running"
    if ( -e run.log ) then
	rm run.log
    endif
    source run.csh     >& run.log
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
    echo "****************************************************************************************************"
    echo "Installing"
    echo "****************************************************************************************************"
    if ( -e install.log ) then
	rm install.log
    endif
    source install.csh >& install.log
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
foreach line ( "`cat libs.dat`" )
#
    set argv = ( ${line} )
    set compiler=$1
    set opt=$2
    set version=$3
    set project=$4
#
    chdir $project
    printf "Build log for Library    Project %-20s: %s\n" ${project} "`tail -n 1 build.log`"
    chdir ..
#
end
#
echo
#
foreach line ( "`cat progs.dat`" )
#
    set argv = ( ${line} )
    set compiler=$1
    set opt=$2
    set version=$3
    set project=$4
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
foreach line ( "`cat libs.dat`" )
#
    set argv = ( ${line} )
    set compiler=$1
    set opt=$2
    set version=$3
    set project=$4
#
    chdir $project
    printf "Run log for Library    Project %-20s: %i\n" ${project} "`grep -i -c '<ERROR>' run.log`"
    chdir ..
#
end
#
echo
#
foreach line ( "`cat progs.dat`" )
#
    set argv = ( ${line} )
    set compiler=$1
    set opt=$2
    set version=$3
    set project=$4
#
    chdir $project
    printf "Run log for Executable Project %-20s: %i\n" ${project} "`grep -i -c '<ERROR>' run.log`"
    chdir ..
#
end
#
rm libs.dat
rm progs.dat
#
exit
