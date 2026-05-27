# deploy.R
# Script para desplegar la aplicación a Shinyapps.io

library(rsconnect)

# 1. Asegurar que los datos estén en la carpeta del dashboard para que se suban
if (!dir.exists("reports/dashboard/data")) {
  dir.create("reports/dashboard/data")
}
file.copy(from = "data/processed/datos_unificado.csv", 
          to = "reports/dashboard/data/datos_unificado.csv", 
          overwrite = TRUE)

# 2. Despliegue de la aplicación
# Antes de correr esto, asegúrate de haber configurado tu cuenta ejecutando:
# rsconnect::setAccountInfo(name='tu_usuario', token='tu_token', secret='tu_secreto')
# (Puedes encontrar este comando en tu cuenta de shinyapps.io > Tokens)

message("Iniciando el despliegue a Shinyapps.io...")
rsconnect::deployApp(
  appDir = "reports/dashboard",
  appFiles = c("app.R", "data/datos_unificado.csv"),
  appName = "BI_Project1_Dashboard"
)
message("Despliegue finalizado con éxito!")
