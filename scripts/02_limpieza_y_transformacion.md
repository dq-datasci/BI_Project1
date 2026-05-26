02 - Limpieza y Transformación
================
BI Project 1
2026-05-26

## Objetivo

Limpieza y transformación de los datos extraídos en el script anterior.
Esto incluye:

## Objetivos secundarios

Unificar los archivos CSV `datos.csv` y `productos.csv` mediante la
función `merge()`, exportar el resultado como un único CSV y verificar
la consistencia de la cantidad de registros.

## Cargar librerías

## Leer datos

``` r
datos <- read.csv("data/processed/datos.csv", stringsAsFactors = FALSE)
productos <- read.csv("data/processed/productos.csv", stringsAsFactors = FALSE)

cat("Dimensiones de datos.csv:", nrow(datos), "filas x", ncol(datos), "columnas\n")
```

    ## Dimensiones de datos.csv: 4704 filas x 5 columnas

``` r
cat("Dimensiones de productos.csv:", nrow(productos), "filas x", ncol(productos), "columnas\n")
```

    ## Dimensiones de productos.csv: 7 filas x 2 columnas

## Unir tablas mediante merge

La columna común es `Tipo_Producto` (en `datos`) y `Tipo.Producto` (en
`productos`, nombre transformado automáticamente por R al leer CSV con
espacios).  
Se usa un `merge` de tipo `left` para conservar todos los registros de
`datos`.

``` r
# Renombrar columna en productos para que coincida exactamente con datos
colnames(productos)[colnames(productos) == "Tipo.Producto"] <- "Tipo_Producto"

datos_unificado <- merge(
  x = datos,
  y = productos,
  by = "Tipo_Producto",
  all.x = TRUE
)

cat("Dimensiones del dataset unificado:", nrow(datos_unificado), "filas x", ncol(datos_unificado), "columnas\n")
```

    ## Dimensiones del dataset unificado: 4704 filas x 6 columnas

``` r
cat("Columnas:", paste(colnames(datos_unificado), collapse = ", "), "\n")
```

    ## Columnas: Tipo_Producto, Periodo, Region, Ingresos, Gastos, Categoria.Producto

## Separación de columnas Region y Periodo

Para facilitar la generación de reportes detallados y agrupaciones por
zona geográfica o período temporal, separamos: \* **`Periodo`** en
`Trimestre` y `Anio`. \* **`Region`** en `Codigo_Pais`, `Continente` y
`Pais`.

``` r
# 1. Separar columna Periodo en Trimestre y Anio
datos_unificado$Trimestre <- sub("(Q[1-4]).*", "\\1", datos_unificado$Periodo)
datos_unificado$Anio      <- sub(".*([0-9]{4})", "\\1", datos_unificado$Periodo)

# 2. Separar columna Region en Codigo_Pais, Continente y Pais
datos_unificado$Codigo_Pais <- sub(" - .*", "", datos_unificado$Region)
datos_unificado$Continente  <- sub("^.* - ([^/]+)/.*$", "\\1", datos_unificado$Region)
datos_unificado$Pais        <- sub("^.*/", "", datos_unificado$Region)

cat("Nuevas dimensiones tras transformaciones:", nrow(datos_unificado), "filas x", ncol(datos_unificado), "columnas\n")
```

    ## Nuevas dimensiones tras transformaciones: 4704 filas x 11 columnas

``` r
cat("Columnas actuales:\n", paste(colnames(datos_unificado), collapse = ", "), "\n")
```

    ## Columnas actuales:
    ##  Tipo_Producto, Periodo, Region, Ingresos, Gastos, Categoria.Producto, Trimestre, Anio, Codigo_Pais, Continente, Pais

## Verificación de consistencia

### 1. Cantidad de registros

``` r
cat("Registros en datos.csv:", nrow(datos), "\n")
```

    ## Registros en datos.csv: 4704

``` r
cat("Registros en productos.csv:", nrow(productos), "\n")
```

    ## Registros en productos.csv: 7

``` r
cat("Registros en datos_unificado:", nrow(datos_unificado), "\n")
```

    ## Registros en datos_unificado: 4704

``` r
if (nrow(datos_unificado) == nrow(datos)) {
  cat("✓ CONSISTENCIA: El merge preservó todos los", nrow(datos), "registros de datos.csv\n")
} else {
  cat("✗ INCONSISTENCIA: Se esperaban", nrow(datos), "registros pero se obtuvieron", nrow(datos_unificado), "\n")
}
```

    ## ✓ CONSISTENCIA: El merge preservó todos los 4704 registros de datos.csv

### 2. Verificar que no haya valores NA en la columna `Categoria.Producto`

``` r
na_count <- sum(is.na(datos_unificado$Categoria.Producto))
if (na_count == 0) {
  cat("✓ Todos los", nrow(datos_unificado), "registros tienen una categoría de producto asignada\n")
} else {
  cat("✗ Se encontraron", na_count, "registros sin categoría de producto\n")
}
```

    ## ✓ Todos los 4704 registros tienen una categoría de producto asignada

