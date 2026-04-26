<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

<meta charset="UTF-8">
<head>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet" 
href=https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">

<link rel="stylesheet"
href="https://fonts.googleapis.com/css2?family=Dancing+Script:wght@700&family=Indie+Flower&display=swap" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

<title> Home page </title>

<style>
* {
    margin: 0px;
    padding: 0px;
    box-sizing:border box;
   
}
h2{

    font-family: 'Indie Flower', serif;
    font-weight: bold;
    letter-spacing: 10px;
    font-size: 30px;
    border-radius: 20px 0px 20px 0px;
    animation-name: bg-color;
    animation-duration: 20s;
    animation-iteration-count: infinite;
    animation-timing-function: linear;
}

@keyframes bg-color {
    0% {
        background-color: black;
        color: yellow;
        box-shadow: 0px 0px 15px blue;
    }
    25% {
        background-color: darkred;
        color: white;
        box-shadow: 0px 0px 15px white;
    }
    50% {
        background-color: blueviolet;
        color: bisque;
        box-shadow:0px 0px 15px deepink;
    }
    75%{
    background-color:teal;
    color:red;
     box-shadow: 0px 0px 15px yellow;
    }
    
    100% {
        background-color: black;
        color: yellow;
        box-shadow: 0px 0px 15px blue;
    }
}

.display-6:hover {
    color: white;
    text-shadow: 5px 50px 10px black;
}

.bg-info {
    background: linear-gradient(45deg, teal, darkslategray);
}

input:hover {
    box-shadow: 0px 0px 15px darkslategray;
    border: 3px solid blue;
}

select:hover {
    box-shadow: 0px 0px 15px darkslategray;
    border: 3px solid blue;
}
</style>
</head>

<body>
<div class="col-12">
<h2 class="text-center ms-0"> <marquee> Welcome to global quest </marquee>
</h2>
</div>
<div class="container-fluid">
    <div class="row">
        <div class="col-md-4 bg-info animate__animated animate__backInRight" style="box-shadow: 0px 0px 15px black;">
            <p class="display-6 fw-bold text-center mb-0" style="font-family: 'Dancing Script', serif;"> Students Registration </p>
            <hr>
            <form action="/miniproject/SaveRecord">
                <div class="form-floating mb-3 mt-0">
                    <input type="text" placeholder="Student Id" id="sid" name="sid" class="form-control form-control-sm">
                    <label for="#sid" class="form-label"> Id </label>
                </div>

                <div class="form-floating mb-3">
                    <input type="text" placeholder="Student Name" id="fn" name="fn" class="form-control">
                    <label for="#fn" class="form-label"> Student Name </label>
                </div>
                
                <div class="mb-3">
                    <select name="gender" class="form-select">
                        <option value=""> -- Select Gender -- </option>
                        <option value="Male"> Male </option>
                        <option value="Female"> Female </option>
                    </select>
                </div>
                    
                <div class="mb-3">
                    <select name="city" class="form-select">
                        <option value=""> -- Select City -- </option>
                        <option value="Hyderabad"> Hyderabad </option>
                        <option value="Bangalore"> Bangalore </option>
                        <option value="Pune"> Pune </option>
                        <option value="Kadapa"> Kadapa </option>
                        <option value="Anantapur"> Anantapur </option>
                    </select>
                </div>

                <div class="mb-3">
                    <select name="course" class="form-select" id="course">
                        <option value=""> -- Select Course -- </option>
                        <option value="Java Fullstack"> Java Fullstack </option>
                        <option value="Testing"> Testing </option>
                        <option value="Front-End Technologies"> Front-End Technologies </option>
                        <option value="mysql"> Mysql </option>
                    </select>
                </div>

                <div class="form-floating mb-3">
                    <input type="text" placeholder="Amount to be paid" id="amount" name="amount" class="form-control" value="0">
                    <label for="#amount" class="form-label"> Amount to be Paid </label>
                </div>

                <div class="mt-4 d-grid gap-2">
                    <input type="submit" value="REGISTER" class="btn btn-outline-dark fs-5 fw-bold" style="letter-spacing: 4px;">
                </div>
            </form>
        </div>

        <div class="col-md-8">
           <img src="image2.webp" alt="hello image not available" width="100%">
        </div>
    </div>
</div>

<script>
let amountToBePaid = () => {
    let amountBox = document.querySelector("#amount");

    if (courseBox.value === "Java Fullstack") {
        amountBox.value = 25000;
    } else if (courseBox.value === "Testing") {
        amountBox.value = 15000;
    } else if (courseBox.value === "Front-End Technologies") {
        amountBox.value = 22000;
    } else if (courseBox.value === "mysql") {
        amountBox.value = 12000;
    } else if (courseBox.value === "Data Science") {
        amountBox.value = 23000;
    } else if (courseBox.value === "Data Analytics") {
        amountBox.value = 23000;
    } else {
        amountBox.value = 0;
    }
}

let courseBox = document.querySelector('#course');
courseBox.addEventListener("change", () => {
    amountToBePaid();
});
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>