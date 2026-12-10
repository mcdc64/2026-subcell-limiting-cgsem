#!/bin/bash
#SBATCH --job-name=ast-03
#SBATCH --time=1:00:00
#SBATCH --nodes=1
#SBATCH --ntasks=24

#SBATCH --chdir=.
#SBATCH --output=astr_logs_%J.out
#SBATCH --error=astr_logs_%J.err
#SBATCH --partition=standard

source ../paths.sh
module purge
module load $HDF5_MODULE

export SLURM_CPU_BIND=none


mpirun -n 24 $SOD2D_P3 positivityDucrosMinmax.json

