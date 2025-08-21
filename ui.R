library(shiny)
library(shinycssloaders)

# Define UI for application that draws a histogram
shinyUI(
    fluidPage( class='outer',
        tags$head(
            tags$link(rel = "stylesheet", type = "text/css", href = "custom555.css"),
            tags$script(src = "myscript.js"),
            tags$script(src = "thescript.js"),
            # font
            tags$link(href='https://cdn.jsdelivr.net/gh/vdustr/taipei-sans-tc/packages/core/dist/Regular/TaipeiSansTCBeta-Regular.css', rel='stylesheet'),
            #tags$link(href="https://fonts.googleapis.com/css2?family=Noto+Sans+TC&display=swap", rel="stylesheet"),
            
            
            tags$meta(charset="UTF-8"),
            tags$meta(`http-equiv`="pragma", content="no-cache"),
            tags$meta(`http-equiv`="Cache-Control", content="no-cache, must-revalidate"),
            tags$meta(`http-equiv`="expires", content="0"),
            
            
            tags$title("臺灣未來的高溫風險地圖"),
            
            tags$meta(name="title", content="臺灣未來的高溫風險地圖"),
            tags$meta(name="description", content="在氣候變遷之下，再不減低碳排放量的臺灣會有多熱呢？"),
            
            tags$meta(property="og:type", content="website"),
            tags$meta(property="og:url", content="https://miaochien.shinyapps.io/ccdashboard-housekeeper/"),
            tags$meta(property="og:description", content="在氣候變遷之下，再不減低碳排放量的臺灣會有多熱呢？"),
            tags$meta(property="og:image", content="https://storage.googleapis.com/shiny-for-gp/temperature-preview.png"),
            
            
            tags$meta(name="viewport", content="width=device-width, initial-scale=1.0")
        ),

        tabsetPanel(id='senario',
            tabPanel('tab-TP',
                fluidPage( class="inner",
                           menuHTML(),
                           # div(class='menu', 
                           #     div(class="menu-hamburger1"), div(class="menu-hamburger2"), div(class="menu-circle")
                           # ),
                    column(width=4, class="left-control-panel col-md-4 col-sm-12", 
                        div(class="block title",
                            div(class='block_logo',
                                img(class='logo', src="img/logo.png")
                            ),
                            main_title(),
                            conditionalPanel( class='conditionPanel-description', id='cond-description-map',
                                  condition = "input.presentType_TP=='Map'",
                                  content_map('TP', targetName)
                            ),
                            conditionalPanel( class='conditionPanel-description', id='cond-description-timeline',
                                  condition = "input.presentType_TP=='Timeline'",
                                  content_timeline('TP', targetName)
                            ),
                            
                        ),

                        div(class='block btn-inline',
                            ui_btn1('TP'), ui_btn2('TP')
                        ),
                        conditionalPanel( class='block conditionPanel-info',
                            condition = "input.presentType_TP=='Map'",
                            ui_pickerInput('TP'),
                            ui_sliderInput1('TP'),
                            legend_map()
                        ),
                        
                        conditionalPanel( class='block conditionPanel-info',
                            condition = "input.presentType_TP=='Timeline'",
                            ui_checkboxGroupInput('TP')
                        ),
                        div(class="block note",
                            note(targetName, "desktop")
                        )
                      
                    ),
                    column(width=8, class="right-control-panel col-md-8 col-sm-12", 
                        tabsetPanel( id="presentType_TP",
                            tabPanel("Map",
                                     div(id="theMap", 
                                         withSpinner(leafletOutput("map_TP"), type=5, color='green')
                                         
                                     )
                            ),
                            tabPanel("Timeline",
                                     div(id="theTimeline",
                                         withSpinner(plotlyOutput('plot_timeline_TP', width='95%', height='80vh'), type=5, color='green')
                                         
                                     )
                            )
                        ),
                        note(targetName, "mobile")
                        
                    )
                )            
            ), 
            tabPanel('tab-NT',
                fluidPage( class="inner",
                    column(width=4, class="left-control-panel col-md-4 col-sm-12", 
                        div(class="block title",
                            div(class='block_logo',
                                img(class='logo', src="img/logo.png")
                            ),
                            main_title(),
                            conditionalPanel( class='conditionPanel-description', id='cond-description-map',
                                  condition = "input.presentType_TP=='Map'",
                                  content_map('NT', targetName)
                            ),
                            conditionalPanel( class='conditionPanel-description', id='cond-description-timeline',
                                  condition = "input.presentType_NT=='Timeline'",
                                  content_timeline('NT', targetName)
                            ),
                            
                        ),

                        div(class='block btn-inline',
                            ui_btn1('NT'), ui_btn2('NT')
                        ),
                        conditionalPanel( class='block conditionPanel-info',
                            condition = "input.presentType_NT=='Map'",
                            ui_pickerInput('NT'),
                            ui_sliderInput1('NT'),
                            legend_map()
                        ),
                        
                        conditionalPanel( class='block conditionPanel-info',
                            condition = "input.presentType_NT=='Timeline'",
                            ui_checkboxGroupInput('NT')#,
                        ),
                        div(class="block note",
                            note(targetName, "desktop")
                        )
                      
                    ),
                    column(width=8, class="right-control-panel col-md-8 col-sm-12", 
                        tabsetPanel( id="presentType_NT",
                            tabPanel("Map",
                                     div(id="theMap", 
                                         leafletOutput("map_NT")
                                     )
                            ),
                            tabPanel("Timeline",
                                     div(id="theTimeline",
                                         plotlyOutput('plot_timeline_NT', width='95%', height='700px')
                                     )
                            )
                        ),
                        note(targetName, "mobile")
                        
                    )
                )            
         
            ), 
            tabPanel('tab-TY',
                fluidPage( class="inner",
                    column(width=4, class="left-control-panel col-md-4 col-sm-12", 
                        div(class="block title",
                            div(class='block_logo',
                                img(class='logo', src="img/logo.png")
                            ),
                            main_title(),
                            conditionalPanel( class='conditionPanel-description', id='cond-description-map',
                                  condition = "input.presentType_TY=='Map'",
                                  content_map('TY', targetName)
                            ),
                            conditionalPanel( class='conditionPanel-description', id='cond-description-timeline',
                                  condition = "input.presentType_TY=='Timeline'",
                                  content_timeline('TY', targetName)
                            ),
                            
                        ),

                        div(class='block btn-inline',
                            ui_btn1('TY'), ui_btn2('TY')
                        ),
                        conditionalPanel( class='block conditionPanel-info',
                            condition = "input.presentType_TY=='Map'",
                            ui_pickerInput('TY'),
                            ui_sliderInput1('TY'),
                            legend_map()
                        ),
                        
                        conditionalPanel( class='block conditionPanel-info',
                            condition = "input.presentType_TY=='Timeline'",
                            ui_checkboxGroupInput('TY')
                        ),
                        div(class="block note",
                            note(targetName, "desktop")
                        )
                      
                    ),
                    column(width=8, class="right-control-panel col-md-8 col-sm-12", 
                        tabsetPanel( id="presentType_TY",
                            tabPanel("Map",
                                     div(id="theMap", 
                                         leafletOutput("map_TY")
                                     )
                            ),
                            tabPanel("Timeline",
                                     div(id="theTimeline",
                                         plotlyOutput('plot_timeline_TY', width='95%', height='700px')
                                     )
                            )
                        ),
                        note(targetName, "mobile")
                        
                    )
                )            
          
            ), 
            tabPanel('tab-TC',
                fluidPage( class="inner",
                    column(width=4, class="left-control-panel col-md-4 col-sm-12", 
                        div(class="block title",
                            div(class='block_logo',
                                img(class='logo', src="img/logo.png")
                            ),
                            main_title(),
                            conditionalPanel( class='conditionPanel-description', id='cond-description-map',
                                  condition = "input.presentType_TC=='Map'",
                                  content_map('TC', targetName)
                            ),
                            conditionalPanel( class='conditionPanel-description', id='cond-description-timeline',
                                  condition = "input.presentType_TC=='Timeline'",
                                  content_timeline('TC', targetName)
                            ),
                            
                        ),

                        div(class='block btn-inline',
                            ui_btn1('TC'), ui_btn2('TC')
                        ),
                        conditionalPanel( class='block conditionPanel-info',
                            condition = "input.presentType_TC=='Map'",
                            ui_pickerInput('TC'),
                            ui_sliderInput1('TC'),
                            legend_map()
                        ),
                        
                        conditionalPanel( class='block conditionPanel-info',
                            condition = "input.presentType_TC=='Timeline'",
                            ui_checkboxGroupInput('TC')
                        ),
                        div(class="block note",
                            note(targetName, "desktop")
                        )
                      
                    ),
                    column(width=8, class="right-control-panel col-md-8 col-sm-12", 
                        tabsetPanel( id="presentType_TC",
                            tabPanel("Map",
                                     div(id="theMap", 
                                         leafletOutput("map_TC")
                                     )
                            ),
                            tabPanel("Timeline",
                                     div(id="theTimeline",
                                         plotlyOutput('plot_timeline_TC', width='95%', height='700px')
                                     )
                            )
                        ),
                        note(targetName, "mobile")
                        
                    )
                )            
           
            ), 
            tabPanel('tab-TN',
                fluidPage( class="inner",
                    column(width=4, class="left-control-panel col-md-4 col-sm-12", 
                        div(class="block title",
                            div(class='block_logo',
                                img(class='logo', src="img/logo.png")
                            ),
                            main_title(),
                            conditionalPanel( class='conditionPanel-description', id='cond-description-map',
                                  condition = "input.presentType_TN=='Map'",
                                  content_map('TN', targetName)
                            ),
                            conditionalPanel( class='conditionPanel-description', id='cond-description-timeline',
                                  condition = "input.presentType_TN=='Timeline'",
                                  content_timeline('TN', targetName)
                            ),
                            
                        ),

                        div(class='block btn-inline',
                            ui_btn1('TN'), ui_btn2('TN')
                        ),
                        conditionalPanel( class='block conditionPanel-info',
                            condition = "input.presentType_TN=='Map'",
                            ui_pickerInput('TN'),
                            ui_sliderInput1('TN'),
                            legend_map()
                        ),
                        
                        conditionalPanel( class='block conditionPanel-info',
                            condition = "input.presentType_TN=='Timeline'",
                            ui_checkboxGroupInput('TN')
                        ),
                        div(class="block note",
                            note(targetName, "desktop")
                        )
                      
                    ),
                    column(width=8, class="right-control-panel col-md-8 col-sm-12", 
                        tabsetPanel( id="presentType_TN",
                            tabPanel("Map",
                                     div(id="theMap", 
                                         leafletOutput("map_TN")
                                     )
                            ),
                            tabPanel("Timeline",
                                     div(id="theTimeline",
                                         plotlyOutput('plot_timeline_TN', width='95%', height='700px')
                                     )
                            )
                        ),
                        note(targetName, "mobile")
                        
                    )
                )            
           
            ), 
            tabPanel('tab-KS',
                fluidPage( class="inner",
                    column(width=4, class="left-control-panel col-md-4 col-sm-12", 
                        div(class="block title",
                            div(class='block_logo',
                                img(class='logo', src="img/logo.png")
                            ),
                            main_title(),
                            conditionalPanel( class='conditionPanel-description', id='cond-description-map',
                                  condition = "input.presentType_KS=='Map'",
                                  content_map('KS', targetName)
                            ),
                            conditionalPanel( class='conditionPanel-description', id='cond-description-timeline',
                                  condition = "input.presentType_KS=='Timeline'",
                                  content_timeline('KS', targetName)
                            ),
                            
                        ),

                        div(class='block btn-inline',
                            ui_btn1('KS'), ui_btn2('KS')
                        ),
                        conditionalPanel( class='block conditionPanel-info',
                            condition = "input.presentType_KS=='Map'",
                            ui_pickerInput('KS'),
                            ui_sliderInput1('KS'),
                            legend_map()
                        ),
                        
                        conditionalPanel( class='block conditionPanel-info',
                            condition = "input.presentType_KS=='Timeline'",
                            ui_checkboxGroupInput('KS')
                        ),
                        div(class="block note",
                            note(targetName, "desktop")
                        )
                      
                    ),
                    column(width=8, class="right-control-panel col-md-8 col-sm-12", 
                        tabsetPanel( id="presentType_KS",
                            tabPanel("Map",
                                     div(id="theMap", 
                                         leafletOutput("map_KS")
                                     )
                            ),
                            tabPanel("Timeline",
                                     div(id="theTimeline",
                                         plotlyOutput('plot_timeline_KS', width='95%', height='700px')
                                     )
                            )
                        ),
                        note(targetName, "mobile")
                        
                    )
                )            
             
            )
        )
    )
)
