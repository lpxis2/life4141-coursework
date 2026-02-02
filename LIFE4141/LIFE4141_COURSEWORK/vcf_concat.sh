#!/bin/bash
# Script to concatenate per-chromosome VCFs into a single VCF

#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=20
#SBATCH --job-name=stickconcat
#SBATCH --mem=20g
#SBATCH --time=24:00:00
#SBATCH --mail-user=lpxis2@nottingham.ac.uk
#SBATCH --mail-type=begin
#SBATCH --mail-type=end
#SBATCH --mail-type=fail

module load bcftools-uoneasy/1.18-GCC-13.2.0

VCF_DIR=$HOME/LIFE4141_COURSEWORK/results/vcf
SCRIPT_DIR=$HOME/LIFE4141_COURSEWORK/scripts

# Output directory
ls -1 $VCF_DIR/stick.MQ20.*.vcf.gz > $SCRIPT_DIR/vcf.list.txt

# Concatenate all per-chromosome VCFs into a single VCF
bcftools concat \
  --file-list $SCRIPT_DIR/vcf.list.txt \
  -Oz \
  --output "$VCF_DIR/stick.combined.vcf.gz"

# Index the merged VCF
bcftools index "$VCF_DIR/stick.combined.vcf.gz"

echo "Merge complete. Master file located at: $VCF_DIR/stick.combined.vcf.gz"


