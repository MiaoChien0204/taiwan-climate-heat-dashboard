
# selectedCities = "臺北市"
# yearSelection2 = 2080
#getTimelinePlotly(c(cityList[4], cityList[5]), 2100)

getTimelinePlotly = function(selectedCities, yearSelection2){
  data = readRDS("data/climate_data/最高溫36度以上日數/timeline_data.rds") 
  
  
  dt_cities = 
    data$yearsDays_cities %>% mutate(cityColor = ifelse(cityName=="臺北市", timeline_schema[1],
                                                        ifelse(cityName=="新北市", timeline_schema[2],
                                                               ifelse(cityName=="桃園市", timeline_schema[3],
                                                                      ifelse(cityName=="臺中市", timeline_schema[4],
                                                                             ifelse(cityName=="臺南市", timeline_schema[5], timeline_schema[6])))))) %>% 
    dplyr::filter(cityName %in% selectedCities) %>% filter(year<=yearSelection2)
  
  dt_cities$cityName <- factor(dt_cities$cityName, levels = cityList0)
  
  dt_tw = data$yearDays_tw %>% filter(year<=yearSelection2)
  
  
  plot_ly(data = dt_cities, x=~year, y=~value, name = ~cityName,  mode = 'lines', type='scatter', 
          line = list(width=5, color=~cityColor, opacity = 0.6), opacity = 0.7,
          hovertemplate = paste("%{y:.1f}天")
          ) %>% 
    add_trace(data = dt_tw, x=~year, y=~value, name="全臺", mode='lines', type='scatter', line = list(width=5, opacity=0.6, color="#999")) %>% 
    layout(yaxis = list(
                title = "一年間高溫的天數", range = c(0, maxDay), rangemode="tozero",
                showgrid = T, gridcolor = "#b8c7ce14"
           ),
           xaxis = list(
             title="年份", range=c(startYear, 2100),
             showgrid = T, gridcolor = "#b8c7ce14"
           ),
           showlegend = FALSE,
           paper_bgcolor="#2C2C2C", plot_bgcolor='#2C2C2C',
           font = list(color='#777777', size=14, family='sans-serif'),
           hovermode = "x unified"
           )
  
}
  


##### map function ##############

# zoomToSelectedCity = function(map, cityName=cityList){
#   
#   view = getCityView(cityName)
#   bound = getCityMaxBounds(cityName)
#   
#   map %>% 
#     setView(lng=view$lng, lat=view$lat, zoom=view$zoom) %>% 
#     setMaxBounds(lng1=bound$lng1, lat1=bound$lat1, lng2=bound$lng2, lat2=bound$lat2)
#   
# }



#new_point = getAllPointValue(m1, market_point)
#new_point = getAllPointValue(rasterMap, target_point)
#selectedYear = 1960
# addPointYearColor = function(map, new_point, selectedYear){
#   
#   point_year = tryCatch({
#     new_point %>% dplyr::select(1,2,3,4,  paste0("X", selectedYear)) 
#   }, error=function(e){
#     new_point %>% dplyr::select(1,2,3,4, X1960) %>% mutate(X1960=0)
#   })
# 
#   
#   names(point_year)[5] <- "yearValue"
#   
#   #year_value = readRDS(paste0("data/legend_data/year_value_", cityName))
#   bin = c(0, 1, 7, 14, 30, 60, 90, 120, 400)
#   
#   
#   
#   pal = colorBin(circle_colorBin, point_year$yearValue, bins=bin)  
#   
#   
# 
#   map %>%
#     addProviderTiles(provider = providers$Stamen.TonerLite) %>% 
#     addCircleMarkers(
#       data=point_year, layerId=~id,
#       color=~pal(yearValue),
#       radius = 6, 
#       fillOpacity = 1, opacity = 1,
#       popup = ~paste0(name, ": ", yearValue, " 天"), 
#       group = "addYear"
#       # label = ~paste0(yearValue),
#       # labelOptions = labelOptions(noHide = T, direction = 'top')
#     )
#   
#   
#     
# }




##### test ########
# cityName = "高雄市"
# selectedYear = 2080

zoomCityBound = function(map, cityName, windowWidth){
  
  if(windowWidth>=1200){
    adj = -0.6  
  }else if(windowWidth<1200 & windowWidth>=767){
    adj = -1
  }else{
    adj = -1.5
  }
  
  message(paste0("screenWidth = ", windowWidth))
  message(paste0("adj = ", adj))
  
  zoomValue = switch(cityName,
                     "雙北市"=10.8 + adj,
                     "桃園市"=11 + adj,
                     "臺中市"=10.4 + adj,
                     "臺南市"=11 + adj,
                     "高雄市"=10.2 + adj
                     )
  
  map %>% 
    leaflet(options = leafletOptions(zoomControl = FALSE, dragging = FALSE, minZoom = zoomValue, maxZoom = zoomValue)) %>% 
    addProviderTiles(provider = providers$CartoDB.DarkMatterNoLabels) %>% 
    addMapPane("mosaicPane", zIndex = 410) %>% 
    addMapPane("borderPane", zIndex = 420) 
}

