#!/usr/bin/env nextflow

// Classify sequence fragments (virus/plasmid/chromosome/etc) with DeepMicroClass2
// Command is `deepmicroclass2` (the image's runscript: exec deepmicroclass2 "$@")
 process deepmicroclass2 {
    label "process_high"
    label "process_gpu"
    label "publish_final"
    container "${params.container__deepmicroclass2}"

    input:
        tuple val(sampleid), path(contigs)

    output:
        tuple val(sampleid), path("${sampleid}"), emit: classification

    shell:
    '''
    deepmicroclass2 \
    --contig !{contigs} \
    --out_dir !{sampleid} \
    --model !{params.deepmicroclass2_model}
    '''
}
