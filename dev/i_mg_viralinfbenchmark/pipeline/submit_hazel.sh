#!/bin/bash
#SBATCH --job-name=test
#SBATCH --output=%j.out
#SBATCH --error=%j.err
#SBATCH --time=24:00:00
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G

set -euo pipefail
echo "Running in: $PWD" #to make sure we are running on the right place

# --- ENV ---
# BRC-provided software modules (nextflow, apptainer, etc.) live under this path
module use /usr/local/usrapps/brc/brc_modules/modules
module load nextflow/26.04.3 java/17 apptainer
export NXF_APPTAINER_CACHEDIR="$APPTAINER_CACHEDIR"

# --- Launch the pipeline ---
# TODO: set --contigs to your test contigs on Hazel; quote the glob; sampleid = each file's parent dir name
nextflow run workflows/i_mg_viralinfbenchmark/i_mg_viralinfbenchmark.nf \
    -c workflows/i_mg_viralinfbenchmark/i_mg_viralinfbenchmark.config \
    --contigs '/TODO/path/to/contigs/*/contigs.fa' \
    -profile hazel \
    --project_id test \
    -resume
