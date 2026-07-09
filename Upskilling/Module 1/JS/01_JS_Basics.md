# JavaScript Basics

## What is JavaScript?

JavaScript is a scripting language used to make web pages interactive.

------------------------------------------------

## Variables

var name = "Kushi";
let age = 21;
const PI = 3.14;

Difference:

var   -> function scoped
let   -> block scoped
const -> cannot be reassigned

------------------------------------------------

## Data Types

String

let name = "John";

Number

let age = 20;

Boolean

let isActive = true;

Undefined

let x;

Null

let y = null;

Object

let student = {
    name:"John",
    age:20
};

Array

let marks = [90,95,80];

------------------------------------------------

## Operators

Arithmetic

+
-
*
/
%
**

Comparison

==
===
!=
>
<
>=
<=

Logical

&&
||
!

------------------------------------------------

## Conditional Statements

if(age >= 18){
    console.log("Adult");
}
else{
    console.log("Minor");
}

------------------------------------------------

## Switch

let day = 1;

switch(day){
    case 1:
        console.log("Monday");
        break;

    default:
        console.log("Invalid");
}

------------------------------------------------

## Loops

for

for(let i=1;i<=5;i++){
    console.log(i);
}

while

let i=1;

while(i<=5){
    console.log(i);
    i++;
}

do while

let j=1;

do{
    console.log(j);
    j++;
}
while(j<=5);