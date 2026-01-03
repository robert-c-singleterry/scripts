#!/bin/csh
#
foreach file ( `ls -1 --ignore="*.log" --ignore="*.dat" --ignore="OLD*" --ignore="*.csh"` )
    chdir ${file}
    if ( ! ( -e "fpm.toml" ) ) then
	git restore fpm.toml
    endif
    if ( -e "fpm.toml.new" ) then
	rm fpm.toml.new
    endif
    sed 's/2024/2026/g' fpm.toml | sed 's/2025/2026/g' | sed 's/larc.nasa.gov:singleterry/com:robert.singleterry-group/g' >& fpm.toml.new
    rm fpm.toml
    mv fpm.toml.new fpm.toml
    git add fpm.toml
    git commit -m "Fixed fpm.toml to work with new gitlab site and copyright date from 2024 to 2026"
    git push
    chdir ..
end
#
