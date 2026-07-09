# jQuery Basics

## What is jQuery?

jQuery is a fast, lightweight JavaScript library that simplifies:

- DOM Manipulation
- Event Handling
- AJAX
- Animations

------------------------------------------------

## Why jQuery?

Before jQuery:

document.getElementById("demo").innerHTML = "Hello";

Using jQuery:

$("#demo").html("Hello");

------------------------------------------------

## Include jQuery

<script src=
"https://code.jquery.com/jquery-3.7.1.min.js">
</script>

------------------------------------------------

## Document Ready

$(document).ready(function(){

    console.log("Page Loaded");

});

Shortcut:

$(function(){

    console.log("Ready");

});

------------------------------------------------

## Syntax

$(selector).action();

Example:

$("p").hide();

------------------------------------------------

## Common Selectors

$("#id")

$(".class")

$("tag")

$("div p")

------------------------------------------------

## Example

$("#title").text("Welcome");