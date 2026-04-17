// Módulo: Control de calidad de reads crudos (FastQC)

process QC_RAW {
    tag "QC on $sample"
    publishDir "${params.outdir}/01_qc_raw", mode: 'copy'

    input:
        tuple val(sample), path(reads)

    output:
        path("fastqc_raw/*"), emit: qc_report
        tuple val(sample), path(reads), emit: reads_out

    script:
    """
    mkdir -p fastqc_raw
    fastqc -o fastqc_raw -t ${task.cpus} $reads
    """
}