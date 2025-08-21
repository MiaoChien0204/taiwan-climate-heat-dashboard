# Data Sources and Methodology

## Primary Data Sources

### Taiwan Climate Change Projection Information and Adaptation Knowledge Platform (TCCIP)
- **Organization**: National Science and Technology Center for Disaster Reduction
- **Website**: https://tccip.ncdr.nat.gov.tw/index_eng.aspx
- **Data Type**: Daily maximum temperature projections
- **Temporal Coverage**: 1980-2100
- **Spatial Resolution**: Taiwan regional grid (~25km)
- **Update Frequency**: Periodic updates based on latest climate models

### Central Weather Bureau Standards
- **High Temperature Definition**: Daily maximum temperature ≥ 36°C (96.8°F)
- **Reference**: Central Weather Bureau meteorological classifications
- **Health Context**: Temperature threshold associated with heat stress warnings

## Climate Model Information

### GFDL-CM3 Model
- **Full Name**: Geophysical Fluid Dynamics Laboratory Climate Model 3
- **Institution**: NOAA/Geophysical Fluid Dynamics Laboratory
- **Model Type**: Earth System Model
- **Resolution**: ~200km horizontal resolution globally, downscaled to ~25km for Taiwan
- **Components**: Atmosphere, ocean, land, sea ice interactions
- **Validation**: Extensively validated against historical observations

### RCP8.5 Scenario
- **Name**: Representative Concentration Pathway 8.5
- **Description**: High greenhouse gas concentration scenario
- **CO2 Equivalent**: ~1370 ppm by 2100
- **Characteristics**: "Business as usual" emissions pathway
- **Global Temperature Increase**: 3.2-5.4°C by 2100
- **Regional Context**: Enhanced warming in East Asia due to continental effects

## Data Processing Methodology

### Temporal Analysis
1. **Historical Period**: 1980-2019 (model hindcast validation)
2. **Projection Period**: 2020-2100 (climate projections)
3. **Time Step**: Daily maximum temperature values
4. **Aggregation**: Annual count of days exceeding 36°C threshold

### Heat Risk Calculation
```
High Temperature Days = Count(Daily Maximum Temperature ≥ 36°C) per year
Annual Heat Risk = Total days per year exceeding threshold
Multi-year Average = 5-year moving average for trend visualization
```

### Spatial Processing
1. **Grid Point Extraction**: Taiwan land area grid points
2. **City Boundary Intersection**: Spatial overlay with administrative boundaries
3. **Quality Control**: Outlier detection and validation
4. **Spatial Interpolation**: Kriging for smooth visualization
5. **Coordinate System**: WGS84 geographic coordinates

### Administrative Boundaries
- **Data Source**: Taiwan government geospatial data
- **Coverage**: Six major metropolitan areas
- **Processing**: Simplified geometries for web performance
- **Validation**: Cross-referenced with official administrative maps

## Heat Risk Assessment Framework

### Risk Categories
Based on annual days ≥36°C:
- **Low Risk**: 0-20 days per year
- **Moderate Risk**: 21-40 days per year  
- **High Risk**: 41-80 days per year
- **Extreme Risk**: 81+ days per year

### Color Coding System
- **Green**: Low heat exposure (0-20 days)
- **Yellow**: Moderate exposure (21-40 days)
- **Orange**: High exposure (41-80 days)
- **Red**: Extreme exposure (81-120 days)
- **Dark Red**: Severe exposure (120+ days)

## Uncertainty and Limitations

### Model Uncertainty
- **Single Model Limitation**: Only GFDL-CM3 used (ensemble would be preferred)
- **Downscaling Uncertainty**: Local variations may not be fully captured
- **Urban Heat Island**: City-specific heating effects not explicitly modeled
- **Topographic Effects**: Mountain and coastal influences simplified

### Scenario Limitations
- **Emission Pathway**: RCP8.5 represents high-emission scenario only
- **Policy Assumptions**: Does not account for recent climate commitments
- **Socioeconomic Changes**: Urban development patterns not dynamically modeled
- **Feedback Loops**: Some climate-carbon feedbacks may be underrepresented

### Temporal Limitations
- **Projection Uncertainty**: Increases significantly beyond 2050
- **Decadal Variability**: Natural climate oscillations may mask trends
- **Extreme Events**: Individual heat waves may exceed model predictions
- **Tipping Points**: Potential for non-linear climate responses

