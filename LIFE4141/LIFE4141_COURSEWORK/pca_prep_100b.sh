#!/bin/bash
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --job-name=pca100b
#SBATCH --mem=2g
#SBATCH --time=04:00:00
#SBATCH --mail-user=lpxis2@nottingham.ac.uk
#SBATCH --mail-type=begin
#SBATCH --mail-type=end
#SBATCH --mail-type=fail

module load plink-uoneasy/2.00a3.7-foss-2023a

set -euo pipefail

# copied it into own results folder, use this instead
VCF=$HOME/LIFE4141_COURSEWORK/results/vcf/stick.100b.vcf.gz

# Output folder
OUTDIR=$HOME/LIFE4141_COURSEWORK/results/pca/stick.100b
mkdir -p "$OUTDIR"
cd "$OUTDIR"

echo "Using VCF: $VCF"
echo "Writing to: $OUTDIR"

# Identify sites to prune (LD pruning)
plink --vcf "$VCF" --double-id --allow-extra-chr \
  --set-missing-var-ids @:# \
  --indep-pairwise 50 10 0.1 --out stick

# Prune + create PCA
plink --vcf "$VCF" --double-id --allow-extra-chr --set-missing-var-ids @:# \
  --extract stick.prune.in \
  --make-bed --pca --out stick

echo "Done. Outputs: stick.eigenvec stick.eigenval"

