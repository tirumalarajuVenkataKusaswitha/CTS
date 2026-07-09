# DOM Manipulation

## What is DOM?

DOM = Document Object Model

JavaScript can access and modify HTML elements.

------------------------------------------------

## Selecting Elements

By ID

document.getElementById("demo");

By Class

document.getElementsByClassName("box");

By Tag

document.getElementsByTagName("p");

Modern Method

document.querySelector(".box");

document.querySelectorAll(".box");

------------------------------------------------

## Change Content

document.getElementById("demo")
.innerHTML = "Hello";

------------------------------------------------

## Change CSS

document.getElementById("demo")
.style.color = "red";

------------------------------------------------

## Events

onclick

<button onclick="show()">
Click
</button>

------------------------------------------------

function show(){
    alert("Button Clicked");
}

------------------------------------------------

## Event Listener

btn.addEventListener(
"click",
function(){
    alert("Clicked");
}
);

------------------------------------------------

## Create Elements

let p =
document.createElement("p");

p.innerText="New Paragraph";

document.body.appendChild(p);

------------------------------------------------

## Remove Element

element.remove();