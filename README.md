# BI Project 1 · Sales, income & expenses dashboard (R + Shiny)

> **EN —** Business Intelligence project in R: cleaning and unifying sales, income and expense
> data from four regions (America, Asia, Europe, Oceania), exploratory analysis, an automated
> R Markdown report and an interactive **Shiny dashboard** (by product, by continent and against
> global targets), deployed on shinyapps.io. Reproducible environment with `renv`.
>
> 🔗 **Live dashboard:** https://dqdatasci.shinyapps.io/BI_Project1_Dashboard/
> (free tier: the first load can take ~30 s while the app wakes up)

## Qué hice

| Parte | Detalle |
|---|---|
| Limpieza | Separé `Region` y `Periodo` en campos granulares (`Continente`, `Anio`, ...) y unifiqué las fuentes en `datos_unificado.csv` |
| EDA | Nuevas variables e interpretación de negocio |
| Informe | `reports/11_Informe_ingresos_gastos.Rmd`: desglose por tipo de producto y por continente, con la respuesta analítica para Q3 2027 |
| Dashboard | `reports/dashboard/app.R`: vistas por continente, producto × continente y análisis de superación de metas |
| Despliegue | `deploy.R` publica la app en shinyapps.io |

## Ejecutar

```r
renv::restore()                       # instala las versiones exactas
shiny::runApp("reports/dashboard")    # abre el dashboard
```

## Créditos y licencia

- Proyecto del curso de **Business Intelligence** (Universidad del Valle). El repositorio base,
  los datos (`data/raw/Appol+Datos.xlsx`), el esqueleto inicial del informe y las guías de
  `docs/` son del docente, [rubendcl](https://github.com/rubendcl).
- La limpieza, el EDA, el informe por producto y continente, el dashboard y el despliegue son de
  [David Quintela](https://dq-datasci.github.io), bajo licencia [MIT](LICENSE). La licencia no
  cubre los datos ni las guías del docente.
