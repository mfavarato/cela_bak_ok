/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.general;

import datos.incidente.CategoriaFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.text.SimpleDateFormat;
import java.util.List;
import javax.persistence.EntityManager;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class Categoria {

    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    CategoriaFacadeLocal categoriaFacadeLocal = conexion.lookupCategoriaFacadeLocal();
    //Entity
    private datos.incidente.Categoria categoria ;
    private List<datos.incidente.Categoria> categorias; 
    //otros
    private String modo = null;
    private String cod = null;
    private String titulo = null;
    
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    public Categoria() {
    }

    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            cod = request.getParameter("cod");
            titulo = request.getParameter("titulo");
            if (cod == null) {
                categoria = new datos.incidente.Categoria();
                modo = "Nuevo";
            } else {
                categoria = categoriaFacadeLocal.find(Integer.parseInt(cod));
                modo = "Editar";
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "No es posible borrar el registro" );
        }
    }

    public void procesaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        String siguientePagina = "";
        try {
            //Atributos Simple
            categoria.setDescripcion(request.getParameter("txt_categoria_descripcion"));
            if (categoria.getCategoriaId()== null || categoria.getCategoriaId().equals("")) {
                categoriaFacadeLocal.create(categoria);
                siguientePagina = "listaCategoria.jsp?resultadoEditar=1";
            } else {
                categoriaFacadeLocal.edit(categoria);
                siguientePagina = "listaCategoria.jsp?resultadoEditar=2";
            }
            response.sendRedirect("listaCategoria.jsp?titulo="+titulo);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            datos.incidente.Categoria categoriaBorrar = categoriaFacadeLocal.find(cod);
            if (categoriaBorrar != null && categoriaBorrar.getCategoriaId()!= null && !categoriaBorrar.getCategoriaId().equals("")) {
                categoriaFacadeLocal.remove(categoriaBorrar);
                request.setAttribute("mensaje", "El tipo de documento fue eliminado");
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    public SimpleDateFormat getSdf() {
        return sdf;
    }

    public void setSdf(SimpleDateFormat sdf) {
        this.sdf = sdf;
    }

    public datos.incidente.Categoria getT_categoria() {
        return categoria;
    }

    public void setT_categoria(datos.incidente.Categoria categoria) {
        this.categoria = categoria;
    }

    public String getModo() {
        return modo;
    }

    public void setModo(String modo) {
        this.modo = modo;
    }


    public void setT_categorias(List<datos.incidente.Categoria> categorias) {
        this.categorias = categorias;
    }

    public List<datos.incidente.Categoria> getCategorias() {
        categorias = categoriaFacadeLocal.findAll(); // TODOS
        return categorias;
    }

    public void setCategorias(List<datos.incidente.Categoria> categorias) {
        this.categorias = categorias;
    }

    public String getTitulo() {
        return titulo;
    }

    public void setTitulo(String titulo) {
        this.titulo = titulo;
    }
    
}
