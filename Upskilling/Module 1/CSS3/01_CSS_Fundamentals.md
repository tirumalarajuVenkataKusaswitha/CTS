# CSS Fundamentals

## What is CSS?

CSS (Cascading Style Sheets) is used to style HTML elements.

Syntax:

selector {
    property: value;
}

Example:

h1 {
    color: blue;
    font-size: 30px;
}

------------------------------------------------

## Types of CSS

1. Inline CSS

<h1 style="color:red;">Hello</h1>

2. Internal CSS

<style>
h1{
    color:red;
}
</style>

3. External CSS

<link rel="stylesheet" href="style.css">

------------------------------------------------

## Selectors

Element Selector

p{
    color:green;
}

Class Selector

.title{
    color:blue;
}

ID Selector

#header{
    color:red;
}

Universal Selector

*{
    margin:0;
    padding:0;
}

Group Selector

h1,h2,h3{
    color:purple;
}

------------------------------------------------

## Colors

color: red;
color: rgb(255,0,0);
color: #ff0000;

------------------------------------------------

## Text Styling

text-align
text-transform
text-decoration
line-height
letter-spacing

Example:

p{
    text-align:center;
    line-height:1.5;
}

------------------------------------------------

## Fonts

font-family
font-size
font-weight
font-style

Example:

body{
    font-family:Arial;
}