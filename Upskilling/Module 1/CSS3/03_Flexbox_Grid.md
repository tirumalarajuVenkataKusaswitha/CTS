# Flexbox & Grid

## Flexbox

One-dimensional layout.

.container{
    display:flex;
}

------------------------------------------------

## Important Flex Properties

flex-direction
justify-content
align-items
flex-wrap
gap

Example:

.container{
    display:flex;
    justify-content:center;
    align-items:center;
    gap:20px;
}

------------------------------------------------

## Flex Direction

row
column
row-reverse
column-reverse

------------------------------------------------

## CSS Grid

Two-dimensional layout.

.container{
    display:grid;
}

------------------------------------------------

## Grid Columns

.container{
    display:grid;
    grid-template-columns:1fr 1fr 1fr;
}

------------------------------------------------

## Grid Gap

gap:20px;

------------------------------------------------

## Example

.container{
    display:grid;
    grid-template-columns:repeat(3,1fr);
    gap:15px;
}