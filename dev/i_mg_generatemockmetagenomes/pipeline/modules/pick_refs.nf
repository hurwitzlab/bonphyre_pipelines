#!/usr/bin/env nextflow

// Pick random INPHARED spike-in genomes per sample dir and write each dir's contigs.fasta, refs_log.txt and conditions.tsv.
// Sample dirs are spike_in_samples/{type}/sample{n}/; the workflow can take the sample id from each file's parent dirs.
// publish_final_pooled: refs_log.txt / conditions.tsv are the ground truth for the mock metagenomes.
process pick_refs {
    label "process_single"
    label "publish_final_pooled"
    container "${params.container__pick_refs}"

    input:
        tuple val(pooledid), path(accessions_list)
        path(genomes_dir)
        val(replicates)
        val(seed)

    output:
        tuple val(pooledid), path("spike_in_samples/**/contigs.fasta"), emit: contigs
        tuple val(pooledid), path("spike_in_samples/**/refs_log.txt"), emit: refs_log
        tuple val(pooledid), path("spike_in_samples/**/conditions.tsv"), emit: conditions

    shell:
    '''
    pick_refs.py \
    --replicates !{replicates} \
    --seed !{seed} \
    --accessions !{accessions_list} \
    --genomes-dir !{genomes_dir} \
    --outdir spike_in_samples
    '''
}