### 3. Distribución de categorías

``` r
cat("Distribución por Categoria.Producto:\n")
```

    ## Distribución por Categoria.Producto:

``` r
print(table(datos_unificado$Categoria.Producto))
```

    ## 
    ##      Digital Dispositivos 
    ##         2016         2688

### 4. Vista previa del dataset unificado

``` r
cat("Primeras 6 filas del dataset unificado:\n")
```

    ## Primeras 6 filas del dataset unificado:

``` r
head(datos_unificado)
```

    ##   Tipo_Producto Periodo               Region   Ingresos      Gastos
    ## 1    Accesorios Q1 2025  AGO - África/Angola   66319.70   56708.153
    ## 2    Accesorios Q4 2027 IDN - Asia/Indonesia  538382.38  469312.065
    ## 3    Accesorios Q3 2027 NOR - Europa/Noruega   10368.11    9175.043
    ## 4    Accesorios Q4 2027     CHN - Asia/China 1806111.46 1600101.874
    ## 5    Accesorios Q3 2027 FRA - Europa/Francia  167555.28  164703.274
    ## 6    Accesorios Q2 2027   KEN - África/Kenia   94899.46   88929.975
    ##   Categoria.Producto Trimestre Anio Codigo_Pais Continente      Pais
    ## 1       Dispositivos        Q1 2025         AGO     África    Angola
    ## 2       Dispositivos        Q4 2027         IDN       Asia Indonesia
    ## 3       Dispositivos        Q3 2027         NOR     Europa   Noruega
    ## 4       Dispositivos        Q4 2027         CHN       Asia     China
    ## 5       Dispositivos        Q3 2027         FRA     Europa   Francia
    ## 6       Dispositivos        Q2 2027         KEN     África     Kenia

``` r
cat("\nÚltimas 6 filas del dataset unificado:\n")
```

    ## 
    ## Últimas 6 filas del dataset unificado:

``` r
tail(datos_unificado)
```

    ##      Tipo_Producto Periodo                        Region   Ingresos    Gastos
    ## 4699            TV Q3 2025      GBR - Europa/Reino Unido  89433.135 55312.927
    ## 4700            TV Q2 2025 KOR - Asia/República de Corea  89311.286 59044.683
    ## 4701            TV Q1 2025           SWE - Europa/Suecia  13235.129  7480.725
    ## 4702            TV Q2 2025         ECU - América/Ecuador  27384.945 16097.585
    ## 4703            TV Q1 2025               IRN - Asia/Irán 119768.863 65328.471
    ## 4704            TV Q4 2027   NZL - Oceanía/Nueva Zelanda   6571.492  4343.310
    ##      Categoria.Producto Trimestre Anio Codigo_Pais Continente
    ## 4699            Digital        Q3 2025         GBR     Europa
    ## 4700            Digital        Q2 2025         KOR       Asia
    ## 4701            Digital        Q1 2025         SWE     Europa
    ## 4702            Digital        Q2 2025         ECU    América
    ## 4703            Digital        Q1 2025         IRN       Asia
    ## 4704            Digital        Q4 2027         NZL    Oceanía
    ##                    Pais
    ## 4699        Reino Unido
    ## 4700 República de Corea
    ## 4701             Suecia
    ## 4702            Ecuador
    ## 4703               Irán
    ## 4704      Nueva Zelanda

### 5. Estructura del dataset

``` r
str(datos_unificado)
```

    ## 'data.frame':    4704 obs. of  11 variables:
    ##  $ Tipo_Producto     : chr  "Accesorios" "Accesorios" "Accesorios" "Accesorios" ...
    ##  $ Periodo           : chr  "Q1 2025" "Q4 2027" "Q3 2027" "Q4 2027" ...
    ##  $ Region            : chr  "AGO - África/Angola" "IDN - Asia/Indonesia" "NOR - Europa/Noruega" "CHN - Asia/China" ...
    ##  $ Ingresos          : num  66320 538382 10368 1806111 167555 ...
    ##  $ Gastos            : num  56708 469312 9175 1600102 164703 ...
    ##  $ Categoria.Producto: chr  "Dispositivos" "Dispositivos" "Dispositivos" "Dispositivos" ...
    ##  $ Trimestre         : chr  "Q1" "Q4" "Q3" "Q4" ...
    ##  $ Anio              : chr  "2025" "2027" "2027" "2027" ...
    ##  $ Codigo_Pais       : chr  "AGO" "IDN" "NOR" "CHN" ...
    ##  $ Continente        : chr  "África" "Asia" "Europa" "Asia" ...
    ##  $ Pais              : chr  "Angola" "Indonesia" "Noruega" "China" ...

## Exportar resultado

``` r
write.csv(datos_unificado, file = "data/processed/datos_unificado.csv", row.names = FALSE)

cat("Archivo exportado exitosamente:\n")
```

    ## Archivo exportado exitosamente:

``` r
cat("- data/processed/datos_unificado.csv\n")
```

    ## - data/processed/datos_unificado.csv
