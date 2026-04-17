#!/usr/bin/env nextflow

// nextClamydia - Pipeline de análisis de Chlamydia

nextflow.enable.dsl = 2

// Parámetros por defecto
params.reads = "$projectDir/data/reads/*_{1,2}.fastq.gz"
params.outdir = "$projectDir/results"
params.sample = "sample"

// Incluir módulos
include { qc_raw } from './modules/qc_raw'
include { trimming } from './modules/trimming'
include { assembly } from './modules/assembly'
include { assembly_qc } from './modules/assembly_qc'

workflow {
    // Channel con los reads de entrada
    reads = Channel.fromFilePairs(params.reads)
    
    // Paso 1: Control de calidad de reads crudos
    qc_raw(reads)
    
    // Paso 2: Limpieza de reads
    trimmed = trimming(qc_raw.out)
    
    // Paso 3: Ensamblaje
    assembled = assembly(trimmed.out)
    
    // Paso 4: Control de calidad de ensamblajes
    assembly_qc(assembled.out)
}

workflow.onComplete {
    println "\n====================================="
    println "Pipeline completado exitosamente!"
    println "Resultados en: ${params.outdir}"
    println "====================================="
}