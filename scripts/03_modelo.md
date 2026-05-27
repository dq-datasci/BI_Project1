03 - Análisis Exploratorio de Datos (EDA)
================
BI Project 1
2026-05-26

## Objetivo

Realizar un análisis exploratorio de datos (EDA) sobre el dataset
unificado `datos_unificado.csv` para comprender la estructura,
distribuciones, relaciones y patrones subyacentes en los datos de la
empresa.

## Cargar librerías

## Leer datos

``` r
datos <- read.csv("data/processed/datos_unificado.csv", stringsAsFactors = FALSE)

cat("Dimensiones del dataset:", nrow(datos), "filas x", ncol(datos), "columnas\n")
```

    ## Dimensiones del dataset: 4704 filas x 11 columnas

``` r
cat("Columnas:", paste(colnames(datos), collapse = ", "), "\n")
```

    ## Columnas: Tipo_Producto, Periodo, Region, Ingresos, Gastos, Categoria.Producto, Trimestre, Anio, Codigo_Pais, Continente, Pais

## 1. Vista General del Dataset

``` r
cat("=== Primeras 6 filas ===\n")
```

    ## === Primeras 6 filas ===

``` r
head(datos)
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
cat("\n=== Últimas 6 filas ===\n")
```

    ## 
    ## === Últimas 6 filas ===

