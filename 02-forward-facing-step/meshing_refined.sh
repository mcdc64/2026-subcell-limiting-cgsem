#!/bin/bash
#SBATCH --job-name=meshing
#SBATCH --time=1:00:00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=80
#SBATCH --chdir=.
#SBATCH --output=meshing_logs_%J.out
#SBATCH --error=meshing_logs_%J.err
#SBATCH --partition=standard-gpu 

source ../paths.sh
module purge
module load $GMSH_MODULE
module load $PYTHON_MODULE

gmsh_script_name="supersonicForwardStep_refined"

gmsh $gmsh_script_name.geo -o $gmsh_script_name.msh -0
python $GMSH2SOD2D $gmsh_script_name -r 3 -p 7

module load $HDF5_MODULE
mpirun -np 1 $MESH_CONVERSOR MeshPartitioning.json
