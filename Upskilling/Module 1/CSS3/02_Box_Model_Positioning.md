# Box Model & Positioning

## CSS Box Model

Every element consists of:

Content
Padding
Border
Margin

Example:

div{
    padding:20px;
    border:2px solid black;
    margin:20px;
}

------------------------------------------------

## Width & Height

div{
    width:300px;
    height:200px;
}

------------------------------------------------

## Display Property

block
inline
inline-block
none

Example:

span{
    display:block;
}

------------------------------------------------

## Position Property

static
relative
absolute
fixed
sticky

------------------------------------------------

## Relative

.box{
    position:relative;
    left:50px;
}

------------------------------------------------

## Absolute

.parent{
    position:relative;
}

.child{
    position:absolute;
    top:20px;
    right:20px;
}

------------------------------------------------

## Fixed

.navbar{
    position:fixed;
    top:0;
}

------------------------------------------------

## Z-Index

.card{
    z-index:10;
}