#!/bin/bash
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --job-name=filter90
#SBATCH --mem=8g
#SBATCH --time=48:00:00
#SBATCH --mail-user=lpxis2@nottingham.ac.uk
#SBATCH --mail-type=begin
#SBATCH --mail-type=end
#SBATCH --mail-type=fail

module load bcftools-uoneasy/1.18-GCC-13.2.0
module load vcftools-uoneasy/0.1.16-GCC-12.3.0

# Input and output VCFs
VCF_IN=$HOME/LIFE4141_COURSEWORK/results/vcf/stick.combined.vcf.gz 
VCF_OUT=$HOME/LIFE4141_COURSEWORK/results/vcf/stick.90.vcf.gz

# set filters
MAF=0.05
MISS=0.90        # stricter missingness threshold
QUAL=30
MIN_DEPTH=1
MAX_DEPTH=50

# Use vcftools to filter data
vcftools --gzvcf $VCF_IN \
  --remove-indels \
  --maf $MAF \
  --max-missing $MISS \
  --minQ $QUAL \
  --min-meanDP $MIN_DEPTH \
  --max-meanDP $MAX_DEPTH \
  --minDP $MIN_DEPTH \
  --maxDP $MAX_DEPTH \
  --recode --stdout | bgzip -c > $VCF_OUT

# Index filtered VCF
bcftools index $VCF_OUT

# Keep only bi-allelic SNPs
VCFB=$HOME/LIFE4141_COURSEWORK/results/vcf/stick.90b.vcf.gz

bcftools view \
  -Oz \
  --max-alleles 2 \
  --exclude-types indels \
  -o $VCFB \
  $VCF_OUT

# Count number of SNPs
bcftools view -H $VCFB | wc -l > $VCFB.SNPS.txt

