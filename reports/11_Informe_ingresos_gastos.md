Evolutivo de Ingresos y Gastos
================
Business Intelligence - Proyecto 1
2026-05-26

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

## Resumen de los datos

El conjunto de datos contiene 4704 registros con información de ingresos
y gastos desde Q1 2025 hasta Q4 2027, abarcando 12 períodos
trimestrales.

## Evolutivo tabular

La siguiente tabla muestra la evolución de **Ingresos** y **Gastos**
totales a lo largo de los períodos, junto con la diferencia y el margen
porcentual.

<table class="table table-striped table-hover table-condensed table-responsive" style="width: auto !important; ">
<caption>
Tabla 1: Evolutivo total de ingresos y gastos por período
</caption>
<thead>
<tr>
<th style="empty-cells: hide;border-bottom:hidden;" colspan="1">
</th>
<th style="border-bottom:hidden;padding-bottom:0; padding-left:3px;padding-right:3px;text-align: center; " colspan="2">

<div style="border-bottom: 1px solid #ddd; padding-bottom: 5px; ">

Totales (USD)

</div>

</th>
<th style="border-bottom:hidden;padding-bottom:0; padding-left:3px;padding-right:3px;text-align: center; " colspan="2">

<div style="border-bottom: 1px solid #ddd; padding-bottom: 5px; ">

Resultado

</div>

</th>
</tr>
<tr>
<th style="text-align:left;">
Período
</th>
<th style="text-align:right;">
Ingresos
</th>
<th style="text-align:right;">
Gastos
</th>
<th style="text-align:right;">
Diferencia
</th>
<th style="text-align:right;">
Margen (%)
</th>
</tr>
</thead>
<tbody>
<tr>
<td style="text-align:left;">
Q1 2025
</td>
<td style="text-align:right;">
\$264,135,246
</td>
<td style="text-align:right;">
\$211,878,301
</td>
<td style="text-align:right;">
\$52,256,945
</td>
<td style="text-align:right;">
19.8%
</td>
</tr>
<tr>
<td style="text-align:left;">
Q1 2026
</td>
<td style="text-align:right;">
\$287,788,458
</td>
<td style="text-align:right;">
\$234,140,245
</td>
<td style="text-align:right;">
\$53,648,213
</td>
<td style="text-align:right;">
18.6%
</td>
</tr>
<tr>
<td style="text-align:left;">
Q1 2027
</td>
<td style="text-align:right;">
\$277,903,977
</td>
<td style="text-align:right;">
\$220,772,776
</td>
<td style="text-align:right;">
\$57,131,201
</td>
<td style="text-align:right;">
20.6%
</td>
</tr>
<tr>
<td style="text-align:left;">
Q2 2025
</td>
<td style="text-align:right;">
\$272,669,806
</td>
<td style="text-align:right;">
\$221,633,773
</td>
<td style="text-align:right;">
\$51,036,033
</td>
<td style="text-align:right;">
18.7%
</td>
</tr>
<tr>
<td style="text-align:left;">
Q2 2026
</td>
<td style="text-align:right;">
\$279,901,170
</td>
<td style="text-align:right;">
\$223,215,058
</td>
<td style="text-align:right;">
\$56,686,111
</td>
<td style="text-align:right;">
20.3%
</td>
</tr>
<tr>
<td style="text-align:left;">
Q2 2027
</td>
<td style="text-align:right;">
\$282,564,252
</td>
<td style="text-align:right;">
\$225,608,379
</td>
<td style="text-align:right;">
\$56,955,873
</td>
<td style="text-align:right;">
20.2%
</td>
</tr>
<tr>
<td style="text-align:left;">
Q3 2025
</td>
<td style="text-align:right;">
\$284,148,194
</td>
<td style="text-align:right;">
\$227,213,986
</td>
<td style="text-align:right;">
\$56,934,208
</td>
<td style="text-align:right;">
20.0%
</td>
</tr>
<tr>
<td style="text-align:left;">
Q3 2026
</td>
<td style="text-align:right;">
\$275,226,398
</td>
<td style="text-align:right;">
\$219,093,873
</td>
<td style="text-align:right;">
\$56,132,525
</td>
<td style="text-align:right;">
20.4%
</td>
</tr>
<tr>
<td style="text-align:left;">
Q3 2027
</td>
<td style="text-align:right;">
\$306,576,997
</td>
<td style="text-align:right;">
\$246,061,572
</td>
<td style="text-align:right;">
\$60,515,425
</td>
<td style="text-align:right;">
19.7%
</td>
</tr>
<tr>
<td style="text-align:left;">
Q4 2025
</td>
<td style="text-align:right;">
\$261,783,618
</td>
<td style="text-align:right;">
\$209,937,450
</td>
<td style="text-align:right;">
\$51,846,168
</td>
<td style="text-align:right;">
19.8%
</td>
</tr>
<tr>
<td style="text-align:left;">
Q4 2026
</td>
<td style="text-align:right;">
\$277,637,615
</td>
<td style="text-align:right;">
\$220,199,121
</td>
<td style="text-align:right;">
\$57,438,495
</td>
<td style="text-align:right;">
20.7%
</td>
</tr>
<tr>
<td style="text-align:left;">
Q4 2027
</td>
<td style="text-align:right;">
\$293,098,476
</td>
<td style="text-align:right;">
\$232,570,173
</td>
<td style="text-align:right;">
\$60,528,304
</td>
<td style="text-align:right;">
20.7%
</td>
</tr>
</tbody>
</table>

