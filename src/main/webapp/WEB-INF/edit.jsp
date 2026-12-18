
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Product</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #dbeafe, #e0e7ff);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.container {
    width: 430px;
    background-color: white;
    padding: 35px;
    border-radius: 15px;
    box-shadow: 0px 8px 25px rgba(0,0,0,0.12);
}

h2 {
    text-align: center;
    color: #1e293b;
    margin-bottom: 30px;
    font-size: 26px;
}

label {
    display: block;
    color: #334155;
    font-weight: bold;
    margin-bottom: 8px;
}

input[type="text"],
input[type="number"] {
    width: 100%;
    padding: 12px;
    margin-bottom: 20px;
    border: 1px solid #cbd5e1;
    border-radius: 7px;
    font-size: 15px;
    outline: none;
    transition: 0.3s;
}

input[type="text"]:focus,
input[type="number"]:focus {
    border-color: #2563eb;
    box-shadow: 0 0 5px rgba(37,99,235,0.2);
}

input[type="submit"] {
    width: 100%;
    padding: 13px;
    background-color: #2563eb;
    color: white;
    border: none;
    border-radius: 7px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

input[type="submit"]:hover {
    background-color: #1d4ed8;
    transform: translateY(-2px);
}

</style>
</head>

<body>

<div class="container">

    <h2>Edit Product Details</h2>

    <form action="${pageContext.request.contextPath}/update" method="post">

        <input type="hidden" name="id" value="${product.id}">

        <label>Product Name</label>
        <input type="text" name="name" value="${product.name}" required>

        <label>Product Price</label>
        <input type="number" name="price" value="${product.price}" step="any" min="0" required>
  
        <label>Product Quantity</label>
        <input type="number" name="quantity" value="${product.quantity}" min="0" required>

        <input type="submit" value="Update Product">

    </form>

</div>

</body>
</html>
