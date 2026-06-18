package com.cl.controladores;

import java.util.HashMap;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class ControladorLibros {

    // Atributo
    private static HashMap<String, String> listaLibros = new HashMap<String, String>();

    // Constructor 
    public ControladorLibros() {
        listaLibros.put("Odisea", "Homero");    
        listaLibros.put("Don Quijote de la Mancha", "Miguel de Cervantes");
        listaLibros.put("El Código Da Vinci", "Dan Brown");     
        listaLibros.put("Alicia en el país de las maravillas", "Lewis Carroll");
        listaLibros.put("El Hobbit", "J.R.R. Tolkien");    
        listaLibros.put("El alquimista", "Paulo Coelho"); 
    }

    //Muestra todos los libros
    @GetMapping("/libros")
    public String obtenerTodosLosLibros(Model modelo) {
        modelo.addAttribute("listaLibros", listaLibros.keySet());
        return "libros";
    }

    //Muestra detalle de un libro
    @GetMapping("/libros/{nombre}")
    public String obtenerInformacionDeLibro(@PathVariable("nombre") String nombreLibro, Model modelo) {
        String autor = listaLibros.get(nombreLibro);
        
        modelo.addAttribute("nombreLibro", nombreLibro);
        modelo.addAttribute("autor", autor);
        
        return "detalleLibro";
    }

    //Formulario de creación
    @GetMapping("/libros/formulario")
    public String formularioLibro() {
        return "formularioLibros";
    }

    //Procesa los datos enviados
    @PostMapping("/procesa/libro")
    public String procesaLibro(
            @RequestParam("nombreLibro") String nombreLibro, 
            @RequestParam("nombreAutor") String nombreAutor) {
        
        // Agrega nuevo registro 
        listaLibros.put(nombreLibro, nombreAutor);
        
        return "redirect:/libros";
    }
}