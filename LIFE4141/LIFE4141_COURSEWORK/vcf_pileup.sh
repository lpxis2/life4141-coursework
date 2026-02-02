#!/bin/bash
# Script for mpileup in bcftools to generate VCF / BCF file
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=20
#SBATCH --job-name=stickpileupMQ20
#SBATCH --mem=20g
#SBATCH --time=24:00:00
#SBATCH --array=0-19 # 20 chromosomes in chr.names.txt
#SBATCH --mail-user=lpxis2@nottingham.ac.uk
#SBATCH --mail-type=begin
#SBATCH --mail-type=end
#SBATCH --mail-type=fail

module load bcftools-uoneasy/1.18-GCC-13.2.0

# Load chromosome names into an array
mapfile -t ROOTS < chr.names.txt
SAMPLE=${ROOTS[$SLURM_ARRAY_TASK_ID]}

# Reference genome
REF=/share/BioinfMSc/life4141/genome/stickleback_v5_assembly.fa

# Output directory + output file (one per chromosome)
OUTDIR=$HOME/LIFE4141_COURSEWORK/results/vcf
mkdir -p "$OUTDIR"
OUT="$OUTDIR/stick.MQ20.${SAMPLE}.vcf.gz"

# Text file listing ALL bam files (with full paths)
BAMLIST=bam_list.txt

# Run bcftools mpileup and variant calling
bcftools mpileup \
  --threads 20 \
  -Ou \
  -f "$REF" \
  --min-MQ 20 \
  --min-BQ 30 \
  --annotate FORMAT/DP,FORMAT/AD \
  --bam-list "$BAMLIST" \
  -r "${SAMPLE}" | \
bcftools call \
  --threads 20 \
  -m \
  -v \
  -a GQ,GP \
  -Oz \
  -o "$OUT"

bcftools index "$OUT"

