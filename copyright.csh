#!/bin/csh
#
set old_year = "2025"
set new_year = "2026"
#
foreach file ( `ls -1 --ignore="*.log" --ignore="*.dat" --ignore="OLD*" --ignore="*.csh"` )
    chdir ${file}
    if ( ! ( -e "fpm.toml" ) ) then
	git restore fpm.toml
    endif
    if ( -e "fpm.toml.new" ) then
	rm fpm.toml.new
    endif
    sed 's/${old_year}/${new_year}/g' fpm.toml >& fpm.toml.new
    rm fpm.toml
    mv fpm.toml.new fpm.toml
    git add fpm.toml
    git commit -m "Fixed fpm.toml to work with new gitlab site and copyright date from ${old_year} to ${new_year}"
    git push
    chdir ..
end
#
