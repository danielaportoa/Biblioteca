<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Catálogo de Libros</title>
    <link rel="stylesheet" href="/style.css">
</head>
<body>
    <div class="contenedor">
        <h1>Catálogo de Libros Disponibles</h1>
        <p>Selecciona un título para auditar sus especificaciones o autoría:</p>
        
        <ul>
            <c:forEach var="libro" items="${listaLibros}">
                <li>
                    <a href="/libros/${libro}">${libro}</a>
                </li>
            </c:forEach>
        </ul>
        
        <br>
        <a href="/libros/formulario">
            <button>Registrar un nuevo libro</button>
        </a>
    </div>
</body>
</html>