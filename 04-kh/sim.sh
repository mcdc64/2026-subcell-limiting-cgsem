#!/bin/bash
#SBATCH --job-name=kh-04
#SBATCH --time=1:00:00
#SBATCH --nodes=1
#SBATCH --ntasks=24

#SBATCH --chdir=.
#SBATCH --output=kh_logs_%J.out
#SBATCH --error=kh_logs_%J.err
#SBATCH --partition=standard

source ../paths.sh
module purge
module load $HDF5_MODULE

export SLURM_CPU_BIND=none

mpirun -n 24 $SOD2D_P7 KelvinHelmholtzInstability.json

