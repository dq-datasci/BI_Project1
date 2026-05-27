# BI Project 1

Proyecto de Inteligencia de Negocios (BI) utilizando R.
El propósito principal de este repositorio es unificar, procesar y analizar información de ventas, ingresos y gastos provenientes de múltiples regiones (América, Asia, Europa, Oceanía).

## Estructura Principal
- `data/`: Contiene los datos crudos y procesados (`datos_unificado.csv`).
- `scripts/`: Código R para tareas automatizadas de limpieza, transformación y modelos de correlación.
- `reports/`:
  - Informes automatizados en RMarkdown (`11_Informe_ingresos_gastos.Rmd`).
  - **Dashboard de Shiny (`dashboard/app.R`)**: Aplicación interactiva estructurada en pestañas para explorar datos de ventas y gastos dinámicamente filtrados por producto, continente y análisis de superación de metas globales.

## Requisitos
El entorno está gestionado con `renv`. Para inicializarlo, basta con correr:
```r
renv::restore()
```

## Ejecución
Para visualizar el Dashboard Interactivo de Shiny:
```r
shiny::runApp('reports/dashboard')
```
