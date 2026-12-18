
<%@page import="com.jsp.Entity.Product"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product Details</title>

<style>

    body {
        font-family: Arial, sans-serif;
        background-color: #f4f6f9;
        margin: 0;
        padding: 40px;
    }

    h2 {
        text-align: center;
        color: #333;
        margin-bottom: 30px;
    }

    table {
        width: 80%;
        margin: auto;
        border-collapse: collapse;
        background-color: white;
        box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
        border-radius: 8px;
        overflow: hidden;
    }

    th {
        background-color: #34495e;
        color: white;
        padding: 15px;
        text-align: center;
    }

    td {
        padding: 12px;
        text-align: center;
        border-bottom: 1px solid #ddd;
        color: #333;
    }

    tr:nth-child(even) {
        background-color: #f2f2f2;
    }

    tr:hover {
        background-color: #e3f2fd;
    }

    a {
        text-decoration: none;
        background-color: #3498db;
        color: white;
        padding: 7px 16px;
        border-radius: 5px;
        font-size: 14px;
    }

    a:hover {
        background-color: #217dbb;
    }

</style>

</head>

<body>

    <h2>Product Details</h2>

    <table border="2">

        <tr>
            <th>Id</th>
            <th>Name</th>
            <th>Price</th>
            <th>Quantity</th>
            <th>Edit</th>
            <th>Delete</th>
        </tr>

        <%
            List<Product> plist =
                (List<Product>) request.getAttribute("p");

            if(plist != null)
            {
                for(Product p : plist)
                {
        %>

        <tr>
            <td><%=p.getId()%></td>
            <td><%=p.getName()%></td>
            <td><%=p.getPrice()%></td>
            <td><%=p.getQuantity()%></td>
            <td>
                <a href="edit/<%=p.getId()%>">Edit</a>
            </td>
            <td>
               <a href="delete/<%=p.getId()%>">Delete</a>
            </td>
        </tr>

        <%
                }
            }
        %>

    </table>

</body>
</html>
