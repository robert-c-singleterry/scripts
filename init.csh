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
if ( $comp != "gcc"  &&  $comp != "ifx"  ) then
    echo "% source init.csh <gcc|ifx> <release|debug>"
    echo "   Your Input: -${comp}-  -${type}-"
    exit
endif
#
if ( $type != "release"  &&  $type != "debug" ) then
    echo "% source init.csh <gcc|ifx> <release|debug>"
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
	setenv FPM_FFLAGS "-ffree-form -ffree-line-length-0 -g  -fbacktrace -O3"
    else if ( $type == "debug" ) then
	setenv FPM_FFLAGS "-ffree-form -ffree-line-length-0 -g1 -fbacktrace -O0 -fcheck=all "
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
	setenv FPM_FFLAGS "-list -list-line-len=132 -show all -traceback -heap-arrays -g  -O3 -fp-model=strict -check none                            -qopt-report=3 -mtune=corei7-avx -WB -align array64byte -fno-alias -finline-functions -pad    -funroll-loops "
    else if ( $type == "debug" ) then
	setenv FPM_FFLAGS "-list -list-line-len=132 -show all -traceback -heap-arrays -g1 -O0 -fp-model=strict -check all,nouninit,noarg_temp_created "
    endif
#
endif
#
