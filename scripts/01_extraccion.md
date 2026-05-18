01 - Extracción de datos
================
BI Project 1
2026-05-17

## Objetivo

Extraer los datos del archivo Excel `data/raw/Appol+Datos.xlsx` y
exportarlos como archivos CSV en `data/processed/`.

## Cargar librerías

``` r
library(readxl)
```

## Leer hoja “Tabla Datos”

La hoja contiene un encabezado en la primera fila (“Appol Datos”)
seguido de filas vacías. Los nombres de columna reales están en la fila
4.

``` r
datos <- read_excel(
  path = "data/raw/Appol+Datos.xlsx",
  sheet = "Tabla Datos",
  skip = 4,
  col_names = c("Periodo", "Tipo_Producto", "Region", "Ingresos", "Gastos")
)

cat("Dimensiones de Tabla Datos:", nrow(datos), "filas x", ncol(datos), "columnas\n")
```

    ## Dimensiones de Tabla Datos: 4704 filas x 5 columnas

``` r
head(datos)
```

    ## # A tibble: 6 × 5
    ##   Periodo Tipo_Producto Region              Ingresos  Gastos
    ##   <chr>   <chr>         <chr>                  <dbl>   <dbl>
    ## 1 Q1 2025 Accesorios    AGO - África/Angola   66320.  56708.
    ## 2 Q1 2025 Aplicaciones  AGO - África/Angola  122357.  77040.
    ## 3 Q1 2025 Celulares     AGO - África/Angola  265279. 215226.
    ## 4 Q1 2025 Musica        AGO - África/Angola  130447.  86965.
    ## 5 Q1 2025 PC            AGO - África/Angola  394602. 326567.
    ## 6 Q1 2025 Tablets       AGO - África/Angola   81152.  69218.

## Leer hoja “Tabla Productos”

``` r
productos <- read_excel(
  path = "data/raw/Appol+Datos.xlsx",
  sheet = "Tabla Productos"
)

cat("Dimensiones de Tabla Productos:", nrow(productos), "filas x", ncol(productos), "columnas\n")
```

    ## Dimensiones de Tabla Productos: 7 filas x 2 columnas

``` r
productos
```

    ## # A tibble: 7 × 2
    ##   `Tipo Producto` `Categoria Producto`
    ##   <chr>           <chr>               
    ## 1 Musica          Digital             
    ## 2 TV              Digital             
    ## 3 Aplicaciones    Digital             
    ## 4 PC              Dispositivos        
    ## 5 Celulares       Dispositivos        
    ## 6 Tablets         Dispositivos        
    ## 7 Accesorios      Dispositivos

## Breve descripción de los datos

``` r
str(datos)
```

    ## tibble [4,704 × 5] (S3: tbl_df/tbl/data.frame)
    ##  $ Periodo      : chr [1:4704] "Q1 2025" "Q1 2025" "Q1 2025" "Q1 2025" ...
    ##  $ Tipo_Producto: chr [1:4704] "Accesorios" "Aplicaciones" "Celulares" "Musica" ...
    ##  $ Region       : chr [1:4704] "AGO - África/Angola" "AGO - África/Angola" "AGO - África/Angola" "AGO - África/Angola" ...
    ##  $ Ingresos     : num [1:4704] 66320 122357 265279 130447 394602 ...
    ##  $ Gastos       : num [1:4704] 56708 77040 215226 86965 326567 ...

``` r
str(productos)
```

    ## tibble [7 × 2] (S3: tbl_df/tbl/data.frame)
    ##  $ Tipo Producto     : chr [1:7] "Musica" "TV" "Aplicaciones" "PC" ...
    ##  $ Categoria Producto: chr [1:7] "Digital" "Digital" "Digital" "Dispositivos" ...

## Exportar a CSV

``` r
write.csv(datos, file = "data/processed/datos.csv", row.names = FALSE)
write.csv(productos, file = "data/processed/productos.csv", row.names = FALSE)

cat("Archivos exportados exitosamente:\n")
```

    ## Archivos exportados exitosamente:

``` r
cat("- data/processed/datos.csv\n")
```

    ## - data/processed/datos.csv

``` r
cat("- data/processed/productos.csv\n")
```

    ## - data/processed/productos.csv
