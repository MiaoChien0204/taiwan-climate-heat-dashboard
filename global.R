library(magrittr)
library(dplyr)
library(tidyr)
library(shiny)
library(shinyWidgets)
library(leaflet)
library(raster)
library(sf)
library(plotly)
library(sp)



#### Data ####
cityList0 = c("臺北市", "新北市", "桃園市", "臺中市", "臺南市", "高雄市")
cityList = c("雙北市", "桃園市", "臺中市", "臺南市", "高雄市")
targetName = "市場"
#target =readRDS("data/market.rds")
#target_point= st_as_sf(target, coords=c("lon", "lat"), crs=4326)
#rasterMap = readRDS("data/climate_data/最高溫36度以上日數/最高溫日數_36度_台北市_rcp85_GFDL-CM3.rds")


source("funcs.R")

# 起始年度
startYear = 1980

#時間軸最大Y
maxDay = 160

#### color schema ###

timeline_schema = c("#66C2A5", "#FC8D62", "#85BEE5", "#E78AC3", "#A6D854", "#FFD92F")
#colorset_gyorp = c("#31a549", "#fcff00", "#d49b02", "#b70202", "#5207db")
colorset_gyorp = c("#4dd181", "#fdee2b", "#ffb220", "#ff202a", "#551025")
#### Main Map ####

# new_point = getAllPointValue(rasterMap, target_point)


# getCityView = function(cityName){
#   view = switch(cityName,
#                 "臺北市" = list(lng = 121.55, lat = 25.05, zoom=13),
#                 "新北市" = list(lng = 121.56, lat = 25.08, zoom=12),
#                 "桃園市" = list(lng = 121.27, lat = 25, zoom=12),
#                 "臺中市" = list(lng = 120.68, lat = 24.20, zoom=12),
#                 "臺南市" = list(lng = 120.2, lat = 23.0, zoom = 12),
#                 "高雄市" = list(lng = 120.4, lat = 22.6, zoom=12)
#   )
#   view
# }
# 
# getCityMaxBounds = function(cityName){
#   view = switch(cityName,
#                 "臺北市" = list(lng1 = 121.46, lat1= 25.128, lng2=121.63, lat2=24.97, minZoom=12, maxZoom=10),
#                 "新北市" = list(lng1 = 121.40, lat1= 24.95, lng2=121.94, lat2=25.20, minZoom=11 ),
#                 "桃園市" = list(lng1 = 121.0, lat1= 25.10, lng2=121.47, lat2=24.75, minZoom=11 ),
#                 "臺中市" = list(lng1 = 120.48, lat1= 24.437, lng2=121.065, lat2=24.0, minZoom=11 ),
#                 "臺南市" = list(lng1 = 120.0, lat1= 23.4, lng2=120.61, lat2=22.90, minZoom=11 ),
#                 "高雄市" = list(lng1 = 120.14, lat1= 23.22, lng2=120.73, lat2=22.43, minZoom=11 )
#   )
#   view
# }



main_map = 
  leaflet() %>%
  addProviderTiles(provider = providers$CartoDB.DarkMatterNoLabels) %>% 
  addMapPane("mosaicPane", zIndex = 410) %>% 
  addMapPane("borderPane", zIndex = 420) 
  
  # main_map %>% 
  #   addPolygons(
  #     data = grids_vector,
  #     stroke = FALSE,
  #     color = "#DDDDDD",
  #     weight = 1,
  #     opacity = 0.1,
  #     dashArray = "1",
  #     fillOpacity = 1,
  #     fillColor = ~pal(get(paste0("X", selectedYear))),
  #     label = ~paste0(get(paste0("X", selectedYear)), " 天"),
  #     labelOptions = labelOptions(direction = 'top'),
  #     highlight = highlightOptions(
  #       stroke = TRUE,
  #       weight = 5,
  #       color = "grey",
  #       opacity = 0.9,
  #       dashArray = "3",
  #       fillOpacity = 1,
  #       bringToFront = FALSE
  #     ), 
  #     group = "mosaic",
  #     options = pathOptions(pane="mosaicPane")
  #   )  %>% 
  #   addPolygons(data = cityBound, color="white", 
  #               fill=FALSE,
  #               options = pathOptions(pane="borderPane")
  #   ) 



