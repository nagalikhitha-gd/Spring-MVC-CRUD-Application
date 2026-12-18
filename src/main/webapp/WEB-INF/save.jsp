
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product Saved Successfully</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #dbeafe, #e0e7ff);
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.container {
    width: 420px;
    background-color: white;
    padding: 40px 30px;
    text-align: center;
    border-radius: 15px;
    box-shadow: 0px 8px 25px rgba(0,0,0,0.12);
}

.success-icon {
    width: 75px;
    height: 75px;
    background-color: #d1fae5;
    color: #059669;
    border-radius: 50%;
    font-size: 45px;
    line-height: 75px;
    margin: 0 auto 20px;
}

h2 {
    color: #1e293b;
    margin-bottom: 12px;
    font-size: 25px;
}

p {
    color: #64748b;
    font-size: 15px;
    margin-bottom: 30px;
}

.btn {
    display: block;
    width: 100%;
    padding: 13px;
    background-color: #2563eb;
    color: white;
    text-decoration: none;
    border-radius: 7px;
    font-size: 16px;
    font-weight: bold;
    transition: 0.3s;
}

.btn:hover {
    background-color: #1d4ed8;
    transform: translateY(-2px);
}

</style>
</head>

<body>

<div class="container">

    <div class="success-icon">&#10003;</div>

    <h2>Product Saved Successfully!</h2>

    <p>Your product details have been successfully saved to the database.</p>

    <a href="ins" class="btn">+ Add Another Product</a>

</div>

</body>
</html>
