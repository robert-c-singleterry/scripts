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
if ( $comp == "gcc" ) then
    setenv FPM_FC "gfortran"
else if ( $comp == "ifx" ) then
    setenv FPM_FC "ifx"
endif
#
unsetenv FPM_LDFLAGS
setenv FPM_FFLAGS "`cat ../scripts/${FPM_FC}_${$type}_fflags.txt`"
#
