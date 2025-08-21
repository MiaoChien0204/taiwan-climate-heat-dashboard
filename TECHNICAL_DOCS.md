# Taiwan Climate Change Heat Risk Dashboard - Technical Documentation

## Architecture Overview

This Shiny application follows a modular architecture with clear separation of concerns between UI, server logic, data processing, and visualization components.

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│      ui.R       │    │    server.R     │    │    global.R     │
│                 │    │                 │    │                 │
│ • Layout        │◄──►│ • Reactivity    │◄──►│ • Functions     │
│ • Components    │    │ • Event Logic   │    │ • Variables     │
│ • Styling       │    │ • Data Binding  │    │ • Utilities     │
└─────────────────┘    └─────────────────┘    └─────────────────┘
          │                       │                       │
          └───────────────────────┼───────────────────────┘
                                  │
                         ┌─────────────────┐
                         │     funcs.R     │
                         │                 │
                         │ • Data Proc.    │
                         │ • Mapping       │
                         │ • Visualization │
                         └─────────────────┘
                                  │
                         ┌─────────────────┐
                         │   Static Assets │
                         │                 │
                         │ • CSS Files     │
                         │ • JavaScript    │
                         │ • Images        │
                         └─────────────────┘
```

## File Structure and Responsibilities

### Core Application Files

#### `ui.R` - User Interface Definition
- **Purpose**: Defines the complete user interface structure using tabbed navigation
- **Key Components**:
  - HTML head configuration (meta tags, fonts, social sharing)
  - Responsive layout using Bootstrap grid system
  - Tab panels for each metropolitan area (Taipei, Taoyuan, Taichung, Tainan, Kaohsiung)
  - Conditional panels for Map/Timeline modes
  - Interactive controls (sliders, buttons, city selection)

**Code Structure**:
```r
shinyUI(
  fluidPage(
    tags$head(...),              # Meta tags and CSS
    tabsetPanel(                 # Main navigation
      tabPanel('tab-TP', ...),   # Taipei area
      tabPanel('tab-TY', ...),   # Taoyuan area
      # ... other cities
    )
  )
)
```

#### `server.R` - Server Logic
- **Purpose**: Handles all server-side logic and reactivity
- **Key Functions**:
  - Event observers for user interactions
  - Dynamic map and plot rendering
  - Data filtering and processing
  - Responsive design adjustments

**Reactive Structure**:
```r
# Map rendering for each city
output$map_TP <- renderLeaflet({ ... })
output$map_TY <- renderLeaflet({ ... })

# Timeline plot rendering
output$plot_timeline_TP <- renderPlotly({ ... })

# Event observers
observeEvent(input$yearSelection_TP, { ... })
observeEvent(input$citySelection_TP, { ... })
```

#### `global.R` - Shared Resources
- **Purpose**: Contains shared functions, variables, and utilities
- **Key Elements**:
  - Library imports and dependencies
  - Data configurations and constants
  - UI component generators
  - Utility functions for city name mapping
  - Reusable UI modules

**Key Variables**:
```r
cityList = c("雙北市", "桃園市", "臺中市", "臺南市", "高雄市")
startYear = 1980
maxDay = 160
timeline_schema = c("#66C2A5", "#FC8D62", "#85BEE5", "#E78AC3", "#A6D854", "#FFD92F")
colorset_gyorp = c("#4dd181", "#fdee2b", "#ffb220", "#ff202a", "#551025")
```

#### `funcs.R` - Data Processing Functions
- **Purpose**: Contains specialized functions for data processing and visualization
- **Key Functions**:
  - `getTimelinePlotly()`: Creates interactive timeline visualizations
  - `zoomCityBound()`: Handles map zoom and bounds for different cities
  - `addCityBound()`: Adds administrative boundaries to maps
  - `addMosaicMap()`: Creates heat risk overlay maps

### Static Assets (`www/` directory)

#### `custom555.css` - Custom Styling
- **Purpose**: Application-specific styling and responsive design
- **Features**:
  - Custom color scheme matching climate data visualization
  - Responsive breakpoints for mobile and desktop
  - Typography settings for data readability
  - Animation effects for timeline controls
  - Dark theme optimized for heat map visualization

#### JavaScript Files
- **`myscript.js`**: Custom JavaScript functionality
- **`thescript.js`**: Additional interactive features

#### Image Assets
- **`img/legend.png`**: Heat risk color scale legend
- **`img/logo.png`**: Application branding
- **`img/preview.png`**: Social media preview image

## Data Architecture

### Data Storage Structure
```
data/
├── boundary/                    # Administrative boundaries
│   ├── bound_雙北市.rds         # Taipei-New Taipei boundary
│   ├── bound_桃園市.rds         # Taoyuan boundary
│   ├── bound_臺中市.rds         # Taichung boundary
│   ├── bound_臺南市.rds         # Tainan boundary
│   └── bound_高雄市.rds         # Kaohsiung boundary
├── climate_data/
│   ├── mosaic/                  # Spatial grid data for mapping
│   │   ├── mosaicGrid_雙北市.rds
│   │   ├── mosaicGrid_桃園市.rds
│   │   └── ...
│   └── 最高溫36度以上日數/      # High temperature time series
│       └── timeline_data.rds
└── legend_data/                 # Color scale and legend data
```

### Data Processing Pipeline

#### 1. Spatial Data Processing
```r
# City boundary loading
cityBound = readRDS(paste0("data/boundary/bound_", cityName, ".rds"))