``` r
tail(datos)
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

``` r
cat("\n=== Estructura del dataset ===\n")
```

    ## 
    ## === Estructura del dataset ===

``` r
str(datos)
```

    ## 'data.frame':    4704 obs. of  11 variables:
    ##  $ Tipo_Producto     : chr  "Accesorios" "Accesorios" "Accesorios" "Accesorios" ...
    ##  $ Periodo           : chr  "Q1 2025" "Q4 2027" "Q3 2027" "Q4 2027" ...
    ##  $ Region            : chr  "AGO - África/Angola" "IDN - Asia/Indonesia" "NOR - Europa/Noruega" "CHN - Asia/China" ...
    ##  $ Ingresos          : num  66320 538382 10368 1806111 167555 ...
    ##  $ Gastos            : num  56708 469312 9175 1600102 164703 ...
    ##  $ Categoria.Producto: chr  "Dispositivos" "Dispositivos" "Dispositivos" "Dispositivos" ...
    ##  $ Trimestre         : chr  "Q1" "Q4" "Q3" "Q4" ...
    ##  $ Anio              : int  2025 2027 2027 2027 2027 2027 2027 2025 2027 2027 ...
    ##  $ Codigo_Pais       : chr  "AGO" "IDN" "NOR" "CHN" ...
    ##  $ Continente        : chr  "África" "Asia" "Europa" "Asia" ...
    ##  $ Pais              : chr  "Angola" "Indonesia" "Noruega" "China" ...

``` r
cat("\n=== Resumen estadístico ===\n")
```

    ## 
    ## === Resumen estadístico ===

``` r
summary(datos)
```

    ##  Tipo_Producto        Periodo             Region             Ingresos       
    ##  Length:4704        Length:4704        Length:4704        Min.   :    6572  
    ##  Class :character   Class :character   Class :character   1st Qu.:   57201  
    ##  Mode  :character   Mode  :character   Mode  :character   Median :  150751  
    ##                                                           Mean   :  715016  
    ##                                                           3rd Qu.:  438862  
    ##                                                           Max.   :31087544  
    ##      Gastos         Categoria.Producto  Trimestre              Anio     
    ##  Min.   :    3766   Length:4704        Length:4704        Min.   :2025  
    ##  1st Qu.:   42041   Class :character   Class :character   1st Qu.:2025  
    ##  Median :  111326   Mode  :character   Mode  :character   Median :2026  
    ##  Mean   :  572348                                         Mean   :2026  
    ##  3rd Qu.:  346960                                         3rd Qu.:2027  
    ##  Max.   :25015926                                         Max.   :2027  
    ##  Codigo_Pais         Continente            Pais          
    ##  Length:4704        Length:4704        Length:4704       
    ##  Class :character   Class :character   Class :character  
    ##  Mode  :character   Mode  :character   Mode  :character  
    ##                                                          
    ##                                                          
    ## 

## 2. Calidad de Datos

### 2.1 Valores faltantes

``` r
cat("Valores faltantes por columna:\n")
```

    ## Valores faltantes por columna:

``` r
na_count <- sapply(datos, function(x) sum(is.na(x)))
print(na_count)
```

    ##      Tipo_Producto            Periodo             Region           Ingresos 
    ##                  0                  0                  0                  0 
    ##             Gastos Categoria.Producto          Trimestre               Anio 
    ##                  0                  0                  0                  0 
    ##        Codigo_Pais         Continente               Pais 
    ##                  0                  0                  0

``` r
total_na <- sum(na_count)
cat("\nTotal de valores faltantes:", total_na, "\n")
```

    ## 
    ## Total de valores faltantes: 0

### 2.2 Tipos de datos y conversiones necesarias

``` r
cat("Tipos de datos actuales:\n")
```

    ## Tipos de datos actuales:

``` r
print(sapply(datos, class))
```

    ##      Tipo_Producto            Periodo             Region           Ingresos 
    ##        "character"        "character"        "character"          "numeric" 
    ##             Gastos Categoria.Producto          Trimestre               Anio 
    ##          "numeric"        "character"        "character"          "integer" 
    ##        Codigo_Pais         Continente               Pais 
    ##        "character"        "character"        "character"

``` r
# El Periodo está en formato "Q1 2025" - se puede extraer trimestre y año
# Las columnas numéricas deben ser numéricas
cat("\nVerificando tipo de Ingresos:", class(datos$Ingresos), "\n")
```

    ## 
    ## Verificando tipo de Ingresos: numeric

``` r
cat("Verificando tipo de Gastos:", class(datos$Gastos), "\n")
```

    ## Verificando tipo de Gastos: numeric

## 3. Análisis Univariado

### 3.1 Variables categóricas

#### Tipo de Producto

``` r
cat("=== Distribución de Tipo_Producto ===\n")
```

    ## === Distribución de Tipo_Producto ===

``` r
tipo_table <- table(datos$Tipo_Producto)
print(tipo_table)
```

    ## 
    ##   Accesorios Aplicaciones    Celulares       Musica           PC      Tablets 
    ##          672          672          672          672          672          672 
    ##           TV 
    ##          672

``` r
cat("\nProporciones:\n")
```

    ## 
    ## Proporciones:

``` r
print(prop.table(tipo_table) * 100)
```

    ## 
    ##   Accesorios Aplicaciones    Celulares       Musica           PC      Tablets 
    ##     14.28571     14.28571     14.28571     14.28571     14.28571     14.28571 
    ##           TV 
    ##     14.28571

``` r
cat("\nTotal de tipos de producto:", length(tipo_table), "\n")
```

    ## 
    ## Total de tipos de producto: 7

#### Gestión / Año

``` r
cat("=== Distribución de Gestión / Año ===\n")
```

    ## === Distribución de Gestión / Año ===

``` r
anio_table <- table(datos$Anio)
print(anio_table)
```

    ## 
    ## 2025 2026 2027 
    ## 1568 1568 1568

``` r
cat("\nProporciones:\n")
```

    ## 
    ## Proporciones:

``` r
print(prop.table(anio_table) * 100)
```

    ## 
    ##     2025     2026     2027 
    ## 33.33333 33.33333 33.33333

``` r
cat("\nTotal de gestiones:", length(anio_table), "\n")
```

    ## 
    ## Total de gestiones: 3

#### Continente

``` r
cat("=== Distribución de Continente ===\n")
```

    ## === Distribución de Continente ===

``` r
continente_table <- table(datos$Continente)
print(continente_table[order(continente_table, decreasing = TRUE)])
```

    ## 
    ##  Europa América    Asia  África Oceanía 
    ##    1596    1092    1092     756     168

``` r
cat("\nProporciones por Continente:\n")
```

    ## 
    ## Proporciones por Continente:

``` r
print(prop.table(continente_table) * 100)
```

    ## 
    ##    África   América      Asia    Europa   Oceanía 
    ## 16.071429 23.214286 23.214286 33.928571  3.571429

``` r
cat("\nTotal de continentes:", length(continente_table), "\n")
```

    ## 
    ## Total de continentes: 5

#### Categoría de Producto

``` r
cat("=== Distribución de Categoria.Producto ===\n")
```

    ## === Distribución de Categoria.Producto ===

``` r
categoria_table <- table(datos$Categoria.Producto)
print(categoria_table)
```

    ## 
    ##      Digital Dispositivos 
    ##         2016         2688

``` r
cat("\nProporciones:\n")
```

    ## 
    ## Proporciones:

``` r
print(prop.table(categoria_table) * 100)
```

    ## 
    ##      Digital Dispositivos 
    ##     42.85714     57.14286

### 3.2 Variables numéricas

#### Ingresos

``` r
cat("=== Estadísticas de Ingresos ===\n")
```

    ## === Estadísticas de Ingresos ===

``` r
cat("Mínimo:", min(datos$Ingresos), "\n")
```

    ## Mínimo: 6571.492

``` r
cat("Máximo:", max(datos$Ingresos), "\n")
```

    ## Máximo: 31087545

``` r
cat("Media:", mean(datos$Ingresos), "\n")
```

    ## Media: 715015.8

``` r
cat("Mediana:", median(datos$Ingresos), "\n")
```

    ## Mediana: 150751.3

``` r
cat("Desviación estándar:", sd(datos$Ingresos), "\n")
```

    ## Desviación estándar: 2133173

``` r
cat("Rango intercuartílico (IQR):", IQR(datos$Ingresos), "\n")
```

    ## Rango intercuartílico (IQR): 381661.6

``` r
cat("\nCuartiles:\n")
```

    ## 
    ## Cuartiles:

``` r
print(quantile(datos$Ingresos, probs = c(0, 0.25, 0.5, 0.75, 1)))
```

    ##           0%          25%          50%          75%         100% 
    ##     6571.492    57200.740   150751.335   438862.329 31087544.501

``` r
cat("\nAsimetría (skewness):\n")
```

    ## 
    ## Asimetría (skewness):

``` r
# Coeficiente de asimetría de Pearson
skewness <- 3 * (mean(datos$Ingresos) - median(datos$Ingresos)) / sd(datos$Ingresos)
cat("Coeficiente de asimetría:", skewness, "\n")
```

    ## Coeficiente de asimetría: 0.7935566

``` r
if (abs(skewness) < 0.5) {
  cat("→ Distribución aproximadamente simétrica\n")
} else if (skewness > 0) {
  cat("→ Distribución con asimetría positiva (sesgada a la derecha)\n")
} else {
  cat("→ Distribución con asimetría negativa (sesgada a la izquierda)\n")
}
```

    ## → Distribución con asimetría positiva (sesgada a la derecha)

#### Gastos

``` r
cat("=== Estadísticas de Gastos ===\n")
```

    ## === Estadísticas de Gastos ===

``` r
cat("Mínimo:", min(datos$Gastos), "\n")
```

    ## Mínimo: 3765.6

``` r
cat("Máximo:", max(datos$Gastos), "\n")
```

    ## Máximo: 25015926

``` r
cat("Media:", mean(datos$Gastos), "\n")
```

    ## Media: 572347.9

``` r
cat("Mediana:", median(datos$Gastos), "\n")
```

    ## Mediana: 111326

``` r
cat("Desviación estándar:", sd(datos$Gastos), "\n")
```

    ## Desviación estándar: 1777783

``` r
cat("Rango intercuartílico (IQR):", IQR(datos$Gastos), "\n")
```

    ## Rango intercuartílico (IQR): 304919.4

``` r
cat("\nCuartiles:\n")
```

    ## 
    ## Cuartiles:

``` r
print(quantile(datos$Gastos, probs = c(0, 0.25, 0.5, 0.75, 1)))
```

    ##          0%         25%         50%         75%        100% 
    ##     3765.60    42040.92   111326.05   346960.31 25015926.08

``` r
cat("\nAsimetría (skewness):\n")
```

    ## 
    ## Asimetría (skewness):

``` r
skewness_gastos <- 3 * (mean(datos$Gastos) - median(datos$Gastos)) / sd(datos$Gastos)
cat("Coeficiente de asimetría:", skewness_gastos, "\n")
```

    ## Coeficiente de asimetría: 0.777972

``` r
if (abs(skewness_gastos) < 0.5) {
  cat("→ Distribución aproximadamente simétrica\n")
} else if (skewness_gastos > 0) {
  cat("→ Distribución con asimetría positiva (sesgada a la derecha)\n")
} else {
  cat("→ Distribución con asimetría negativa (sesgada a la izquierda)\n")
}
```

    ## → Distribución con asimetría positiva (sesgada a la derecha)

### 3.3 Valores atípicos (outliers) mediante IQR

``` r
cat("=== Detección de outliers en Ingresos ===\n")
```

    ## === Detección de outliers en Ingresos ===

``` r
Q1_ing <- quantile(datos$Ingresos, 0.25)
Q3_ing <- quantile(datos$Ingresos, 0.75)
IQR_ing <- Q3_ing - Q1_ing
lim_inf_ing <- Q1_ing - 1.5 * IQR_ing
lim_sup_ing <- Q3_ing + 1.5 * IQR_ing