addCityBound = function(map, cityName){
  cityBound = readRDS(paste0("data/boundary/bound_", cityName, ".rds"))
  
  map %>% 
    addPolygons(data = cityBound, color="white", 
                fill=FALSE,
                options = pathOptions(pane="borderPane")
                ) 
}


addMosaicMap = function(map, cityName, selectedYear){ 
  grids_vector = readRDS(paste0("data/climate_data/mosaic/mosaicGrid_", cityName,".rds"))
  bins = c(seq(0, 120,by=10),999)
  values = grids_vector
  pal = colorBin(colorset_gyorp, values, bins=bins)  
  
  if(!paste0("X", selectedYear) %in% names(grids_vector)){
    selectedYear = 1975
  }
  
    #main_map %>% 
    map %>%
      #leaflet() %>% 
    addPolygons(
      data = grids_vector,
      stroke = FALSE,
      color = "#DDDDDD",
      weight = 1,
      opacity = 0.1,
      dashArray = "1",
      fillOpacity = 1,
      fillColor = ~pal(get(paste0("X", selectedYear))),
      label = ~paste0(get(paste0("X", selectedYear)), " 天"),
      labelOptions = labelOptions(direction = 'top'),
      highlight = highlightOptions(
        stroke = TRUE,
        weight = 5,
        color = "grey",
        opacity = 0.9,
        dashArray = "3",
        fillOpacity = 1,
        bringToFront = FALSE
      ), 
      group = "mosaic",
      options = pathOptions(pane="mosaicPane")
    )     #%>% addLegend(data=grids_vector, pal = pal, values = ~get(paste0("X", selectedYear)))
      
  
}


#newYearNames = seq(from=1980, to=2100, by=5) %>% paste0("X",.)

# 雙北市
# cityName = "雙北市"
# year = c(1980, 1985, 1990, 1995, 2000, 2005, 2011, 2014, 2022, 2025, 2029, 2037, 2041, 2045, 2053, 2057, 2062, 2065, 2070, 2075, 2080, 2084, 2088, 2095, 2099)
# year = paste0("X", year)
# 
# file = paste0("data/climate_data/mosaic/mosaicGrid_", cityName,".rds")
# grids_vector = readRDS(file)
# grids_vector %<>% mutate(X1980=X1981, X1985=X1981, X1990=X1981, X1995=X1981) %>% select(year, geometry)
# names(grids_vector) <-c(newYearNames, "geometry")
# saveRDS(grids_vector, file)

# cityName = "桃園市"
# year = c(1980, 1985, 1990, 1995, 2000, 2005, 2010, 2015, 2022, 2025, 2029, 2033, 2038, 2045, 2051, 2056, 2059, 2065, 2070, 2075, 2080, 2084, 2090, 2095, 2099)
# year = paste0("X", year)
# 
# file = paste0("data/climate_data/mosaic/mosaicGrid_", cityName,".rds")
# grids_vector = readRDS(file)
# grids_vector %<>% mutate(X1980=X1981, X1985=X1981, X1990=X1981, X1995=X1981) %>% select(year, geometry)
# names(grids_vector) <-c(newYearNames, "geometry")
# saveRDS(grids_vector, file)
# 
# 
# cityName = "臺中市"
# year = c(1980, 1985, 1990, 1995, 2000, 2005, 2010, 2015, 2022, 2025, 2029, 2036, 2038, 2045, 2051, 2056, 2061, 2065, 2070, 2075, 2080, 2085, 2090, 2095, 2100)
# year = paste0("X", year)
# 
# file = paste0("data/climate_data/mosaic/mosaicGrid_", cityName,".rds")
# grids_vector = readRDS(file)
# grids_vector %<>% mutate(X1980=X1981, X1985=X1981, X1990=X1981, X1995=X1981) %>% select(year, geometry)
# names(grids_vector) <-c(newYearNames, "geometry")
# saveRDS(grids_vector, file)
# 
# 
# cityName = "臺南市"
# year = c(1980, 1985, 1990, 1995, 2000, 2005, 2010, 2015, 2020, 2025, 2030, 2033, 2041, 2045, 2050, 2055, 2059, 2065, 2070, 2075, 2080, 2085, 2090, 2095, 2099)
# year = paste0("X", year)
# file = paste0("data/climate_data/mosaic/mosaicGrid_", cityName,".rds")
# grids_vector = readRDS(file)
# grids_vector %<>% mutate(X1980=X1981, X1985=X1981, X1990=X1981, X1995=X1981) %>% select(year, geometry)
# names(grids_vector) <-c(newYearNames, "geometry")
# saveRDS(grids_vector, file)
# 
# 
# cityName = "高雄市"
# year = c(1980, 1985, 1990, 1995, 2000, 2005, 2010, 2014, 2020, 2025, 2030, 2033, 2041, 2045, 2050, 2055, 2059, 2065, 2070, 2075, 2080, 2084, 2089, 2095, 2099)
# year = paste0("X", year)
# file = paste0("data/climate_data/mosaic/mosaicGrid_", cityName,".rds")
# grids_vector = readRDS(file)
# grids_vector %<>% mutate(X1980=X1981, X1985=X1981, X1990=X1981, X1995=X1981) %>% select(year, geometry)
# names(grids_vector) <-c(newYearNames, "geometry")
# saveRDS(grids_vector, file)

