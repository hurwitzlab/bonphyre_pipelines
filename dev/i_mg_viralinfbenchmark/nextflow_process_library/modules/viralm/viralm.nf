#!/usr/bin/env nextflow

// Classify sequence fragments as viral/non-viral with ViraLM (DNABERT-2 based)
// Command is `viralm` (the image's runscript: exec viralm "$@")
 process viralm {
    label "process_medium"
    label "process_gpu"
    label "publish_final"
    container "${params.container__viralm}"

    input:
        tuple val(sampleid), path(contigs)
        path(viralm_model)

    output:
        tuple val(sampleid), path("${sampleid}"), emit: classification

    shell:
    '''
    viralm \
    --input !{contigs} \
    --output !{sampleid} \
    --database !{viralm_model} \
    --len !{params.viralm_minlen} \
    --threshold !{params.viralm_threshold} \
    --force
    '''
}
