#!/bin/bash
#SBATCH --job-name=ffs-12
#SBATCH --time=3:00:00
#SBATCH --nodes=1
#SBATCH --ntasks=24

#SBATCH --chdir=.
#SBATCH --output=mms_logs_%J.out
#SBATCH --error=mms_logs_%J.err
#SBATCH --partition=standard

source ../paths.sh
module purge
module load $HDF5_MODULE

export SLURM_CPU_BIND=none

mpirun -n 24 $SOD2D_SRC_DIR FV_refined.json

