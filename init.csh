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
if ( $comp != "gfortran"  &&  $comp != "ifx"  ) then
    echo "% source init.csh <gfortran|ifx> <release|debug>"
    echo "   Your Input: -${comp}-  -${type}-"
    exit
endif
#
if ( $type != "release"  &&  $type != "debug" ) then
    echo "% source init.csh <gfortran|ifx> <release|debug>"
    echo "   Your Input: -${comp}-  -${type}-"
    exit
endif
#
setenv FPM_FC "$comp"
unsetenv FPM_LDFLAGS
setenv FPM_FFLAGS "`cat ../scripts/${FPM_FC}_${type}_fflags.txt`"
#
echo "This is what you asked for: =*=${FPM_FC}=*= compiler with flags =*=${FPM_FFLAGS}=*="
#