## Evolutivo gráfico (ggplot)

![](11_Informe_ingresos_gastos_files/figure-gfm/plot-1.png)<!-- -->

![](11_Informe_ingresos_gastos_files/figure-gfm/plot_margen-1.png)<!-- -->

## Conclusiones

- El período con mayor diferencia fue **Q4 2027** con \$60,528,304.
- El período con menor diferencia fue **Q2 2025** con \$51,036,033.
- En el último período disponible (Q4 2027), los ingresos totales fueron
  de \$293,098,476 y los gastos de \$232,570,173, resultando en un
  margen de 20.7%.

## Análisis por Tipo de Producto

Esta sección desglosa los ingresos, gastos y márgenes por tipo de
producto a lo largo de los períodos.

### Gráfico de Evolución (Producto)

![](11_Informe_ingresos_gastos_files/figure-gfm/plot-producto-1.png)<!-- -->

### Mejor Margen en Q3 2027

Analizando específicamente el trimestre **Q3 2027**, el producto con el
mejor margen operativo es **Musica** con un **40.7%**.

Se evidencia una clara división en el modelo de negocio: - Los productos
digitales o servicios (Música, TV, Aplicaciones) lideran
consistentemente la rentabilidad porcentual (alrededor del 38-41%). -
Los productos de hardware físico (Accesorios, PC, Celulares, Tablets)
arrastran estructuras de costos mucho más pesadas, dejando márgenes
notablemente inferiores (12-16%).

## Análisis por Continente

Esta sección agrupa y analiza el comportamiento financiero por regiones
geográficas a nivel continental.

### Gráfico de Evolución (Continente)

![](11_Informe_ingresos_gastos_files/figure-gfm/plot-continente-1.png)<!-- -->

### Conclusiones de Ingresos y Gastos Regionales

A partir de los datos históricos agregados, podemos extraer las
siguientes conclusiones estratégicas sobre las regiones:

1.  **Mayor Volumen (Asia)**: **Asia** es, con diferencia, el continente
    que más ingresos totales genera para la compañía (superando los 1.37
    billones acumulados). Sin embargo, arrastra una estructura de gastos
    muy elevada, lo que resulta en un margen de rentabilidad
    relativamente bajo (17.1%).
2.  **Equilibrio Volumen/Rentabilidad (América y Europa)**: **América**
    es el segundo mayor mercado en volumen (más de 1.16 billones) pero
    presume de un margen sumamente saludable del **22.5%**. **Europa**
    presenta un comportamiento y rentabilidad muy similar (22.0%),
    posicionando a ambas regiones como los motores financieros más
    estables y balanceados de la compañía.
3.  **Máxima Rentabilidad Porcentual (Oceanía)**: Curiosamente,
    **Oceanía** posee el margen operativo más alto de todos (**28.1%**).
    A pesar de esto, su volumen absoluto de ventas (15.1 millones) es
    muy inferior al resto, indicando que es un mercado de nicho
    altamente rentable pero poco representativo en los ingresos
    globales.
4.  **Desempeño Medio (África)**: **África** se mantiene en una posición
    intermedia con ingresos consolidados importantes y un margen
    moderado del 18.8%.
