#!/usr/bin/env nextflow

// Pick one HumGut genome per taxid seen in any sample's Bracken output, highest prevalence_score.
// Runs once over every sample's Bracken file, so it takes a pooledid.
process pick_representative_genomes {
    label "process_single"
    label "publish_intermediate_pooled"
    container "${params.container__pick_representative_genomes}"

    input:
        tuple val(pooledid), path(bracken_files)
        path(humgut_tsv)

    output:
        tuple val(pooledid), path("representative_genomes.tsv"), emit: representative_genomes

    shell:
    '''
    pick_representative_genomes.py \
    --bracken !{bracken_files} \
    --humgut-tsv !{humgut_tsv} \
    --out representative_genomes.tsv
    '''
}