### Spatial Limitations
- **Grid Resolution**: 25km may miss local heat variations
- **Coastal Effects**: Sea breeze and marine influences simplified
- **Urban Microclimate**: Building density and surface material effects not captured
- **Elevation Gradients**: Temperature lapse rates approximated

## Data Quality Assurance

### Validation Methods
1. **Historical Validation**: Comparison with observed temperature records from weather stations
2. **Spatial Consistency**: Cross-validation between neighboring grid points
3. **Temporal Consistency**: Trend analysis for physical plausibility
4. **Extreme Value Validation**: Statistical analysis of heat wave patterns
5. **Peer Review**: TCCIP platform data undergoes scientific review process

### Quality Control Flags
- **Data Completeness**: >95% temporal coverage required
- **Physical Bounds**: Temperature values within realistic ranges
- **Spatial Coherence**: Neighboring points must show consistent patterns
- **Trend Validation**: Long-term trends consistent with global warming patterns

### Known Data Gaps
- **Urban Stations**: Limited urban weather station coverage for validation
- **Microclimate Data**: Insufficient fine-scale observations for validation
- **Extreme Events**: Historical extreme heat events undersampled
- **Nighttime Temperatures**: Focus on daily maximum may miss heat stress patterns

## Visualization Methodology

### Spatial Visualization
- **Grid Cell Representation**: Vector polygons for precise boundary definition
- **Color Mapping**: Perceptually uniform color scales for heat intensity
- **Scale Range**: 0-160+ days per year with 10-day intervals
- **Interactive Features**: Hover tooltips show exact values

### Temporal Visualization
- **Time Series Smoothing**: 5-year intervals reduce noise while preserving trends
- **Multi-City Comparison**: Consistent color coding across cities
- **Animation Features**: Temporal progression at 500ms intervals
- **Trend Lines**: Local regression (LOESS) for smooth trend visualization

### Performance Optimization
- **Pre-processed Data**: Spatial aggregation performed offline
- **Vector Tiles**: Optimized geometry for fast rendering
- **Lazy Loading**: Data loaded on-demand for selected years
- **Responsive Design**: Adaptive visualization for different screen sizes

## Technical Implementation Details

### Data Storage Format
- **Spatial Data**: RDS format for R spatial objects (sf package)
- **Climate Data**: RDS format for time series arrays
- **Metadata**: JSON format for documentation
- **Performance**: Compressed binary formats for fast loading

### Computational Requirements
- **Processing Time**: ~30 seconds for full city visualization
- **Memory Usage**: ~100MB RAM for complete dataset
- **Storage**: ~50MB total data size per city
- **Network**: Optimized for web deployment with minimal bandwidth

### Reproducibility Standards
- **Version Control**: All processing scripts tracked in Git
- **Documentation**: Complete methodology documentation
- **Code Comments**: Inline documentation for all functions
- **Testing**: Unit tests for critical data processing functions

## References and Citations

### Primary Literature
1. TCCIP (2020). Taiwan Climate Change Projection Information and Adaptation Knowledge Platform. National Science and Technology Center for Disaster Reduction.

2. Donner, L. J., et al. (2011). The dynamical core, physical parameterizations, and basic simulation characteristics of the atmospheric component AM3 of the GFDL global coupled model CM3. Journal of Climate, 24(13), 3484-3519.

3. Riahi, K., et al. (2011). RCP 8.5—A scenario of comparatively high greenhouse gas emissions. Climatic Change, 109(1-2), 33-57.

4. Central Weather Bureau (2020). Meteorological Classification Standards. Taiwan Central Weather Bureau.

### Data Attribution
```
Data Source: Taiwan Climate Change Projection Information and Adaptation Knowledge Platform (TCCIP)
Climate Model: GFDL-CM3
Scenario: RCP8.5
Variable: Daily Maximum Temperature
Processing: Custom analysis for temperature threshold exceedance
Visualization: Interactive web dashboard (R Shiny)
Spatial Reference: WGS84 (EPSG:4326)
```

## Contact for Data Questions

For technical questions about the underlying climate data:
- **TCCIP Platform**: https://tccip.ncdr.nat.gov.tw/index_eng.aspx
- **National Science and Technology Center for Disaster Reduction**: NCDR official website

For questions about this specific implementation:
- **GitHub Repository**: https://github.com/MiaoChien0204/taiwan-climate-heat-dashboard
- **Issues**: Use repository issue tracker for technical questions
- **Project Maintainer**: Available through GitHub profile

---

*Last Updated: August 2025*
*Version: 1.0*
*Data Processing: R 4.0+, sf 1.0+, raster 3.0+*
