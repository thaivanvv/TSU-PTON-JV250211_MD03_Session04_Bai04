<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>List Product</title>
</head>
<body>
    <h1>Product list</h1>
    <form action="/productlist" method="get">
        <input value="text" name="searchProductName" placeholder="${searchProductName}">
        <button type="submit">Search</button>
    </form>

    <table border="1">
        <tr>
            <td>ID</td>
            <td>Name</td>
            <td>Price</td>
            <td>Quantity</td>
            <td>Desc</td>
        </tr>
        <c:forEach var="p" items="${products}" varStatus="loop">
            <tr>
                <td>${loop.index + 1}</td>
                <td>${p.name}</td>
                <td>${p.price}</td>
                <td>${p.quantity}</td>
                <td>${p.description}</td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
