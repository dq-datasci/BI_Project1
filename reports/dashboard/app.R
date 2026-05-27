library(shiny)
library(ggplot2)
library(dplyr)
library(tidyr)
library(scales)

# Determine app directory and load data
app_dir <- getwd()
if (basename(app_dir) == "dashboard") {
  data_path <- "../../data/processed/datos_unificado.csv"
} else {
  data_path <- "data/processed/datos_unificado.csv"
}
datos <- read.csv(data_path)

# Chronological order for periods
period_order <- c("Q1 2025", "Q2 2025", "Q3 2025", "Q4 2025",
                  "Q1 2026", "Q2 2026", "Q3 2026", "Q4 2026",
                  "Q1 2027", "Q2 2027", "Q3 2027", "Q4 2027")

# Pre-aggregated data for Tab 1 (Producto)
df_producto <- datos %>%
  group_by(Periodo, Tipo_Producto) %>%
  summarise(
    Ingresos = sum(Ingresos, na.rm = TRUE),
    Gastos = sum(Gastos, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  mutate(
    Margen = Ingresos - Gastos,
    Periodo = factor(Periodo, levels = period_order, ordered = TRUE)
  )

# Unique values
productos <- sort(unique(df_producto$Tipo_Producto))

# Pre-aggregated data for Tab 2 (Continente)
df_continente <- datos %>%
  group_by(Periodo, Continente) %>%
  summarise(
    Ingresos = sum(Ingresos, na.rm = TRUE),
    Gastos = sum(Gastos, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  mutate(
    Margen = Ingresos - Gastos,
    Periodo = factor(Periodo, levels = period_order, ordered = TRUE)
  )

continentes <- sort(unique(df_continente$Continente))

# UI
ui <- navbarPage(
  title = "BI Dashboard",
  
  # Tab 1: Por Producto
  tabPanel("Por Producto",
    sidebarLayout(
      sidebarPanel(
        selectInput(
          inputId = "producto",
          label = "Seleccione Tipo de Producto:",
          choices = productos,
          selected = "PC"
        )
      ),
      mainPanel(
        plotOutput(outputId = "ingresos_gastos_plot", height = "400px"),
        br(),
        plotOutput(outputId = "margen_plot", height = "400px")
      )
    )
  ),
  
  # Tab 2: Por Continente
  tabPanel("Por Continente",
    sidebarLayout(
      sidebarPanel(
        selectInput(
          inputId = "continente",
          label = "Seleccione Continente:",
          choices = continentes,
          selected = "América"
        )
      ),
      mainPanel(
        plotOutput(outputId = "ingresos_gastos_plot_cont", height = "400px"),
        br(),
        plotOutput(outputId = "margen_plot_cont", height = "400px")
      )
    )
  )
)

# Server
server <- function(input, output) {
  
  # --- Tab 1: Por Producto ---
  datos_filtrados_prod <- reactive({
    df_producto %>% filter(Tipo_Producto == input$producto)
  })
  
  output$ingresos_gastos_plot <- renderPlot({
    df <- datos_filtrados_prod()
    
    df_long <- df %>%
      select(Periodo, Ingresos, Gastos) %>%
      pivot_longer(cols = c(Ingresos, Gastos), names_to = "Metrica", values_to = "Valor")
    
    ggplot(df_long, aes(x = Periodo, y = Valor, color = Metrica, group = Metrica)) +
      geom_line(linewidth = 1) +
      geom_point(size = 2.5) +
      labs(
        title = paste("Evolutivo de Ingresos y Gastos -", input$producto),
        x = "Periodo", y = "Monto", color = "Métrica"
      ) +
      scale_y_continuous(labels = scales::label_comma()) +
      theme_minimal() +
      theme(axis.text.x = element_text(angle = 45, hjust = 1), legend.position = "bottom")
  })
  
  output$margen_plot <- renderPlot({
    df <- datos_filtrados_prod()
    
    ggplot(df, aes(x = Periodo, y = Margen, group = 1)) +
      geom_line(color = "darkgreen", linewidth = 1) +
      geom_point(color = "darkgreen", size = 2.5) +
      geom_hline(yintercept = 0, linetype = "dashed", color = "red", alpha = 0.5) +
      labs(
        title = paste("Evolutivo del Margen (Ingresos - Gastos) -", input$producto),
        x = "Periodo", y = "Margen"
      ) +
      scale_y_continuous(labels = scales::label_comma()) +
      theme_minimal() +
      theme(axis.text.x = element_text(angle = 45, hjust = 1))
  })
  
  # --- Tab 2: Por Continente ---
  datos_filtrados_cont <- reactive({
    df_continente %>% filter(Continente == input$continente)
  })
  
  output$ingresos_gastos_plot_cont <- renderPlot({
    df <- datos_filtrados_cont()
    
    df_long <- df %>%
      select(Periodo, Ingresos, Gastos) %>%
      pivot_longer(cols = c(Ingresos, Gastos), names_to = "Metrica", values_to = "Valor")
    
    ggplot(df_long, aes(x = Periodo, y = Valor, color = Metrica, group = Metrica)) +
      geom_line(linewidth = 1) +
      geom_point(size = 2.5) +
      labs(
        title = paste("Evolutivo de Ingresos y Gastos -", input$continente),
        x = "Periodo", y = "Monto", color = "Métrica"
      ) +
      scale_y_continuous(labels = scales::label_comma()) +
      theme_minimal() +
      theme(axis.text.x = element_text(angle = 45, hjust = 1), legend.position = "bottom")
  })
  
  output$margen_plot_cont <- renderPlot({
    df <- datos_filtrados_cont()
    
    ggplot(df, aes(x = Periodo, y = Margen, group = 1)) +
      geom_line(color = "darkblue", linewidth = 1) +
      geom_point(color = "darkblue", size = 2.5) +
      geom_hline(yintercept = 0, linetype = "dashed", color = "red", alpha = 0.5) +
      labs(
        title = paste("Evolutivo del Margen (Ingresos - Gastos) -", input$continente),
        x = "Periodo", y = "Margen"
      ) +
      scale_y_continuous(labels = scales::label_comma()) +
      theme_minimal() +
      theme(axis.text.x = element_text(angle = 45, hjust = 1))
  })
}

# Run the app
shinyApp(ui = ui, server = server)