#!/bin/bash
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --job-name=fst.scan.90b
#SBATCH --ntasks-per-node=1
#SBATCH --mem=4G
#SBATCH --time=2:00:00
#SBATCH --mail-user=lpxis2@nottingham.ac.uk
#SBATCH --mail-type=fail

module load vcftools-uoneasy/0.1.16-GCC-12.3.0

# Path to existing 90% filtered VCF
VCF=$HOME/LIFE4141_COURSEWORK/results/vcf/stick.90b.vcf.gz

# Run Fst
vcftools --gzvcf $VCF \
  --weir-fst-pop obse_90b.txt \
  --weir-fst-pop obsm_90b.txt \
  --fst-window-size 50000 \
  --fst-window-step 10000 \
  --out $HOME/LIFE4141_COURSEWORK/results/vcf/fst/fst_90b_50kb
