/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.seguridad;

public class ListaModulo {
  
    private String descripcion;
    private Integer secuencia;
     
    public ListaModulo ( String descripcion,
                         Integer secuencia)
    { 
        this.descripcion = descripcion;
        this.secuencia = secuencia;
    }

///////////////////////////////////////////////////////////////////////////////////    

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public Integer getSecuencia() {
        return secuencia;
    }

    public void setSecuencia(Integer secuencia) {
        this.secuencia = secuencia;
    }
    
}
