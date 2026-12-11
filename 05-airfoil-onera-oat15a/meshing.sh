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

module purge
module load gmsh/4.15.0-foss-2025a
module load Anaconda3

gmsh_script_name="oat15a_buffet_p3"

gmsh $gmsh_script_name.geo -o $gmsh_script_name.msh -0
python /home/x682/x682672/sod2d-mms/build-acc-p4-sequential/utils/gmsh2sod2d.py $gmsh_script_name -r 3 -p 4

module load HDF5/1.14.6-gompi-2025a
mpirun -np 1 /home/x682/x682672/sod2d/build-p4/tool_meshConversorPar/tool_meshConversorPar MeshPartitioning.json
