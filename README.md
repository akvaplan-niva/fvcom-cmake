README
=======

For installation instructions see INSTALL.rst.

CMake
------

The folder CMake/ contains a CMake based, alternative build system for FVCOM. 
The system is contributed as is, and is not officially maintained. The system
has been setup for fcom-5.1. For newer version the src/CMakeLists.txt will
most likely have to be edited, and new source files added.

Example use
----
1. `cd /cluster/home/user/compile`
2. Get FVCOM_5_1_ice_merge (I took it from `/cluster/projects/nn9238k/mib/petsc_compile/FVCOM_5_1_ice_merge`)
3. Had to make a subforlder `FVCOM_source` in `FVCOM_5_1_ice_merge` because it is in the src path in `fvcom-cmake/CMakeLists/fvcom/CMakeLists.txt`
4. First link `src` in fvcom-cmake to `FVCOM_5_1_ice_merge` 
`ln -s /cluster/home/user/compile/path/to/FVCOM_5_1_ice_merge src` 
5. In `compile` folder we should have script `fv5-make` and folder `fvcom-cmake`
6. Adjust the path to fvcom-cmake in `fv5-make` and run

```bash
./fv5-make &> fv5-make-log.out
```

This should create `build` directory with fvcom and write all the output in `fv5-make-log.out`. Executable **`fvcom.bin`** will be generated and saved in `/build/bin`
