var dimension = [0, 0];
$(document).on("shiny:connected", function(e){
  dimension[0] = window.innerWidth;
  dimension[1] = window.innerHeight;
  console.log(dimension);
  Shiny.setInputValue("windowWidth", dimension[0])
});

