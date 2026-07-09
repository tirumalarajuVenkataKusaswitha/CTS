# Selectors & Events

## ID Selector

$("#demo")

------------------------------------------------

## Class Selector

$(".box")

------------------------------------------------

## Element Selector

$("p")

------------------------------------------------

## Multiple Selectors

$("h1,p")

------------------------------------------------

## Click Event

$("#btn").click(function(){

    alert("Clicked");

});

------------------------------------------------

## Double Click

$("#btn").dblclick(function(){

});

------------------------------------------------

## Mouse Events

mouseenter

mouseleave

hover

Example:

$("#box").hover(
function(){
    console.log("Inside");
},
function(){
    console.log("Outside");
}
);

------------------------------------------------

## Keyboard Events

keyup

keydown

keypress

------------------------------------------------

## Change Event

$("#course").change(function(){

    alert("Changed");

});

------------------------------------------------

## Submit Event

$("form").submit(function(){

    alert("Submitted");

});