###### UI ######


getCityName = function(cName){
  cityName = switch( cName,
        "TP" = "雙北市",
        "TY" = "桃園市",
        "TC" = "臺中市",
        "TN" = "臺南市",
        "KS" = "高雄市"
  )
  cityName
}

getCityName0 = function(cName){
  cityName = switch( cName,
                     "TP" = "臺北市",
                     "NT" = "新北市",
                     "TY" = "桃園市",
                     "TC" = "臺中市",
                     "TN" = "臺南市",
                     "KS" = "高雄市"
  )
  cityName
}

ui_pickerInput = function(cName){
  
  cityName = getCityName(cName)
  
  div(class='selectionInput dropdownlist',
    selectInput(
        inputId = paste0("citySelection_", cName),
        label = "",
        width = '100%',
        multiple = FALSE,
        choices = cityList,
        selected = cityName,
        selectize= FALSE
    )
  )
}

ui_checkboxGroupInput = function(cName){
  
  cityName = getCityName0(cName)
  div(class='selectionInput btns',
    checkboxGroupButtons(
      inputId = paste0("citySelection2_", cName),
      label = 
        div(class=paste0("citySelection2_label"),
            HTML(
              paste0(
                "<div class='custom-label'>選擇城市</div>",
                '<div class="btn-group btn-group-toggle custom" role="group">
                    <button class="btn checkbtn btn-default">
                            全臺
                    </button>
                 </div>'
              ))),
      choices = cityList0,
      selected = cityName,
      checkIcon = list( yes = icon("ok", lib = "glyphicon"))

    )
  )
  
}


ui_sliderInput1 = function(cName){
  div(class="yearSelection",
      sliderInput(
        inputId=paste0("yearSelection_", cName), 
        label = div(class="yearSelection-label", "選擇年份"),
        min = startYear, max = 2100,
        value = startYear, 
        step = 5,
        sep = "",
        width = '100%',
        animate =  animationOptions(
            interval = 500, loop = FALSE,
            playButton = HTML("<span class='glyphicon glyphicon-play-circle'></span>")
        ) 
        
    )
  )
}


# ui_sliderInput2 = function(cName){
#   div(class="yearSelection",
#       sliderInput(
#         inputId=paste0("yearSelection2_", cName), 
#         label = div(class="yearSelection-label", "選擇年份"),
#         min = startYear, max = 2100,
#         value = 2100, 
#         step = 5,
#         sep = "",
#         width = '100%',
#         animate =  animationOptions(
#           interval = 150, loop = FALSE,
#           playButton = HTML("<span class='glyphicon glyphicon-play-circle'></span>")
#         )
#       ) 
#   )
# }


## BTN ###

ui_btn1 = function(cName){
  shinyWidgets::actionBttn(
                inputId = paste0("btn_map_", cName),
                label = "Map",
                style = "pill",
                color = "primary",
                size = "md"
            )
}

ui_btn2 = function(cName){
  shinyWidgets::actionBttn(
                inputId = paste0("btn_timeline_", cName),
                label = "Timeline",
                style = "pill",
                color = "primary",
                size = "md"
            )
}

main_title = function(){
  div(id='main-title',
    p("高溫風險圖")
  )
}


#id="description-map" / id="description-timeline"
content_map = function(cName, targetName){
  cityName = getCityName(cName)
  
  div(
    div(class="description desktop", id="description-map",
        tags$span(p(paste0("圖為",cityName,"自 ",startYear," 年起的高溫風險變化。"))),
        tags$span(p("2020年後的推估資料是採用「最不積極減碳情境 (RCP8.5)」下的推估結果。")),
        p("高溫採用中央氣象局定義之「地面最高氣溫上升至攝氏 36 度以上」。依據科技部 TCCIP 平台所提供的「每日高溫推估資料」，選用氣候模型 GFDL-CM3 數據呈現。"),
    ),
    div(class="description mobile", id="description-map",
        tags$span(p(paste0("圖為",cityName,"自 ",startYear," 年起的高溫風險變化。2020年後的推估資料是採用「最不積極減碳情境 (RCP8.5)」下的推估結果。"))),
        p("高溫採用中央氣象局定義之「地面最高氣溫上升至攝氏 36 度以上」。依據科技部 TCCIP 平台所提供的「每日高溫推估資料」，選用氣候模型 GFDL-CM3 數據呈現。")
    )
  )
  
}

content_timeline = function(cName, targetName){
  cityName = getCityName(cName)
  
  div(
    div(class="description desktop", id="description-timeline",
        tags$span(p(paste0("圖為",cityName,"自 ",startYear," 年起的高溫風險變化。"))),
        tags$span(p("2020年後的推估資料是採用「最不積極減碳情境 (RCP8.5)」下的推估結果。")),
        p("高溫採用中央氣象局定義之「地面最高氣溫上升至攝氏 36 度以上」。選用氣候模型 GFDL-CM3 數據呈現。依據科技部 TCCIP 平台所提供的「每日高溫推估資料」，選用氣候模型 GFDL-CM3 數據呈現。選用氣候模型 GFDL-CM3 數據呈現。")
    ),
    
    div(class="description mobile", id="description-timeline",
        tags$span(p(paste0("圖為",cityName,"自 ",startYear," 年起的高溫風險變化。2020年後的推估資料是採用「最不積極減碳情境 (RCP8.5)」下的推估結果。"))),
        p("高溫採用中央氣象局定義之「地面最高氣溫上升至攝氏 36 度以上」。選用氣候模型 GFDL-CM3 數據呈現。依據科技部 TCCIP 平台所提供的「每日高溫推估資料」，選用氣候模型 GFDL-CM3 數據呈現。選用氣候模型 GFDL-CM3 數據呈現。")
    )
  )
}


legend_map = function(){
  div(class="legend", id="legend-map",
    p("一年之中暴露在高溫的日數多寡"),
    img(id='legend-img', src="img/legend.png")
  )
}

note = function(targetName, rwd=c("desktop", "mobile")){
  
  div(class=paste0("description ", rwd), id='note-panel',
    tags$span(p("資料來源")),
    HTML("<p><a href='https://tccip.ncdr.nat.gov.tw/ds_01.aspx' target='_blank'>科技部「臺灣氣候變遷推估資訊與調適知識平台計畫」（TCCIP）/國家災害防救科技中心</a></p>")
    )
  
}


menuHTML = function(){
  HTML("<nav role='navigation'>
    <div id='menuToggle'>
      <!--
      A fake / hidden checkbox is used as click reciever,
    so you can use the :checked selector on it.
    -->
      <input type='checkbox' />
        
        <!--
        Some spans to act as a hamburger.
      
      They are acting like a real hamburger,
      not that McDonalds stuff.
      -->
        <span></span>
        <span></span>
        <span></span>
        
        <!--
        Too bad the menu has to be inside of the button
      but hey, it's pure CSS magic.
    -->
    <ul id='menu'>
      <a target='_self' href='https://miaochien.shinyapps.io/ccdashboard-rain/'><li>查看降雨趨勢圖</li></a>
      <a target='_self' href='https://cloud.greentw.greenpeace.org/petition-climate-emergency'><li>遊戲體驗</li></a>
      <a target='_self' href='https://change.greenpeace.org.tw/2020/petition/zh-TW.2020.climate.emergency.signup.mc/events-tpe.html'><li>極端氣候事件簿</li></a>
      <a target='_self' href='https://change.greenpeace.org.tw/2020/petition/zh-TW.2020.climate.emergency.signup.mc/sign.html'><li>加入連署</li></a>
    </ul>
  </div>
</nav>")
}

