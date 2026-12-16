#!/usr/bin/env nextflow

// Extract the representative genomes from one phoraged HumGut tarball shard as <genome_id>.fna (extract_humgut_phoraged.py).
// One task per shard, all with the same pooledid, e.g.
// A shard may hold none of the needed genomes, so the output is optional.
process extract_humgut_phoraged {
    label "process_low"
    label "publish_intermediate_pooled"
    container "${params.container__extract_humgut_phoraged}"

    input:
        tuple val(pooledid), path(shard)
        path(representative_genomes)
        path(humgut_tsv)

    output:
        tuple val(pooledid), path("phoraged/*.fna"), emit: genomes, optional: true

    shell:
    '''
    extract_humgut_phoraged.py \
    --shard !{shard} \
    --representatives !{representative_genomes} \
    --humgut-tsv !{humgut_tsv} \
    --outdir phoraged
    '''
}
