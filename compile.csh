#!/bin/csh
#
foreach opt  ( "debug" "release" )
foreach comp ( "gfortan" "ifx" )
rm compile_${opt}_${comp}.log
source scripts/compile_all.csh ${opt} ${comp} >& compile_${opt}_${comp}.log
end
end
