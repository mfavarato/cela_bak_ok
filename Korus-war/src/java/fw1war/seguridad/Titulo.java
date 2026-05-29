/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.seguridad;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author user
 */
public  class Titulo {
    
public static String nombre; 
public String titulo; 

    public void cargaTitulo(HttpServletRequest request, HttpServletResponse response, HttpSession session) {        
         nombre=request.getParameter("titulo");
         titulo=request.getParameter("titulo");
    }
    public static String getNombre() {
        return nombre;
    }
    public String getTitulo() {
        return titulo;
    }
}
