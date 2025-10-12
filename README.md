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
5. In the `fvcom-cmake` folder, use the build script `fv5-make`

Build Script Usage
----

The `fv5-make` script automates the build process and organizes output files.

### Usage

```bash
cd fvcom-cmake
./fv5-make <folder_name>
```

### Example

```bash
./fv5-make my_build_v1
```

### What the script does

1. **Creates an output folder** next to `fvcom-cmake` (not inside it) with the specified name
2. **Checks if the folder is empty** - if the folder exists and contains files, the script will stop with an error to prevent overwriting
3. **Builds FVCOM** using CMake with all configured flags
4. **Copies files to the output folder**:
   - Built binary (e.g., `fvcom`)
   - Build script (`fv5-make`) - to track which flags were used
   - Build log (`build.log`) - complete build output with timestamps

### Output Structure

```
/cluster/home/user/compile/
├── fvcom-cmake/              (source code)
│   ├── src/                  (linked to FVCOM source)
│   ├── fv5-make              (build script)
│   └── build/                (temporary build directory)
└── my_build_v1/              (output folder created by script)
    ├── fvcom                 (executable binary)
    ├── fv5-make              (copy of build script with all flags)
    └── build.log             (complete build log)
```

### Build Configuration

The script is pre-configured with the following flags:
- MPI enabled
- MPDATA enabled
- PETSc enabled
- Double precision
- Ice nudging with diagnosis
- Ice shelf support
- Heating calculated
- GCN, TVD, and LIMITED_NO enabled

All output is automatically logged to `build.log` and displayed in the terminal.
