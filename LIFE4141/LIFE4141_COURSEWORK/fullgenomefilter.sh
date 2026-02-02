#!/bin/bash
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --job-name=filter_full
#SBATCH --mem=12g
#SBATCH --time=48:00:00
#SBATCH --mail-user=lpxis2@nottingham.ac.uk
#SBATCH --mail-type=begin
#SBATCH --mail-type=end
#SBATCH --mail-type=fail

module load bcftools-uoneasy/1.18-GCC-13.2.0
module load vcftools-uoneasy/0.1.16-GCC-12.3.0

VCF_DIR=$HOME/LIFE4141_COURSEWORK/results/vcf
VCF_IN=$VCF_DIR/stick.FULL_GENOME.vcf.gz
VCF_OUT=$VCF_DIR/stick.FULL_GENOME.90.vcf.gz
VCFB=$VCF_DIR/stick.FULL_GENOME.90b.vcf.gz

# set filters
# Minor allele frequency
MAF=0.05
# Missing data
MISS=0.90
# Quality filter
QUAL=30
# Only retain positions that are enither to deeply sequenced or at low depth - both may be due to errors 
MIN_DEPTH=1
MAX_DEPTH=50

# Use vcftools to filter data
vcftools --gzvcf $VCF_IN \
  --remove-indels --maf $MAF --max-missing $MISS --minQ $QUAL \
  --min-meanDP $MIN_DEPTH --max-meanDP $MAX_DEPTH \
  --minDP $MIN_DEPTH --maxDP $MAX_DEPTH \
  --recode --stdout | bgzip -c > $VCF_OUT

# Index
bcftools index $VCF_OUT
# Keep bi-allelic SNPs, get rid of indels, write file to compressed vcf
bcftools view -Oz --max-alleles 2 --exclude-types indels -o $VCFB $VCF_OUT
bcftools index $VCFB
# Count number of SNPs in filtered VCF
bcftools view -H $VCFB | wc -l > $VCFB.SNPS.txt
