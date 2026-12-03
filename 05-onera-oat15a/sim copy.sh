#!/bin/bash
#SBATCH --job-name=buf-10
#SBATCH --time=72:00:00
#SBATCH --nodes=1
#SBATCH --ntasks=30

#SBATCH --chdir=.
#SBATCH --output=buff_logs_%J.out
#SBATCH --error=buff_logs_%J.err
#SBATCH --partition=standard 

module purge
module load HDF5/1.14.6-gompi-2025a

export SLURM_CPU_BIND=none

SOD2D_SRC_DIR=/home/x682/x682672/sod2d-mms/build-acc-p3/src/app_sod2d/sod2d

mpirun -n 30 $SOD2D_SRC_DIR onera-oat15a.json