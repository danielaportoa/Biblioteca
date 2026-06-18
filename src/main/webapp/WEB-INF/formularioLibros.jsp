<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Formulario de Libro</title>
    <link rel="stylesheet" href="/style.css">
</head>
<body>
    <div class="contenedor">
        <h1>Registrar un nuevo Libro</h1>
        <p>Completa los campos para indexar la obra en el catálogo global:</p>
        
        <form action="/procesa/libro" method="POST">
            <div class="grupo-control">
                <label for="nombreLibro">Nombre del Libro:</label>
                <input type="text" id="nombreLibro" name="nombreLibro" required placeholder="Libro">
            </div>
            
            <div class="grupo-control">
                <label for="nombreAutor">Autor de la Obra:</label>
                <input type="text" id="nombreAutor" name="nombreAutor" required placeholder="Autor">
            </div>
            
            <br>
            <button type="submit">Guardar</button>
            <a href="/libros" style="margin-left: 15px;">
                <button type="button" class="btn-secundario">Cancelar</button>
            </a>
        </form>
    </div>
</body>
</html>