# CSH Scripts

- build_success.csh
   * prints the last line of build.log in the `progs.dat` file
- clone.csh
   * generates a `git clone` for all in the `progs.dat` file
- compile.csh
   * compiles all projects in the `progs.dat` file for each debug/release and gfortran/ifx/flang (the last version compiled is ifx/release as these are installed)
- compile_all.csh
   * compiles all projects in the `progs.dat` file
- copyright.csh
   * changes the copyright from 2024 or 2025 to 2026 or after editing, whatever is needed
- del_build.csh
   * deletes the `build`, `lst*`, `yaml*`, `optrpt*` directories created by `compile_all.csh` script
- git_status.csh
   * performs a `git status` in the `progs.dat` file
- init.csh
   * initializes the compiler to use and whether a release (full optimization) or debug (no optimization) for each project.  Note: `compile_all.csh` has its own set of parameters.  This script is only used for individual project builds/runs.
- push.csh
   * does a git commit/push all uncommitted programs to gitlab
- run_success.csh
   * search the `run.log` file for the `<ERROR>` string
- wipe.csh
   * deletes the `build`, `lst`, `yaml`, and `optrpt` directories created by `compile_all.csh` script along with the `*.log` files
- progs.dat
   * the list of bulk projects to include in a bulk script
   * not included so far
      - AES_Progs
      - full_sato_coeff_data
      - golf
      - testing
      - OLD_*

# Text Files

- gfortran_debug_fflags.txt
   * fortran compiler flags for this compiler and optimization type
- gfortran_release_fflags.txt
   * fortran compiler flags for this compiler and optimization type
- ifx_debug_fflags.txt
   * fortran compiler flags for this compiler and optimization type
- ifx_release_fflags.txt
   * fortran compiler flags for this compiler and optimization type
- flang_debug_fflags.txt
   * fortran compiler flags for this compiler and optimization type
- flang_release_fflags.txt
   * fortran compiler flags for this compiler and optimization type
