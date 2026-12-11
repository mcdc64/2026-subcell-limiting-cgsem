#!/bin/bash
#SBATCH --job-name=buf-05
#SBATCH --time=72:00:00
#SBATCH --nodes=1
#SBATCH --ntasks=30

#SBATCH --chdir=.
#SBATCH --output=buff_logs_%J.out
#SBATCH --error=buff_logs_%J.err
#SBATCH --partition=standard 

source ../paths.sh
module purge
module load $HDF5_MODULE

export SLURM_CPU_BIND=none

mpirun -n 30 $SOD2D_P3 onera-oat15a-without-lps.json