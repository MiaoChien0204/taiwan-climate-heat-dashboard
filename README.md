# Taiwan Climate Change Heat Risk Dashboard

An interactive web dashboard visualizing Taiwan's future high temperature patterns and heat risk under climate change scenarios.

## 🌡️ Project Overview

This Shiny dashboard presents Taiwan's heat risk projections from 1980 to 2100, focusing on days with maximum temperature ≥36°C across major metropolitan areas. The visualization helps users understand how climate change may affect extreme heat events in Taiwan under the RCP8.5 scenario (highest greenhouse gas emission pathway).

## 🎯 Features

- **Interactive Heat Maps**: Explore heat risk patterns across Taiwan's major cities
- **Timeline Analysis**: View heat risk trends from 1980 to 2100 with 5-year intervals
- **Multi-City Comparison**: Compare heat exposure across six major metropolitan areas:
  - Taipei-New Taipei Metropolitan Area
  - Taoyuan City
  - Taichung City
  - Tainan City
  - Kaohsiung City
- **Dual Visualization Modes**: 
  - **Map View**: Spatial heat risk visualization with interactive controls
  - **Timeline View**: Temporal trends and multi-city comparisons
- **Responsive Design**: Optimized for both desktop and mobile devices
- **Real-time Animation**: Play through timeline to see heat pattern evolution

## 🔧 Technology Stack

- **Backend**: R, Shiny Framework
- **Frontend**: HTML, CSS, JavaScript
- **Mapping**: Leaflet, sf (spatial data processing)
- **Visualization**: Plotly (interactive charts)
- **Data Processing**: dplyr, tidyr, raster
- **Data Source**: Taiwan Climate Change Projection Information and Adaptation Knowledge Platform (TCCIP)
- **Climate Model**: GFDL-CM3
- **Deployment**: Shinyapps.io

## 📊 Data Sources

- **TCCIP Platform**: Taiwan's official climate projection data
- **Central Weather Bureau**: High temperature classification standards (≥36°C)
- **National Science and Technology Center for Disaster Reduction**: Climate data processing
- **Spatial Data**: Administrative boundaries for Taiwan's major cities

## 🚀 Demo

🔗 **Live Demo**: [Taiwan Heat Risk Dashboard](https://miaochien.shinyapps.io/ccdashboard-housekeeper/)

## 📱 Screenshots

### Desktop View - Map Mode
Interactive heat risk maps showing spatial distribution of high-temperature days across Taiwan's cities.

### Timeline Analysis
Compare heat exposure trends across multiple cities from 1980-2100, with clear visualization of climate change impacts.

### Mobile Responsive Design
Optimized interface for mobile devices with touch-friendly controls.

## 🛠️ Installation & Setup

### Prerequisites
- R (version 4.0+)
- RStudio (recommended)

### Required R Packages
```r
install.packages(c(
  "shiny",
  "shinycssloaders", 
  "shinyWidgets",
  "leaflet",
  "plotly",
  "magrittr",
  "dplyr",
  "tidyr",
  "raster",
  "sf",
  "sp"
))
```

### Running Locally
1. Clone this repository:
```bash
git clone https://github.com/MiaoChien0204/taiwan-climate-heat-dashboard.git
cd taiwan-climate-heat-dashboard
```

2. Open R/RStudio and set working directory to the project folder

3. Run the application:
```r
shiny::runApp()
```

4. Access the dashboard at `http://localhost:3838`

## 📁 Project Structure

```
├── ui.R                    # User interface definition
├── server.R                # Server logic and reactivity
├── global.R                # Global variables and utility functions
├── funcs.R                 # Data processing and visualization functions
├── data/                   # Climate and spatial data
│   ├── boundary/           # City administrative boundaries
│   ├── climate_data/       # Heat risk projection data
│   │   ├── mosaic/         # Spatial grid data for mapping
│   │   └── 最高溫36度以上日數/ # High temperature data
│   └── legend_data/        # Legend and scale information
├── www/                    # Static web assets
│   ├── custom555.css       # Custom styling
│   ├── myscript.js         # JavaScript functionality
│   ├── thescript.js        # Additional JavaScript
│   └── img/                # Images and legends
└── rsconnect/              # Deployment configuration
```

## 🎨 Key Components

### Heat Risk Visualization
- **Spatial Analysis**: Geographic distribution of heat exposure across cities
- **Temporal Analysis**: 120+ years of temperature projections (1980-2100)
- **Risk Assessment**: Color-coded heat risk levels showing days ≥36°C per year
- **Interactive Controls**: City selection, year slider, and animation features

### User Interface Features
- **Tabbed Navigation**: Separate views for each metropolitan area
- **Dual Mode Toggle**: Switch between Map and Timeline views
- **Responsive Controls**: Adaptive interface for different screen sizes
- **Intuitive Design**: Clear labeling and accessible navigation

### Data Processing
- **Climate Model Integration**: GFDL-CM3 climate projections
- **Spatial Data Handling**: Vector polygons for precise geographic visualization
- **Time Series Analysis**: Annual aggregation of daily temperature data
- **Performance Optimization**: Pre-processed data for fast rendering

## 🌡️ Heat Risk Definition

### High Temperature Threshold
- **Definition**: Daily maximum temperature ≥36°C (96.8°F)
- **Standard**: Based on Central Weather Bureau meteorological classifications
- **Health Impact**: Temperature threshold associated with heat stress and health risks
- **Measurement**: Annual count of days exceeding the threshold

### Climate Scenarios

This dashboard uses the **RCP8.5 scenario**, representing:
- Highest greenhouse gas concentration trajectory
- "Business as usual" carbon emission patterns
- Most conservative climate action assumptions
- Global temperature increase of 3.2-5.4°C by 2100

## ⚠️ Heat Risk Impacts

### Health Risks:
- Heat exhaustion and heat stroke
- Increased cardiovascular stress
- Respiratory complications
- Vulnerable population risks (elderly, children)

### Urban Challenges:
- Urban heat island effect amplification
- Increased energy demand for cooling
- Infrastructure stress
- Outdoor worker safety concerns

### Agricultural Impacts:
- Crop stress and yield reduction
- Livestock heat stress
- Water resource strain

## 🗺️ Geographic Coverage

### Metropolitan Areas:
- **Taipei-New Taipei**: Taiwan's largest metropolitan area
- **Taoyuan**: Major industrial and airport hub
- **Taichung**: Central Taiwan metropolitan region
- **Tainan**: Historical and cultural center
- **Kaohsiung**: Southern Taiwan's largest city

Each area includes detailed spatial analysis showing heat risk variation within city boundaries.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit issues and enhancement requests.

### Development Guidelines:
1. Follow R coding standards and best practices
2. Test changes across different screen sizes
3. Ensure data processing functions are well-documented
4. Submit pull requests with clear descriptions

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

## 🙏 Acknowledgments

- Taiwan Climate Change Projection Information and Adaptation Knowledge Platform (TCCIP)
- National Science and Technology Center for Disaster Reduction
- Central Weather Bureau of Taiwan
- NOAA/Geophysical Fluid Dynamics Laboratory (GFDL-CM3 model)
- Greenpeace East Asia, Taiwan Office (Original campaign context)

## 📞 Contact

For questions about this project:
- **GitHub Issues**: Use repository issue tracker for technical questions
- **Project Maintainer**: [Your Contact Information]

---

*This dashboard was developed to raise awareness about climate change impacts on Taiwan's extreme temperature patterns and support evidence-based climate adaptation planning for heat risk management.*
