<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Detalle del Libro</title>
    <link rel="stylesheet" href="/style.css">
</head>
<body>
    <div class="contenedor">
        <c:choose>
            <c:when test="${not empty autor}">
                <h1>Ficha Técnica</h1>
                <p><strong>Título del Libro:</strong> ${nombreLibro}</p>
                <p><strong>Autor Asignado:</strong> ${autor}</p>
            </c:when>
            <c:otherwise>
                <div class="alerta-error">
                    <p>El libro no se encuentra en nuestra lista.</p>
                </div>
            </c:otherwise>
        </c:choose>
        
        <br>
        <a href="/libros">
            <button class="btn-secundario">Volver al catálogo</button>
        </a>
    </div>
</body>
</html>