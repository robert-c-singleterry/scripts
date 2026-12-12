#!/bin/csh
#
foreach project ( "`cat scripts/progs.dat`" )
#
    chdir $project
#
    echo "Wiping out build/lst/yaml/optrpt directories for Project $project"
#
    foreach direct ( "build" \
                     "lst_ifx_debug"      "lst_ifx_release" \
		     "lst_gfortran_debug" "lst_gfortran_release" \
		     "yaml_ifx_debug"     "yaml_ifx_release" \
		     "optrpt_ifx_debug"   "optrpt_ifx_release" )
	if ( -d $direct ) then
	    rm -rf $direct
	endif
    end
#
    chdir ..
#
end
#