outliers_ing <- datos$Ingresos[datos$Ingresos < lim_inf_ing | datos$Ingresos > lim_sup_ing]
cat("Límite inferior:", lim_inf_ing, "\n")
```

    ## Límite inferior: -515291.6

``` r
cat("Límite superior:", lim_sup_ing, "\n")
```

    ## Límite superior: 1011355

``` r
cat("Cantidad de outliers en Ingresos:", length(outliers_ing), "\n")
```

    ## Cantidad de outliers en Ingresos: 616

``` r
cat("Porcentaje de outliers:", round(length(outliers_ing) / nrow(datos) * 100, 2), "%\n")
```

    ## Porcentaje de outliers: 13.1 %

``` r
cat("\n=== Detección de outliers en Gastos ===\n")
```

    ## 
    ## === Detección de outliers en Gastos ===

``` r
Q1_gas <- quantile(datos$Gastos, 0.25)
Q3_gas <- quantile(datos$Gastos, 0.75)
IQR_gas <- Q3_gas - Q1_gas
lim_inf_gas <- Q1_gas - 1.5 * IQR_gas
lim_sup_gas <- Q3_gas + 1.5 * IQR_gas

outliers_gas <- datos$Gastos[datos$Gastos < lim_inf_gas | datos$Gastos > lim_sup_gas]
cat("Límite inferior:", lim_inf_gas, "\n")
```

    ## Límite inferior: -415338.2

``` r
cat("Límite superior:", lim_sup_gas, "\n")
```

    ## Límite superior: 804339.4

``` r
cat("Cantidad de outliers en Gastos:", length(outliers_gas), "\n")
```

    ## Cantidad de outliers en Gastos: 628

``` r
cat("Porcentaje de outliers:", round(length(outliers_gas) / nrow(datos) * 100, 2), "%\n")
```

    ## Porcentaje de outliers: 13.35 %

## 4. Análisis Bivariado

### 4.1 Relación entre Ingresos y Gastos

``` r
cat("=== Correlación entre Ingresos y Gastos ===\n")
```

    ## === Correlación entre Ingresos y Gastos ===

``` r
cor_ing_gas <- cor(datos$Ingresos, datos$Gastos)
cat("Coeficiente de correlación de Pearson:", cor_ing_gas, "\n")
```

    ## Coeficiente de correlación de Pearson: 0.9933949

``` r
if (abs(cor_ing_gas) > 0.8) {
  cat("→ Correlación muy fuerte\n")
} else if (abs(cor_ing_gas) > 0.6) {
  cat("→ Correlación fuerte\n")
} else if (abs(cor_ing_gas) > 0.4) {
  cat("→ Correlación moderada\n")
} else if (abs(cor_ing_gas) > 0.2) {
  cat("→ Correlación débil\n")
} else {
  cat("→ Correlación muy débil o inexistente\n")
}
```

    ## → Correlación muy fuerte

``` r
cat("\nMargen bruto promedio (Ingresos - Gastos):", mean(datos$Ingresos - datos$Gastos), "\n")
```

    ## 
    ## Margen bruto promedio (Ingresos - Gastos): 142667.8

``` r
cat("Rentabilidad promedio (Gastos/Ingresos):", mean(datos$Gastos / datos$Ingresos) * 100, "%\n")
```

    ## Rentabilidad promedio (Gastos/Ingresos): 76.76164 %

#### Interpretación del Negocio:

Una correlación casi perfecta (0.993) representa una **asociación lineal
positiva muy fuerte**. Desde el punto de vista del negocio, esto
implica:

1.  **Dependencia Operativa Estrecha (Estructura de Costes Variables)**:
    Los gastos se incrementan casi de forma idéntica al aumento de los
    ingresos. Esto sugiere que el modelo de negocio tiene una estructura
    de costes predominantemente variable (por ejemplo, costes de
    adquisición de productos, logística, etc.). A mayor volumen de
    ventas, se incurre de inmediato en mayores gastos proporcionales
    para dar soporte a esa demanda.
2.  **Margen de Contribución Estable**: Dado que la relación es estrecha
    y lineal, el margen bruto (diferencia entre Ingresos y Gastos)
    mantiene un comportamiento predecible, con una rentabilidad promedio
    constante en torno al 76.7% en gastos respecto a ingresos (23.3% de
    margen operativo).
3.  **Falta de Economías de Escala**: Una correlación tan cercana a 1.0
    revela que el coste unitario no disminuye al aumentar el volumen. En
    un negocio altamente escalable (como software puro), los ingresos
    crecerían exponencialmente mientras los costes se estabilizan. Dado
    que una gran fracción del catálogo son *Dispositivos* físicos, esto
    explica la fuerte linealidad en los costos.

### 4.2 Ingresos por Tipo de Producto

``` r
cat("=== Ingresos por Tipo de Producto ===\n")
```

    ## === Ingresos por Tipo de Producto ===

``` r
ingresos_tipo <- aggregate(Ingresos ~ Tipo_Producto, data = datos, FUN = mean)
colnames(ingresos_tipo)[2] <- "Ingreso_Promedio"
ingresos_tipo <- ingresos_tipo[order(ingresos_tipo$Ingreso_Promedio, decreasing = TRUE), ]
print(ingresos_tipo)
```

    ##   Tipo_Producto Ingreso_Promedio
    ## 5            PC        1959777.2
    ## 3     Celulares        1156604.0
    ## 4        Musica         557017.2
    ## 2  Aplicaciones         461555.9
    ## 6       Tablets         397689.7
    ## 1    Accesorios         275399.3
    ## 7            TV         197067.2

``` r
cat("\n=== Ingresos totales por Tipo de Producto ===\n")
```

    ## 
    ## === Ingresos totales por Tipo de Producto ===

``` r
ingresos_tipo_total <- aggregate(Ingresos ~ Tipo_Producto, data = datos, FUN = sum)
colnames(ingresos_tipo_total)[2] <- "Ingreso_Total"
ingresos_tipo_total <- ingresos_tipo_total[order(ingresos_tipo_total$Ingreso_Total, decreasing = TRUE), ]
print(ingresos_tipo_total)
```

    ##   Tipo_Producto Ingreso_Total
    ## 5            PC    1316970268
    ## 3     Celulares     777237855
    ## 4        Musica     374315575
    ## 2  Aplicaciones     310165564
    ## 6       Tablets     267247449
    ## 1    Accesorios     185068353
    ## 7            TV     132429143

``` r
cat("\n=== Cantidad de registros por Tipo de Producto ===\n")
```

    ## 
    ## === Cantidad de registros por Tipo de Producto ===

``` r
registros_tipo <- aggregate(Ingresos ~ Tipo_Producto, data = datos, FUN = length)
colnames(registros_tipo)[2] <- "Cantidad"
registros_tipo <- registros_tipo[order(registros_tipo$Cantidad, decreasing = TRUE), ]
print(registros_tipo)
```

    ##   Tipo_Producto Cantidad
    ## 1    Accesorios      672
    ## 2  Aplicaciones      672
    ## 3     Celulares      672
    ## 4        Musica      672
    ## 5            PC      672
    ## 6       Tablets      672
    ## 7            TV      672

### 4.3 Gastos por Tipo de Producto

``` r
cat("=== Gastos promedio por Tipo de Producto ===\n")
```

    ## === Gastos promedio por Tipo de Producto ===

``` r
gastos_tipo <- aggregate(Gastos ~ Tipo_Producto, data = datos, FUN = mean)
colnames(gastos_tipo)[2] <- "Gasto_Promedio"
gastos_tipo <- gastos_tipo[order(gastos_tipo$Gasto_Promedio, decreasing = TRUE), ]
print(gastos_tipo)
```

    ##   Tipo_Producto Gasto_Promedio
    ## 5            PC      1688664.7
    ## 3     Celulares       996535.6
    ## 6       Tablets       341341.2
    ## 4        Musica       339495.8
    ## 2  Aplicaciones       283041.6
    ## 1    Accesorios       235885.2
    ## 7            TV       121471.4

``` r
cat("\n=== Gastos totales por Tipo de Producto ===\n")
```

    ## 
    ## === Gastos totales por Tipo de Producto ===

``` r
gastos_tipo_total <- aggregate(Gastos ~ Tipo_Producto, data = datos, FUN = sum)
colnames(gastos_tipo_total)[2] <- "Gasto_Total"
gastos_tipo_total <- gastos_tipo_total[order(gastos_tipo_total$Gasto_Total, decreasing = TRUE), ]
print(gastos_tipo_total)
```

    ##   Tipo_Producto Gasto_Total
    ## 5            PC  1134782699
    ## 3     Celulares   669671936
    ## 6       Tablets   229381294
    ## 4        Musica   228141172
    ## 2  Aplicaciones   190203973
    ## 1    Accesorios   158514872
    ## 7            TV    81628761

### 4.4 Rentabilidad por Tipo de Producto

``` r
cat("=== Rentabilidad por Tipo de Producto (Margen Bruto Promedio) ===\n")
```

    ## === Rentabilidad por Tipo de Producto (Margen Bruto Promedio) ===

``` r
rentabilidad <- aggregate(cbind(Ingresos, Gastos) ~ Tipo_Producto, data = datos, FUN = mean)
rentabilidad$Margen_Promedio <- rentabilidad$Ingresos - rentabilidad$Gastos
rentabilidad$Ratio_Rentabilidad <- (rentabilidad$Margen_Promedio / rentabilidad$Ingresos) * 100
rentabilidad <- rentabilidad[order(rentabilidad$Margen_Promedio, decreasing = TRUE), ]
print(rentabilidad)
```

    ##   Tipo_Producto  Ingresos    Gastos Margen_Promedio Ratio_Rentabilidad
    ## 5            PC 1959777.2 1688664.7       271112.45           13.83384
    ## 4        Musica  557017.2  339495.8       217521.43           39.05111
    ## 2  Aplicaciones  461555.9  283041.6       178514.27           38.67663
    ## 3     Celulares 1156604.0  996535.6       160068.33           13.83951
    ## 7            TV  197067.2  121471.4        75595.81           38.36042
    ## 6       Tablets  397689.7  341341.2        56348.44           14.16895
    ## 1    Accesorios  275399.3  235885.2        39514.11           14.34793

### 4.5 Ingresos por Gestión (Año) y Trimestre

``` r
cat("=== Ingresos totales por Gestión / Año ===\n")
```

    ## === Ingresos totales por Gestión / Año ===

``` r
ingresos_anio <- aggregate(Ingresos ~ Anio, data = datos, FUN = sum)
colnames(ingresos_anio)[2] <- "Ingreso_Total"
ingresos_anio <- ingresos_anio[order(ingresos_anio$Anio), ]
print(ingresos_anio)
```

    ##   Anio Ingreso_Total
    ## 1 2025    1082736864
    ## 2 2026    1120553641
    ## 3 2027    1160143702

``` r
cat("\n=== Ingresos totales por Trimestre ===\n")
```

    ## 
    ## === Ingresos totales por Trimestre ===

``` r
ingresos_trimestre <- aggregate(Ingresos ~ Trimestre, data = datos, FUN = sum)
colnames(ingresos_trimestre)[2] <- "Ingreso_Total"
ingresos_trimestre <- ingresos_trimestre[order(ingresos_trimestre$Trimestre), ]
print(ingresos_trimestre)
```

    ##   Trimestre Ingreso_Total
    ## 1        Q1     829827681
    ## 2        Q2     835135228
    ## 3        Q3     865951589
    ## 4        Q4     832519709

``` r
cat("\n=== Tendencia Temporal Detallada (Trimestre y Año) ===\n")
```

    ## 
    ## === Tendencia Temporal Detallada (Trimestre y Año) ===

``` r
ingresos_detallado <- aggregate(Ingresos ~ Anio + Trimestre, data = datos, FUN = sum)
ingresos_detallado <- ingresos_detallado[order(ingresos_detallado$Anio, ingresos_detallado$Trimestre), ]
print(ingresos_detallado)
```

    ##    Anio Trimestre  Ingresos
    ## 1  2025        Q1 264135246
    ## 4  2025        Q2 272669806
    ## 7  2025        Q3 284148194
    ## 10 2025        Q4 261783618
    ## 2  2026        Q1 287788458
    ## 5  2026        Q2 279901170
    ## 8  2026        Q3 275226398
    ## 11 2026        Q4 277637615
    ## 3  2027        Q1 277903977
    ## 6  2027        Q2 282564252
    ## 9  2027        Q3 306576997
    ## 12 2027        Q4 293098476

### 4.6 Continente con mayores ingresos

``` r
cat("=== Ingresos totales por Continente ===\n")
```

    ## === Ingresos totales por Continente ===

``` r
ingresos_continente <- aggregate(Ingresos ~ Continente, data = datos, FUN = sum)
colnames(ingresos_continente)[2] <- "Ingreso_Total"
ingresos_continente <- ingresos_continente[order(ingresos_continente$Ingreso_Total, decreasing = TRUE), ]
print(ingresos_continente)
```

    ##   Continente Ingreso_Total
    ## 3       Asia    1377770900
    ## 2    América    1168102723
    ## 4     Europa     540191074
    ## 1     África     262189503
    ## 5    Oceanía      15180007

``` r
cat("\n=== Ingreso promedio por Continente ===\n")
```

    ## 
    ## === Ingreso promedio por Continente ===

``` r
ingresos_continente_prom <- aggregate(Ingresos ~ Continente, data = datos, FUN = mean)
colnames(ingresos_continente_prom)[2] <- "Ingreso_Promedio"
ingresos_continente_prom <- ingresos_continente_prom[order(ingresos_continente_prom$Ingreso_Promedio, decreasing = TRUE), ]
print(ingresos_continente_prom)
```

    ##   Continente Ingreso_Promedio
    ## 3       Asia       1261694.96
    ## 2    América       1069691.14
    ## 1     África        346811.51
    ## 4     Europa        338465.59
    ## 5    Oceanía         90357.19

### 4.7 Ingresos por Categoría de Producto

``` r
cat("=== Ingresos por Categoria.Producto ===\n")
```

    ## === Ingresos por Categoria.Producto ===

``` r
ingresos_categoria <- aggregate(Ingresos ~ Categoria.Producto, data = datos, FUN = mean)
colnames(ingresos_categoria)[2] <- "Ingreso_Promedio"
print(ingresos_categoria)
```

    ##   Categoria.Producto Ingreso_Promedio
    ## 1            Digital         405213.4
    ## 2       Dispositivos         947367.5

``` r
cat("\n=== Gastos por Categoria.Producto ===\n")
```

    ## 
    ## === Gastos por Categoria.Producto ===

``` r
gastos_categoria <- aggregate(Gastos ~ Categoria.Producto, data = datos, FUN = mean)
colnames(gastos_categoria)[2] <- "Gasto_Promedio"
print(gastos_categoria)
```

    ##   Categoria.Producto Gasto_Promedio
    ## 1            Digital       248002.9
    ## 2       Dispositivos       815606.7

``` r
cat("\n=== Cantidad de registros por Categoria.Producto ===\n")
```

    ## 
    ## === Cantidad de registros por Categoria.Producto ===

``` r
registros_categoria <- aggregate(Ingresos ~ Categoria.Producto, data = datos, FUN = length)
colnames(registros_categoria)[2] <- "Cantidad"
print(registros_categoria)
```

    ##   Categoria.Producto Cantidad
    ## 1            Digital     2016
    ## 2       Dispositivos     2688

## 5. Análisis de Segmentación

### 5.1 Ingresos por Tipo de Producto y Categoría

``` r
cat("=== Ingreso promedio por Tipo_Producto y Categoria.Producto ===\n")
```

    ## === Ingreso promedio por Tipo_Producto y Categoria.Producto ===

``` r
seg_1 <- aggregate(Ingresos ~ Tipo_Producto + Categoria.Producto, data = datos, FUN = mean)
colnames(seg_1)[3] <- "Ingreso_Promedio"
seg_1 <- seg_1[order(seg_1$Ingreso_Promedio, decreasing = TRUE), ]
print(seg_1)
```

    ##   Tipo_Producto Categoria.Producto Ingreso_Promedio
    ## 6            PC       Dispositivos        1959777.2
    ## 5     Celulares       Dispositivos        1156604.0
    ## 2        Musica            Digital         557017.2
    ## 1  Aplicaciones            Digital         461555.9
    ## 7       Tablets       Dispositivos         397689.7
    ## 4    Accesorios       Dispositivos         275399.3
    ## 3            TV            Digital         197067.2

### 5.2 Ingresos por Tipo de Producto y Gestión / Año

``` r
cat("=== Ingreso total por Tipo_Producto y Gestión / Año ===\n")
```

    ## === Ingreso total por Tipo_Producto y Gestión / Año ===

``` r
seg_2 <- aggregate(Ingresos ~ Tipo_Producto + Anio, data = datos, FUN = sum)
seg_2 <- seg_2[order(seg_2$Anio, seg_2$Tipo_Producto), ]
print(seg_2)
```

    ##    Tipo_Producto Anio  Ingresos
    ## 1     Accesorios 2025  60240803
    ## 2   Aplicaciones 2025  98720519
    ## 3      Celulares 2025 250602326
    ## 4         Musica 2025 121087251
    ## 5             PC 2025 423924421
    ## 6        Tablets 2025  85465113
    ## 7             TV 2025  42696429
    ## 8     Accesorios 2026  60966449
    ## 9   Aplicaciones 2026 104722953
    ## 10     Celulares 2026 256148372
    ## 11        Musica 2026 123198841
    ## 12            PC 2026 442055170
    ## 13       Tablets 2026  89938218
    ## 14            TV 2026  43523638
    ## 15    Accesorios 2027  63861100
    ## 16  Aplicaciones 2027 106722091
    ## 17     Celulares 2027 270487157
    ## 18        Musica 2027 130029482
    ## 19            PC 2027 450990677
    ## 20       Tablets 2027  91844118
    ## 21            TV 2027  46209076

``` r
# Mejor gestión para cada tipo de producto
cat("\n=== Mejor Gestión / Año (mayor ingreso) por Tipo_Producto ===\n")
```

    ## 
    ## === Mejor Gestión / Año (mayor ingreso) por Tipo_Producto ===

``` r
for (tipo in unique(datos$Tipo_Producto)) {
  sub <- subset(seg_2, Tipo_Producto == tipo)
  mejor <- sub[which.max(sub$Ingresos), ]
  cat(tipo, "→ Año/Gestión:", as.character(mejor$Anio), "con", round(mejor$Ingresos, 2), "\n")
}
```

    ## Accesorios → Año/Gestión: 2027 con 63861100 
    ## Aplicaciones → Año/Gestión: 2027 con 106722091 
    ## Celulares → Año/Gestión: 2027 con 270487157 
    ## Musica → Año/Gestión: 2027 con 130029482 
    ## PC → Año/Gestión: 2027 con 450990677 
    ## Tablets → Año/Gestión: 2027 con 91844118 
    ## TV → Año/Gestión: 2027 con 46209076

### 5.3 Distribución de Ingresos por Tipo de Producto y Continente

``` r
cat("=== Distribución de Ingreso Total por Tipo_Producto y Continente ===\n")
```

    ## === Distribución de Ingreso Total por Tipo_Producto y Continente ===

``` r
for (tipo in unique(datos$Tipo_Producto)) {
  sub <- subset(datos, Tipo_Producto == tipo)
  continente_agg <- aggregate(Ingresos ~ Continente, data = sub, FUN = sum)
  continente_agg <- continente_agg[order(continente_agg$Ingresos, decreasing = TRUE), ]
  cat("\n---", tipo, "---\n")
  for (i in 1:nrow(continente_agg)) {
    cat(i, ")", continente_agg$Continente[i], ":", round(continente_agg$Ingresos[i], 2), "\n")
  }
}
```

    ## 
    ## --- Accesorios ---
    ## 1 ) Asia : 75209022 
    ## 2 ) América : 64342816 
    ## 3 ) Europa : 29955005 
    ## 4 ) África : 14733908 
    ## 5 ) Oceanía : 827601.5 
    ## 
    ## --- Aplicaciones ---
    ## 1 ) Asia : 126461921 
    ## 2 ) América : 108310742 
    ## 3 ) Europa : 49530124 
    ## 4 ) África : 24481540 
    ## 5 ) Oceanía : 1381237 
    ## 
    ## --- Celulares ---
    ## 1 ) Asia : 310880163 
    ## 2 ) América : 273259512 
    ## 3 ) Europa : 126381645 
    ## 4 ) África : 63144086 
    ## 5 ) Oceanía : 3572450 
    ## 
    ## --- Musica ---
    ## 1 ) Asia : 153196364 
    ## 2 ) América : 129751615 
    ## 3 ) Europa : 60631395 
    ## 4 ) África : 28998631 
    ## 5 ) Oceanía : 1737569 
    ## 
    ## --- PC ---
    ## 1 ) Asia : 551199239 
    ## 2 ) América : 451559612 
    ## 3 ) Europa : 209175877 
    ## 4 ) África : 99162358 
    ## 5 ) Oceanía : 5873183 
    ## 
    ## --- Tablets ---
    ## 1 ) Asia : 107934565 
    ## 2 ) América : 94440479 
    ## 3 ) Europa : 42699247 
    ## 4 ) África : 20988490 
    ## 5 ) Oceanía : 1184668 
    ## 
    ## --- TV ---
    ## 1 ) Asia : 52889628 
    ## 2 ) América : 46437947 
    ## 3 ) Europa : 21817780 
    ## 4 ) África : 10680489 
    ## 5 ) Oceanía : 603298.5

## 6. Tabla Resumen

``` r
cat("=== RESUMEN DEL ANÁLISIS EXPLORATORIO ===\n\n")
```

    ## === RESUMEN DEL ANÁLISIS EXPLORATORIO ===

``` r
cat("DATOS GENERALES\n")
```

    ## DATOS GENERALES

``` r
cat("- Total de registros:", nrow(datos), "\n")
```

    ## - Total de registros: 4704

``` r
cat("- Total de columnas:", ncol(datos), "\n")
```

    ## - Total de columnas: 11

``` r
cat("- Tipos de producto:", length(unique(datos$Tipo_Producto)), "\n")
```

    ## - Tipos de producto: 7

``` r
cat("- Periodos (Trimestre-Año):", length(unique(datos$Periodo)), "\n")
```

    ## - Periodos (Trimestre-Año): 12

``` r
cat("- Gestiones (Años):", length(unique(datos$Anio)), "\n")
```

    ## - Gestiones (Años): 3

``` r
cat("- Continentes:", length(unique(datos$Continente)), "\n")
```

    ## - Continentes: 5

``` r
cat("- Países:", length(unique(datos$Pais)), "\n")
```

    ## - Países: 56

``` r
cat("- Categorías de producto:", length(unique(datos$Categoria.Producto)), "\n")
```

    ## - Categorías de producto: 2

``` r
cat("- Valores faltantes:", total_na, "\n\n")
```

    ## - Valores faltantes: 0

``` r
cat("ESTADÍSTICAS DE INGRESOS\n")
```

    ## ESTADÍSTICAS DE INGRESOS

``` r
cat("- Promedio:", round(mean(datos$Ingresos), 2), "\n")
```

    ## - Promedio: 715015.8

``` r
cat("- Mediana:", round(median(datos$Ingresos), 2), "\n")
```

    ## - Mediana: 150751.3

``` r
cat("- Mínimo:", round(min(datos$Ingresos), 2), "\n")
```

    ## - Mínimo: 6571.49

``` r
cat("- Máximo:", round(max(datos$Ingresos), 2), "\n")
```

    ## - Máximo: 31087544

``` r
cat("- Desviación estándar:", round(sd(datos$Ingresos), 2), "\n\n")
```

    ## - Desviación estándar: 2133173

``` r
cat("ESTADÍSTICAS DE GASTOS\n")
```

    ## ESTADÍSTICAS DE GASTOS

``` r
cat("- Promedio:", round(mean(datos$Gastos), 2), "\n")
```

    ## - Promedio: 572347.9

``` r
cat("- Mediana:", round(median(datos$Gastos), 2), "\n")
```

    ## - Mediana: 111326.1

``` r
cat("- Mínimo:", round(min(datos$Gastos), 2), "\n")
```

    ## - Mínimo: 3765.6

``` r
cat("- Máximo:", round(max(datos$Gastos), 2), "\n")
```

    ## - Máximo: 25015926

``` r
cat("- Desviación estándar:", round(sd(datos$Gastos), 2), "\n\n")
```

    ## - Desviación estándar: 1777783

``` r
cat("CORRELACIONES\n")
```

    ## CORRELACIONES

``` r
cat("- Correlación Ingresos vs Gastos:", round(cor_ing_gas, 4), "\n\n")
```

    ## - Correlación Ingresos vs Gastos: 0.9934

``` r
cat("TOP 5 TIPOS DE PRODUCTO POR INGRESO TOTAL\n")
```

    ## TOP 5 TIPOS DE PRODUCTO POR INGRESO TOTAL

``` r
top5_tipo <- ingresos_tipo_total[1:5, ]
for (i in 1:nrow(top5_tipo)) {
  cat(i, ")", top5_tipo$Tipo_Producto[i], ":", round(top5_tipo$Ingreso_Total[i], 2), "\n")
}
```

    ## 1 ) PC : 1316970268 
    ## 2 ) Celulares : 777237855 
    ## 3 ) Musica : 374315575 
    ## 4 ) Aplicaciones : 310165564 
    ## 5 ) Tablets : 267247449

``` r
cat("\n")
```

``` r
cat("INGRESOS TOTALES POR CONTINENTE\n")
```

    ## INGRESOS TOTALES POR CONTINENTE

``` r
for (i in 1:nrow(ingresos_continente)) {
  cat(i, ")", ingresos_continente$Continente[i], ":", round(ingresos_continente$Ingreso_Total[i], 2), "\n")
}
```

    ## 1 ) Asia : 1377770900 
    ## 2 ) América : 1168102723 
    ## 3 ) Europa : 540191074 
    ## 4 ) África : 262189503 
    ## 5 ) Oceanía : 15180007

``` r
cat("\n")
```

``` r
cat("OUTLIERS\n")
```

    ## OUTLIERS

``` r
cat("- Outliers en Ingresos:", length(outliers_ing), "(", round(length(outliers_ing) / nrow(datos) * 100, 2), "%)\n")
```

    ## - Outliers en Ingresos: 616 ( 13.1 %)

``` r
cat("- Outliers en Gastos:", length(outliers_gas), "(", round(length(outliers_gas) / nrow(datos) * 100, 2), "%)\n")
```

    ## - Outliers en Gastos: 628 ( 13.35 %)
