# Effects and AJAX

## Hide

$("#box").hide();

------------------------------------------------

## Show

$("#box").show();

------------------------------------------------

## Toggle

$("#box").toggle();

------------------------------------------------

## Fade Effects

fadeIn()

fadeOut()

fadeToggle()

Example:

$("#box").fadeOut();

------------------------------------------------

## Slide Effects

slideDown()

slideUp()

slideToggle()

------------------------------------------------

## Animate

$("#box").animate({

    width:"300px",
    height:"300px"

});

------------------------------------------------

## AJAX

AJAX allows communication with server
without page refresh.

------------------------------------------------

## GET Request

$.get(
"url",
function(data){

    console.log(data);

}
);

------------------------------------------------

## POST Request

$.post(
"url",
{
    name:"Kushi"
},
function(response){

}
);

------------------------------------------------

## JSON API Example

$.get(
"https://jsonplaceholder.typicode.com/users",
function(data){

    console.log(data);

}
);