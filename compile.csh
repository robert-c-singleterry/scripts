#!/bin/csh
#
foreach opt  ( "debug" "release" )
foreach comp ( "gfortan" "ifx" )
rm compile_$opt_$comp.log
source scripts/compile_all.csh $opt $comp >& compile_$opt_$comp.log
end
end
