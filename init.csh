#!/bin/csh
#
#####################################################################################################
# Set input types
#####################################################################################################
#
unset type
unset comp
set comp = "$1"
set type = "$2"
#
#####################################################################################################
# Check input for valid values
#####################################################################################################
#
if ( $comp != "gcc"  &&  $comp != "ifort"  &&  $comp != "ifx"  &&  $comp != "flang" ) then
    echo "% source init.csh <gcc|ifort|ifx|flang> <release|debug>"
    echo "   Your Input: -${comp}-  -${type}-"
    exit
endif
#
if ( $type != "release"  &&  $type != "debug" ) then
    echo "% source init.csh <gcc|ifort|ifx|flang> <release|debug>"
    echo "   Your Input: -${comp}-  -${type}-"
    exit
endif
#
#####################################################################################################
# gfortran compiler
#####################################################################################################
#
if ( $comp == "gcc" ) then
    setenv FPM_FC "gfortran"
    unsetenv FPM_LDFLAGS
    if ( $type == "release" ) then
	setenv FPM_FFLAGS "-ffree-form -ffree-line-length-0 -fbacktrace -O3"
    else if ( $type == "debug" ) then
	setenv FPM_FFLAGS "-ffree-form -ffree-line-length-0 -fbacktrace -O0 -fcheck=all"
    endif
#
#####################################################################################################
# ifx compiler
#####################################################################################################
#
else if ( $comp == "ifx" ) then
    setenv FPM_FC "ifx"
    unsetenv FPM_LDFLAGS
    if ( $type == "release" ) then
	setenv FPM_FFLAGS "-list -list-line-len=132 -show all -traceback -heap-arrays -g  -O3 -check none          -qopt-report=5 -qopt-report-phase=all -mtune=corei7-avx -WB -align array64byte -fno-alias -finline-functions -pad    -funroll-loops "
    else if ( $type == "debug" ) then
	setenv FPM_FFLAGS "-list -list-line-len=132 -show all -traceback -heap-arrays -g1 -O0 -check all,nouninit,noarg_temp_created "
    endif
#
#####################################################################################################
# ifort compiler
#####################################################################################################
#
else if ( $comp == "ifort" ) then
    setenv FPM_FC "ifort"
    unsetenv FPM_LDFLAGS
    if ( $type == "release" ) then
	setenv FPM_FFLAGS "-list -list-line-len=132 -show all -traceback -heap-arrays -g  -O3 -check none          -qopt-report=5 -qopt-report-phase=all -mtune=corei7-avx -WB -align array64byte -fno-alias -finline-functions -pad    -unroll-aggressive -ipo -diag-disable 10346,10397,11021 -no-inline-max-size -no-inline-max-total-size -no-inline-max-per-routine -no-inline-max-per-compile "
    else if ( $type == "debug" ) then
	setenv FPM_FFLAGS "-list -list-line-len=132 -show all -traceback -heap-arrays -g1 -O0 -check all "
    endif
#
#####################################################################################################
# flang compiler
#####################################################################################################
#
else if ( $comp == "flang" ) then
    setenv FPM_FC "flang-new"
    unsetenv FPM_LDFLAGS
    if ( $type == "release" ) then
	setenv FPM_FFLAGS "-g  -O3 -mtune=corei7-avx "
    else if ( $type == "debug" ) then
	setenv FPM_FFLAGS "-g1 -O0 "
    endif
#
endif
#
