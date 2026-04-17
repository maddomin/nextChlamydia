// Módulo: Limpieza de reads (Trimmomatic)

process TRIMMING {
    tag "Trimming on $sample"
    publishDir "${params.outdir}/02_trimmed", mode: 'copy'

    input:
        tuple val(sample), path(reads)

    output:
        tuple val(sample), path("trimmed/*_paired*.fastq.gz"), emit: trimmed_reads
        path("trimmed/*_unpaired*.fastq.gz"), emit: unpaired
        path("trimmed/*.log"), emit: log

    script:
    """
    mkdir -p trimmed
    
    trimmomatic PE -threads ${task.cpus} \\
        ${reads[0]} ${reads[1]} \\
        trimmed/${sample}_1_paired.fastq.gz \\
        trimmed/${sample}_1_unpaired.fastq.gz \\
        trimmed/${sample}_2_paired.fastq.gz \\
        trimmed/${sample}_2_unpaired.fastq.gz \\
        ILLUMINACLIP:TruSeq3-PE.fa:2:30:10 \\
        LEADING:3 TRAILING:3 SLIDINGWINDOW:4:15 MINLEN:36 \\
        2> trimmed/${sample}_trimmomatic.log
    """
}