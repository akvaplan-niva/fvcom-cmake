README
=======

For installation instructions see INSTALL.rst.

CMake
------

The folder CMake/ contains a CMake based, alternative build system for FVCOM. 
The system is contributed as is, and is not officially maintained. The system
has been setup for fcom-3.2. For newer version the src/CMakeLists.txt will
most likely have to be edited, and new source files added.

Example use
----
- Copy the file `fv3_new_open` to your `/home/user/fvcom/run` folder
- Create a `experiment` folder called *something* based on the uk-fvcom source code
```bash
./fv3_new_open experiment uk-fvcom
```
- Overwrite the existing folder
```
./fv3_new_open experiment uk-fvcom rebuild
```
- Configure your experiment in CMake, `cd ./experiment/build` and `ccmake .`. Configure (c) 2 times, and generate 1 time (g).
- Compile using: `FC=mpifort CC=mpicc CXX=mpicpc make` (i have made an alias called fmake for this operation)
