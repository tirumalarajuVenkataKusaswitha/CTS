# Responsive Design

## What is Responsive Design?

Making websites adapt to all screen sizes.

------------------------------------------------

## Viewport

<meta name="viewport"
content="width=device-width, initial-scale=1.0">

------------------------------------------------

## Media Queries

@media(max-width:768px){

    body{
        background:lightgray;
    }

}

------------------------------------------------

## Mobile First Approach

Design mobile layout first,
then scale upwards.

------------------------------------------------

## Responsive Images

img{
    max-width:100%;
    height:auto;
}

------------------------------------------------

## Responsive Grid

.container{
    display:grid;
    grid-template-columns:
    repeat(auto-fit,minmax(250px,1fr));
}

------------------------------------------------

## Units

px
%
em
rem
vw
vh

Preferred:

rem
%
vw
vh

------------------------------------------------

## CSS Variables

:root{
    --primary-color:#007bff;
}

button{
    background:var(--primary-color);
}