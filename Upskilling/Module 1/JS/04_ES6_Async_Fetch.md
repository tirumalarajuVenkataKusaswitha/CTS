# ES6, Async JavaScript and Fetch API

## Template Literals

let name = "Kushi";

console.log(
`Welcome ${name}`
);

------------------------------------------------

## Destructuring

const student = {
    name:"Kushi",
    age:21
};

const {name,age}
= student;

------------------------------------------------

## Spread Operator

const arr1=[1,2];
const arr2=[...arr1,3,4];

------------------------------------------------

## Rest Operator

function sum(...nums){
    return nums.reduce(
        (a,b)=>a+b
    );
}

------------------------------------------------

## Promises

const promise =
new Promise(
(resolve,reject)=>{

resolve("Success");

});

------------------------------------------------

promise.then(
result=>{
console.log(result);
}
);

------------------------------------------------

## Async Await

async function getData(){

    return "Hello";

}

------------------------------------------------

## Fetch API

fetch(
"https://jsonplaceholder.typicode.com/users"
)
.then(response =>
response.json()
)
.then(data =>
console.log(data)
);

------------------------------------------------

## Local Storage

localStorage.setItem(
"name",
"Kushi"
);

localStorage.getItem(
"name"
);

localStorage.removeItem(
"name"
);