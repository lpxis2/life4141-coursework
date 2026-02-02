#!/bin/bash
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --job-name=pca_fix
#SBATCH --mem=12g
#SBATCH --time=01:00:00

#load plink
module load plink-uoneasy/2.00a3.7-foss-2023a

#set absolute paths to avoid errors
VCF_FILE=$HOME/LIFE4141_COURSEWORK/results/vcf/stick.FULL_GENOME.90b.vcf.gz
OUT_PATH=$HOME/LIFE4141_COURSEWORK/results/vcf/pca/pca_FINAL_90b_FULL

#create the output directory just in case
mkdir -p $HOME/LIFE4141_COURSEWORK/results/vcf/pca

#run the PCA
plink --vcf "$VCF_FILE" \
  --double-id \
  --allow-extra-chr \
  --set-missing-var-ids @:# \
  --pca \
  --out "$OUT_PATH"
