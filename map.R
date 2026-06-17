

library(mapgl)
library(terra)
library(tidyterra)
library(RColorBrewer)

risk <- terra::rast("/Users/fdzul/Library/CloudStorage/Dropbox/posdoctorado_INSP/proyectos/risk_zmcdmx_paper/10.output/cluster_analysis/epidemiological_risk.tif") |>
    dplyr::select(risk) 


levels(risk$risk)

aoi <- aeaegypticdmx::aoi
data <- aeaegypticdmx::ae_aegypti_cdmx
cdmx <- rgeomex::AGEM_inegi19_mx |>
    dplyr::filter(CVE_ENT == "09") |>
    dplyr::select(-NOMGEO)

# Crear una función de paleta personalizada
risk_palette <- function(n) {
    rev(brewer.pal(n, "RdYlGn"))
}

# Definir paleta de riesgo personalizada (SIN nombres)
risk_colors <- c("#BD0026", "#FEB24C", "#FED976", "#6BAE6B", "#2C7A3E")

# Asegurarte de que los niveles de risk están en el orden correcto
risk <- risk |>
    dplyr::mutate(risk = factor(risk$risk, 
                                levels = c("Very High", "High", "Mid", "Low", "Very Low"),
                                ordered = TRUE))
#risk_colors <- c("#BD0026", "#FEB24C", "#FED976", "#6BAE6B", "#2C7A3E")
#names(risk_colors) <- c("Very High", "High", "Mid", "Low", "Very Low")

mapgl::maplibre_view(data = risk) |>
    mapgl::add_categorical_legend(legend_title = "Risk",
                                  position = "bottom-left",
                                  values = c("Very High",
                                             "High",
                                             "Mid",
                                             "Low",
                                             "Very Low"),
                                  interactive = TRUE,
                                  add = FALSE,
                                  width = "90px",
                                  draggable = TRUE,
                                  colors = c("#BD0026", "#FEB24C", "#FED976", "#6BAE6B", "#2C7A3E"),
                                  patch_shape = "circle") |>
    mapgl::add_fullscreen_control(position = "top-left") |> 
    mapgl::add_navigation_control() |>
    mapgl::add_globe_control() |>
    mapgl::add_source("aoi", aoi) |>
    mapgl::add_layer(id = "aoi_outline",
                     source = "aoi",
                     type = "line",
                     paint = list("line-color" = "blue",
                                  "line-width" = 1,
                                  "line-opacity" = 0.01)) |>
    mapgl::add_source("cdmx", cdmx) |>
    mapgl::add_layer(id = "cdmx_outline",
                     source = "cdmx",
                     type = "line",
                     paint = list("line-color" = "white",
                                  "line-width" = 0.5,
                                  "line-opacity" = 0.8))



####
mapgl::maplibre() |>
    mapgl::add_raster_source(id = "risk-source",
                             data = risk) |>
    mapgl::add_raster_layer(id = "risk-layer",
                            source = "risk-source")
####
library(terra)
library(mapgl)

# Reclasifica a 5 categorías si es continuo
breaks <- quantile(values(risk, na.rm = TRUE), 
                   probs = seq(0, 1, 0.2))
risk_cat <- classify(risk, rcl = breaks, include.lowest = TRUE)

colores <- c("#2C7A3E", "#6BAE6B", "#FED976", "#FEB24C", "#BD0026")

coltab(risk_cat) <- data.frame(value = 1:5,
                               col   = colores)

mapgl::maplibre_view(data = risk_cat) |>
    mapgl::add_categorical_legend(
        legend_title = "Risk",
        values       = c("Very High", "High", "Mid", "Low", "Very Low"),
        colors       = c("#BD0026", "#FEB24C",
                         "#FED976", "#6BAE6B",
                         "#2C7A3E"),
        position     = "bottom-left",
        interactive  = TRUE,
        draggable    = TRUE,
        width        = "90px",
        patch_shape  = "circle"
    )

############
library(terra)
library(mapgl)

colores <- c("#BD0026", "#FEB24C", "#FED976", "#6BAE6B", "#2C7A3E")
niveles <- c("Very High", "High", "Mid", "Low", "Very Low")

# Asigna color table (terra requiere incluir valor 0)
coltab(risk) <- data.frame(
    value = 0:5,
    col   = c("#FFFFFF00", colores)  # 0 = transparente
)

# Fija los colores escribiendo y recargando
tmp <- tempfile(fileext = ".tif")
writeRaster(risk, tmp, overwrite = TRUE)
risk_col <- rast(tmp)
plotRGB(risk_col)
# Visualiza
mapgl::maplibre_view(data = risk_col) |>
    mapgl::add_categorical_legend(
        legend_title = "Risk",
        position     = "bottom-left",
        values       = niveles,
        colors       = colores,
        interactive  = TRUE,
        draggable    = TRUE,
        width        = "90px",
        patch_shape  = "circle"
    )

