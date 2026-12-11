# REPRODUCIBILITY REPO FOR SUBCELL LIMITING STRATEGIES WITH CONTINUOUS GALERKIN METHODS
## Introduction
Welcome to the reproducibility repo! It contains all the information needed to run the cases shown in the paper and verify the output. There are three steps to running the cases:
- Building SOD2D with the relevant settings and commit hash
- Generating the meshes used
- Running the cases and viewing the output.

### Requirements
To run these cases as intended, you will need access to a HPC cluster which allows:
- loading Lmod modules (**gmsh**, **HDF5** and **python** with the numpy and h5py modules)
- submitting SLURM jobs, with up to 30 parallel MPI processes. 

The most expensive cases (01: supersonic cylinder channel flow and 05: ONERA OAT15A airfoil) may take multiple days to integrate to the times seen in the paper.

Access to GPU acceleration is not explicitly required, but will make the cases run faster.

## SOD2D setup
SOD2D is a continuous Galerkin spectral element solver for the Navier-Stokes equations, used in the paper to demonstrate the subcell limiting method for stabilisation of pathological CFD cases. The source code can be found at 
```
gitlab.com/bsc_sod2d/sod2d_gitlab
```

### Cloning the SOD2D repo
For reproducibility, the cases should be run with a specific commit of the SOD2D repo. The commands shown below will (a) pull the repo and (b) checkout the relevant commit.
```
git clone -b 306-add-lps-flux-for-subcell-limiting git@gitlab.com:bsc_sod2d/sod2d_gitlab.git
git checkout e1e92b59bf5b6224516918d233e889bbb8f31294
```

### Building SOD2D

SOD2D should be built as outlined in its own tutorial pages. Note it requires the HDF5 library, built *using the exact same compiler as you will use for building SOD2D itself*. If you cannot load modules, you will need to set the relevant environment variables manually when building and running SOD2D.

The cases in this repo use three different spectral element orders, which are set at compile time in SOD2D. Hence, to run all cases, you will need to build SOD2D three times. The orders needed are shown below:
- Astrophysical jet, forward facing step, OAT15A airfoil, method of manufactured solutions: p = 3
- Supersonic cylinder channel flow, method of manufactured solutions: p = 4
- Kelvin-Helmholtz instability: p = 7

Finally, to generate the meshes used in the cases, the repo requires access to SOD2D's mesh partitioning tool. Make sure, therefore, that the **TOOL_MESHPART** option is set to **ON** in SOD2D's CMakeLists.txt.

## Generating Meshes

To generate the meshes for the simulations, run the `meshing.sh` script in the folder of each case. Note that you will need to set the locations of your cluster's gmsh, HDF5 and Python modules in `paths.sh`. You can set the number of ranks to partition the mesh in `MeshPartitioning.json` - this will also change the number of processes needed to run the case.

NOTE - the Python environment must have **h5py** and **numpy** installed. If an Anaconda module is available, it will have both of these.

## Running Cases

Once the mesh is generated, run the case by submitting the job (within the case folder):
```
sbatch sim-file-here.sh
```
The case should then produce results files at regular intervals, in VTK format, which can be studied in visualisation programs like Paraview.

If using CPU parallelisation only, expect some cases to take a significant amount of time (~24-48 hrs) to reproduce the results seen in the paper.