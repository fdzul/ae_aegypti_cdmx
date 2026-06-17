library(terra)
library(leaflet)
library(sf)

colores_hex <- c("#BD0026", "#FEB24C", "#FED976", "#6BAE6B", "#2C7A3E")
niveles     <- c("Very High", "High", "Mid", "Low", "Very Low")

# Paleta categórica por valor numérico 1–5
pal <- colorFactor(
    palette = colores_hex,
    levels  = 1:5,
    na.color = "transparent"
)

risk <- terra::mask(risk,
                    mask = aoi)
leaflet() |>
    addProviderTiles(providers$CartoDB.Positron) |>
    
    # Raster de riesgo
    addRasterImage(
        x       = risk,
        colors  = pal,
        opacity = 0.8,
        #na.color = "transparent",
        group   = "Risk"
    ) |>
    
    # AOI outline
    addPolylines(
        data        = aoi,
        color       = "blue",
        weight      = 1,
        opacity     = 0.01,
        group       = "AOI"
    ) |>
    
    # CDMX outline
    addPolylines(
        data        = cdmx,
        color       = "white",
        weight      = 0.5,
        opacity     = 0.8,
        group       = "CDMX"
    ) |>
    
    # Leyenda
    addLegend(
        position = "bottomleft",
        colors   = colores_hex,
        labels   = niveles,
        title    = "Risk",
        opacity  = 0.8
    ) |>
    
    # Fullscreen (requiere leaflet.extras)
    leaflet.extras::addFullscreenControl(position = "topleft") |>
    
    # Escala
    addScaleBar(position = "bottomright")

