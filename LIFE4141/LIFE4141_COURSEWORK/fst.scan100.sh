#!/bin/bash
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --job-name=fst.scan
#SBATCH --ntasks-per-node=1
#SBATCH --mem=4G
#SBATCH --time=2:00:00
#SBATCH --mail-user=lpxis2@nottingham.ac.uk
#SBATCH --mail-type=begin
#SBATCH --mail-type=end
#SBATCH --mail-type=fail

module load vcftools-uoneasy/0.1.16-GCC-12.3.0

INPUT_VCF=$HOME/LIFE4141_COURSEWORK/results/vcf/stick.100b.vcf.gz

# Use this command to extract individual names (which will include path)
# module load bcftools-uoneasy/1.18-GCC-13.2.00
# bcftools query -l $YOURVCF
# Basic script to estimate Fst in windows across the genome
# Example code for vcftools Fst window scan in obse vs obsm contrast

vcftools --gzvcf $HOME/LIFE4141_COURSEWORK/results/vcf/stick.100b.vcf.gz \
  --weir-fst-pop obse.txt \
  --weir-fst-pop obsm.txt \
  --fst-window-size 50000 \
  --fst-window-step 10000 \
  --out $HOME/LIFE4141_COURSEWORK/results/vcf/fst/fst_100b_50kb
# Best practice to keep only sites with less than 20% of the data missing
# MAF as before - both MAF and missing should have no impact because already filtered on this basis
# A suggested window size; you may experiment to see if you can reduce this to the point that adjacent outlier (top 1%) windows start to get similar values.
# Means windows will not overlap with the above window-size. Change in concert with that value.

# Plain text files required for the above according to vcftools manual, list of the membership of each population:

