library(shiny)

# Define server logic required to draw a histogram
shinyServer(function(session, input, output) {

    # input ------------------------------------------------------------------
    

    WindowWidth <- reactive({input$windowWidth})
    
    CitySelection_TP <- reactive({input$citySelection_TP})
    CitySelection2_TP <- reactive({input$citySelection2_TP})

    CitySelection_TY <- reactive({input$citySelection_TY})
    CitySelection2_TY <- reactive({input$citySelection2_TY})

    CitySelection_TC <- reactive({input$citySelection_TC})
    CitySelection2_TC <- reactive({input$citySelection2_TC})

    CitySelection_TN <- reactive({input$citySelection_TN})
    CitySelection2_TN <- reactive({input$citySelection2_TN})

    CitySelection_KS <- reactive({input$citySelection_KS})
    CitySelection2_KS <- reactive({input$citySelection2_KS})

    
    # main map ---------------------------------------------------------------
    output$map_TP <- renderLeaflet({
        cityName = CitySelection_TP()
        windowWidth = WindowWidth()
        if(is.null(cityName)) cityName = getCityName('TP')
        if(is.null(windowWidth)) windowWidth = 1200
        main_map %>% zoomCityBound(cityName, windowWidth) %>% addCityBound(cityName) %>% addMosaicMap(cityName, startYear)
    })  

    output$map_TY <- renderLeaflet({
        cityName = CitySelection_TY()
        windowWidth = WindowWidth()
        if(is.null(cityName)) cityName = getCityName('TY')
        if(is.null(windowWidth)) windowWidth = 1200
        main_map %>% zoomCityBound(cityName, windowWidth) %>% addCityBound(cityName) %>% addMosaicMap(cityName, startYear)
    })  

    output$map_TC <- renderLeaflet({
        cityName = CitySelection_TC()
        windowWidth = WindowWidth()
        if(is.null(cityName)) cityName = getCityName('TC')
        if(is.null(windowWidth)) windowWidth = 1200
        main_map %>% zoomCityBound(cityName, windowWidth) %>% addCityBound(cityName) %>% addMosaicMap(cityName, startYear)
    })  

    output$map_TN <- renderLeaflet({
        cityName = CitySelection_TN()
        windowWidth = WindowWidth()
        if(is.null(cityName)) cityName = getCityName('TN')
        if(is.null(windowWidth)) windowWidth = 1200
        main_map %>% zoomCityBound(cityName, windowWidth) %>% addCityBound(cityName) %>% addMosaicMap(cityName, startYear)
    })  

    output$map_KS <- renderLeaflet({
        cityName = CitySelection_KS()
        windowWidth = WindowWidth()
        if(is.null(cityName)) cityName = getCityName('KS')
        if(is.null(windowWidth)) windowWidth = 1200
        main_map %>% zoomCityBound(cityName, windowWidth) %>% addCityBound(cityName) %>% addMosaicMap(cityName, startYear)
    })  

    # map change --------------------------------------------------------------
    observeEvent(input$yearSelection_TP,{
        selectedYear = input$yearSelection_TP
        cityName = CitySelection_TP()
        if(is.null(cityName)) cityName = getCityName('TP')
        print(selectedYear)
        leafletProxy('map_TP') %>% addMosaicMap(cityName, selectedYear)
    })

    observeEvent(input$yearSelection_TY,{
        selectedYear = input$yearSelection_TY
        cityName = CitySelection_TY()
        if(is.null(cityName)) cityName = getCityName('TY')
        print(selectedYear)
        leafletProxy('map_TY') %>% addMosaicMap(cityName, selectedYear)
    })

    observeEvent(input$yearSelection_TC,{
        selectedYear = input$yearSelection_TC
        cityName = CitySelection_TC()
        if(is.null(cityName)) cityName = getCityName('TC')
        print(selectedYear)
        leafletProxy('map_TC') %>% addMosaicMap(cityName, selectedYear)
    })

    observeEvent(input$yearSelection_TN,{
        selectedYear = input$yearSelection_TN
        cityName = CitySelection_TN()
        if(is.null(cityName)) cityName = getCityName('TN')
        print(selectedYear)
        leafletProxy('map_TN') %>% addMosaicMap(cityName, selectedYear)
    })

    observeEvent(input$yearSelection_KS,{
        selectedYear = input$yearSelection_KS
        cityName = CitySelection_KS()
        if(is.null(cityName)) cityName = getCityName('KS')
        print(selectedYear)
        leafletProxy('map_KS') %>% addMosaicMap(cityName, selectedYear)
    })


    # plotly timeline -----------------------------------------------------    
    output$plot_timeline_TP <- renderPlotly({
        citySelected = CitySelection2_TP()
        selectedYear = 2100
        suppressWarnings(getTimelinePlotly(selectedCities = citySelected, selectedYear))
    })

    output$plot_timeline_TY <- renderPlotly({
        citySelected = CitySelection2_TY()
        selectedYear = 2100
        suppressWarnings(getTimelinePlotly(selectedCities = citySelected, selectedYear))
    })

    output$plot_timeline_TC <- renderPlotly({
        citySelected = CitySelection2_TC()
        selectedYear = 2100
        suppressWarnings(getTimelinePlotly(selectedCities = citySelected, selectedYear))
    })

    output$plot_timeline_TN <- renderPlotly({
        citySelected = CitySelection2_TN()
        selectedYear = 2100
        suppressWarnings(getTimelinePlotly(selectedCities = citySelected, selectedYear))
    })

    output$plot_timeline_KS <- renderPlotly({
        citySelected = CitySelection2_KS()
        selectedYear = 2100
        suppressWarnings(getTimelinePlotly(selectedCities = citySelected, selectedYear))
    })

    # btn control tabsetPanel -------------------------------------------------
    
    ### TP ###
    observeEvent(input$btn_map_TP, {
        updateTabsetPanel(session, "presentType_TP",
                          selected = "Map")
    })
    
    observeEvent(input$btn_timeline_TP, {
        updateTabsetPanel(session, "presentType_TP",
                          selected = "Timeline")
    })
    
    observeEvent(input$citySelection2_TP,{
        if(length(input$citySelection2_TP) > 2){
            updateCheckboxGroupButtons(session, "citySelection2_TP", selected= tail(input$citySelection2_TP, 2))
        }
    })

    ### TY ###
    observeEvent(input$btn_map_TY, {
        updateTabsetPanel(session, "presentType_TY",
                          selected = "Map")
    })
    
    observeEvent(input$btn_timeline_TY, {
        updateTabsetPanel(session, "presentType_TY",
                          selected = "Timeline")
    })
    
    observeEvent(input$citySelection2_TY,{
        if(length(input$citySelection2_TY) > 2){
            updateCheckboxGroupButtons(session, "citySelection2_TY", selected= tail(input$citySelection2_TY, 2))
        }
    })

    ### TC ###
    observeEvent(input$btn_map_TC, {
        updateTabsetPanel(session, "presentType_TC",
                          selected = "Map")
    })
    
    observeEvent(input$btn_timeline_TC, {
        updateTabsetPanel(session, "presentType_TC",
                          selected = "Timeline")
    })
    
    observeEvent(input$citySelection2_TC,{
        if(length(input$citySelection2_TC) > 2){
            updateCheckboxGroupButtons(session, "citySelection2_TC", selected= tail(input$citySelection2_TC, 2))
        }
    })

    ### TN ###
    observeEvent(input$btn_map_TN, {
        updateTabsetPanel(session, "presentType_TN",
                          selected = "Map")
    })
    
    observeEvent(input$btn_timeline_TN, {
        updateTabsetPanel(session, "presentType_TN",
                          selected = "Timeline")
    })
    
    observeEvent(input$citySelection2_TN,{
        if(length(input$citySelection2_TN) > 2){
            updateCheckboxGroupButtons(session, "citySelection2_TN", selected= tail(input$citySelection2_TN, 2))
        }
    })

    ### KS ###
    observeEvent(input$btn_map_KS, {
        updateTabsetPanel(session, "presentType_KS",
                          selected = "Map")
    })
    
    observeEvent(input$btn_timeline_KS, {
        updateTabsetPanel(session, "presentType_KS",
                          selected = "Timeline")
    })
    
    observeEvent(input$citySelection2_KS,{
        if(length(input$citySelection2_KS) > 2){
            updateCheckboxGroupButtons(session, "citySelection2_KS", selected= tail(input$citySelection2_KS, 2))
        }
    })



    # page control ------------------------------------------------------------    
    observe({
        query <- parseQueryString(session$clientData$url_search)

        #?location=NT
        location = query$location
        
        tryCatch({
            page = paste('tab', location, sep="-")
            updateTabsetPanel(session, inputId = "senario", selected = page)    
        }, error = function(e){
            message("沒有這個頁面")
        })
    })


})
