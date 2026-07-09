# Functions, Arrays and Objects

## Functions

function greet(){
    console.log("Hello");
}

greet();

------------------------------------------------

## Function with Parameters

function add(a,b){
    return a+b;
}

console.log(add(10,20));

------------------------------------------------

## Arrow Function

const multiply = (a,b) => a*b;

------------------------------------------------

## Arrays

let fruits = [
    "Apple",
    "Mango",
    "Orange"
];

------------------------------------------------

## Array Methods

push()

fruits.push("Banana");

pop()

fruits.pop();

shift()

unshift()

------------------------------------------------

## forEach()

fruits.forEach(function(item){
    console.log(item);
});

------------------------------------------------

## map()

let numbers=[1,2,3];

let result =
numbers.map(num => num*2);

------------------------------------------------

## filter()

let nums=[10,20,30];

let output=
nums.filter(num => num>15);

------------------------------------------------

## Objects

let student = {
    name:"Kushi",
    age:21,
    branch:"AIML"
};

console.log(student.name);

------------------------------------------------

## Object Methods

let person = {

    name:"John",

    greet:function(){
        console.log("Hello");
    }

};