#!/bin/bash
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --job-name=phylogeny
#SBATCH --cpus-per-task=24
#SBATCH --mem=16G
#SBATCH --time=12:00:00
#SBATCH --mail-user=lpxis2@nottingham.ac.uk
#SBATCH --mail-type=ALL

# 1. Path to your VCF (using the 100% filtered one for a clean tree)
VCF_IN=$HOME/LIFE4141_COURSEWORK/results/vcf/stick.100b.vcf.gz
OUT_DIR=$HOME/LIFE4141_COURSEWORK/results/vcf
PHY_FILE=$OUT_DIR/stick.100b.phy

# 2. Convert VCF to Phylip format
# Ensure vcf2phylip.py is in your current directory
python3 vcf2phylip.py -i $VCF_IN -o $PHY_FILE

# 3. Load RAxML-NG
module load raxml-ng-uoneasy/1.2.0-GCC-12.3.0

# 4. Run RAxML-NG
# We use the .phy file created in the previous step
raxml-ng --all \
         --msa $PHY_FILE \
         --threads $SLURM_CPUS_PER_TASK \
         --force perf_threads \
         --model GTR+G \
         --prefix $OUT_DIR/stick_tree \
         --bs-trees 100
