// Módulo: Control de calidad de ensamblajes (Quast + CheckM)

process ASSEMBLY_QC {
    tag "Assembly QC on $sample"
    publishDir "${params.outdir}/04_assembly_qc", mode: 'copy'

    input:
        path(contigs)

    output:
        path("quast_report/*"), emit: quast_report
        path("checkm_report/*"), emit: checkm_report

    script:
    """
    mkdir -p quast_report checkm_report
    
    # Quast - métricas de ensamblaje
    quast.py -o quast_report $contigs
    
    # CheckM - evaluación de completitud y contaminación
    checkm lineage_wf -x fasta . checkm_output 2>&1 | tee checkm_report/checkm.log
    checkm qa -o 2 checkm_output checkm_report/checkm_qa.txt
    """
}