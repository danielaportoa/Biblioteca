# Libros y Autores 

Un sistema dinámico de gestión e indexación de obras literarias desarrollado en Java utilizando **Spring Tool Suite (STS)**. La aplicación implementa el patrón arquitectónico **MVC (Modelo-Vista-Controlador)** para procesar solicitudes HTTP de tipo `GET` y `POST`, renderizar interfaces dinámicas mediante **JSP** y **JSTL**, y aplicar estilos visuales centralizados a través de una hoja de estilos CSS estática.

## Objetivos
* **Implementar el Patrón Arquitectónico MVC:**
* **Manejo de Rutas POST y Formularios:** 
* **Aplicar el Patrón Redirect-After-Post:** 
* **Manipulación de Colecciones Dinámicas:** 

## 📂 Arquitectura del Proyecto

La estructura de carpetas y paquetes dentro de STS se organiza de la siguiente manera para garantizar que el motor de renderizado y el servidor Apache Tomcat integrado localicen correctamente los recursos:

```text
LibrosYAutores/
├── src/main/java/
│   ├── com.amancay/
│   │   └── LibrosYAutoresApplication.java       
│   └── com.amancay.controladores/
│       └── ControladorLibros.java               
└── src/main/resources/
    ├── application.properties                  
    └── static/
        └── estilos.css                          
└── src/main/webapp/
    └── WEB-INF/
        ├── libros.jsp                          
        ├── detalleLibro.jsp                    
        └── formularioLibros.jsp                 
