// Módulo: Ensamblaje del genoma (SPAdes)

process ASSEMBLY {
    tag "Assembly on $sample"
    publishDir "${params.outdir}/03_assembly", mode: 'copy'

    input:
        tuple val(sample), path(reads)

    output:
        path("assembly/contigs.fasta"), emit: contigs
        path("assembly/spades.log"), emit: log

    script:
    """
    mkdir -p assembly
    
    spades.py -1 ${reads[0]} -2 ${reads[1]} \\
        -o assembly \\
        --careful \\
        --threads ${task.cpus} \\
        --memory ${task.memory.toGiga()} \\
        --genome-size ${params.genomeSize} \\
        2>&1 | tee assembly/spades.log
    """
}