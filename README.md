# nextClamydia

Pipeline de análisis de *Chlamydia* implementado en Nextflow.

## Descripción

Pipeline bioinformático para el análisis de secuenciación de *Chlamydia* que incluye:

- **Control de calidad** de reads crudos (FastQC)
- **Limpieza de reads** (Trimmomatic)
- **Ensamblaje** del genoma (SPAdes)
- **Control de calidad de ensamblajes** (Quast, CheckM)

## Estructura del proyecto

```
nextClamydia/
├── main.nf              # Pipeline principal
├── nextflow.config      # Configuración
├── modules/             # Módulos del pipeline
│   ├── qc_raw.nf
│   ├── trimming.nf
│   ├── assembly.nf
│   └── assembly_qc.nf
├── environment.yml      # Entorno Conda
└── README.md
```

## Requisitos

- Nextflow >= 22.10.0
- Conda o Singularity
- Java 11+

## Uso

### Con Conda

```bash
nextflow run . -profile conda
```

### Con Singularity

```bash
nextflow run . -profile singularity
```

## Configuración

Editar `nextflow.config` para ajustar:
- Número de procesos
- Memoria asignada
- Rutas de entrada/salida
