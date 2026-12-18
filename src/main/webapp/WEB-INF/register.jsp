
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product Registration</title>

<style>

    body {
        font-family: Arial, sans-serif;
        background-color: #f4f6f9;
        margin: 0;
        padding: 40px;
    }

    .container {
        width: 400px;
        margin: 50px auto;
        background-color: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
    }

    h2 {
        text-align: center;
        color: #34495e;
        margin-bottom: 30px;
    }

    label {
        display: block;
        margin-bottom: 8px;
        color: #333;
        font-weight: bold;
    }

    input[type="text"],
    input[type="number"] {
        width: 100%;
        padding: 10px;
        margin-bottom: 20px;
        border: 1px solid #ccc;
        border-radius: 5px;
        box-sizing: border-box;
        font-size: 15px;
    }

    input:focus {
        outline: none;
        border-color: #3498db;
    }

    input[type="submit"] {
        width: 100%;
        padding: 12px;
        background-color: #34495e;
        color: white;
        border: none;
        border-radius: 5px;
        font-size: 16px;
        cursor: pointer;
    }

    input[type="submit"]:hover {
        background-color: #217dbb;
    }

</style>

</head>

<body>

    <div class="container">

        <h2>Product Registration</h2>

        <form action="save" method="post">

            <label>Product Name</label>
            <input type="text" name="name" placeholder="Enter product name" required>

            <label>Product Price</label>
            <input type="number" name="price" placeholder="Enter product price" required>

            <label>Product Quantity</label>
            <input type="number" name="quantity" placeholder="Enter product quantity" required>

            <input type="submit" value="Add Product">

        </form>

    </div>

</body>
</html>