# Grid data with temporal columns
grids_vector = readRDS(paste0("data/climate_data/mosaic/mosaicGrid_", cityName,".rds"))
# Contains columns: X1980, X1985, ..., X2100, geometry
```

#### 2. Time Series Data Processing
```r
# Timeline data structure
data = readRDS("data/climate_data/最高溫36度以上日數/timeline_data.rds")
# Contains: yearsDays_cities, yearDays_tw
```

#### 3. Color Mapping
```r
# Heat risk color bins
bins = c(seq(0, 120, by=10), 999)
pal = colorBin(colorset_gyorp, values, bins=bins)
```

## Visualization Components

### Interactive Mapping (Leaflet)

#### Map Initialization
```r
zoomCityBound = function(map, cityName, windowWidth){
  # Responsive zoom levels based on screen size and city
  zoomValue = switch(cityName,
    "雙北市"=10.8 + adj,
    "桃園市"=11 + adj,
    # ...
  )
  
  map %>% 
    leaflet(options = leafletOptions(
      zoomControl = FALSE, 
      dragging = FALSE, 
      minZoom = zoomValue, 
      maxZoom = zoomValue
    ))
}
```

#### Heat Risk Overlay
```r
addMosaicMap = function(map, cityName, selectedYear){ 
  # Load spatial grid data
  grids_vector = readRDS(paste0("data/climate_data/mosaic/mosaicGrid_", cityName,".rds"))
  
  # Create color palette
  bins = c(seq(0, 120,by=10),999)
  pal = colorBin(colorset_gyorp, values, bins=bins)
  
  # Add polygons with heat risk colors
  map %>% addPolygons(
    data = grids_vector,
    fillColor = ~pal(get(paste0("X", selectedYear))),
    label = ~paste0(get(paste0("X", selectedYear)), " 天"),
    # ... styling options
  )
}
```

### Interactive Timeline (Plotly)

#### Timeline Visualization
```r
getTimelinePlotly = function(selectedCities, yearSelection2){
  # Process data for selected cities and year range
  dt_cities = data$yearsDays_cities %>% 
    filter(cityName %in% selectedCities) %>% 
    filter(year <= yearSelection2)
  
  # Create interactive plot
  plot_ly(data = dt_cities, 
          x = ~year, 
          y = ~value, 
          name = ~cityName,
          type = 'scatter',
          mode = 'lines') %>%
    layout(
      yaxis = list(title = "一年間高溫的天數", range = c(0, maxDay)),
      xaxis = list(title = "年份", range = c(startYear, 2100))
    )
}
```

## User Interface Components

### Responsive Design System

#### Screen Size Adaptations
```r
# Responsive zoom adjustment
if(windowWidth >= 1200){
  adj = -0.6  
}else if(windowWidth < 1200 & windowWidth >= 767){
  adj = -1
}else{
  adj = -1.5
}
```

#### Conditional Panels
```r
# Map mode controls
conditionalPanel(
  condition = "input.presentType_TP=='Map'",
  ui_pickerInput('TP'),
  ui_sliderInput1('TP'),
  legend_map()
)

# Timeline mode controls
conditionalPanel(
  condition = "input.presentType_TP=='Timeline'",
  ui_checkboxGroupInput('TP')
)
```

### Dynamic UI Generation

#### City Selection Components
```r
ui_pickerInput = function(cName){
  cityName = getCityName(cName)
  selectInput(
    inputId = paste0("citySelection_", cName),
    choices = cityList,
    selected = cityName
  )
}
```

#### Year Selection Slider
```r
ui_sliderInput1 = function(cName){
  sliderInput(
    inputId = paste0("yearSelection_", cName), 
    min = startYear, 
    max = 2100,
    value = startYear, 
    step = 5,
    animate = animationOptions(interval = 500, loop = FALSE)
  )
}
```

## Performance Optimization

### Data Loading Strategy
- **Pre-processed Spatial Data**: Grid polygons pre-computed and stored as RDS files
- **Lazy Loading**: Data loaded only when needed for specific cities/years
- **Compressed Storage**: Binary RDS format for fast I/O
- **Memory Management**: Efficient data structures using sf and dplyr

### Rendering Optimization
- **Vector Tiles**: Simplified geometries for web performance
- **Color Pre-computation**: Color palettes calculated once and reused
- **Conditional Rendering**: UI elements rendered only when visible
- **Spinner Integration**: Loading indicators for better user experience

### Responsive Performance
```r
# Window width detection for responsive adjustments
observeEvent(input$dimension, {
  windowWidth = input$dimension[1]
  # Adjust map zoom and UI components accordingly
})
```

## Deployment Configuration

### Shinyapps.io Deployment
```
rsconnect/
└── shinyapps.io/
    └── miaochien/
        └── ccdashboard-housekeeper.dcf
```

### Environment Configuration
- **R Version**: 4.0+
- **Memory Limit**: Optimized for standard Shinyapps.io tiers
- **Package Dependencies**: Managed through DESCRIPTION or global.R
- **Data Size**: Compressed to meet platform limits

## Error Handling and Validation

### Data Validation
```r
# Year selection validation
if(!paste0("X", selectedYear) %in% names(grids_vector)){
  selectedYear = 1975  # Fallback to available year
}
```

### Graceful Degradation
- **Missing Data**: Fallback to available years
- **Connection Issues**: Offline mode with cached data
- **Browser Compatibility**: Progressive enhancement approach

## Development Guidelines

### Code Organization
1. **Modular Functions**: Each function has single responsibility
2. **Consistent Naming**: Clear variable and function names
3. **Documentation**: Inline comments for complex logic
4. **Version Control**: Git workflow with meaningful commits

### Testing Strategy
1. **Manual Testing**: Cross-browser and device testing
2. **Data Validation**: Automated checks for data integrity
3. **Performance Testing**: Load testing for multiple concurrent users
4. **Accessibility**: Screen reader and keyboard navigation testing

---

*This technical documentation provides comprehensive guidance for developers working with the Taiwan Climate Change Heat Risk Dashboard codebase.*
