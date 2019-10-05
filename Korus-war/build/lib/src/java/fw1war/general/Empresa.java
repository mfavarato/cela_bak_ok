/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.general;

import datos.general.EmpresaFacadeLocal;
import datos.seguridad.Empresamodulo;
import datos.seguridad.EmpresamoduloFacadeLocal;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.naming.Context;
import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.persistence.EntityManagerFactory;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Carla
 */
public class Empresa {
    //Conexión
    Conexion conexion = new Conexion();

    //Facades
    EmpresaFacadeLocal empresaFacadeLocal = conexion.lookupEmpresaFacadeLocal();
    EmpresamoduloFacadeLocal empresamoduloFacadeLocal = conexion.lookupEmpresamoduloFacadeLocal();
    private List<datos.general.Empresa> empresas;
    private List<datos.seguridad.Empresamodulo> empresamodulos;
    private Empresamodulo empresamodulo;
    private datos.general.Empresa empresa;
    EntityManagerFactory emf = null;
    //otros
    private String modo = null;

    public Empresa() {
    }
    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            if (cod == null) {
                empresa = new datos.general.Empresa();
                modo = "Nuevo";
            } else {
                empresa = empresaFacadeLocal.findById(Integer.parseInt(cod));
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
            empresa.setNombre(request.getParameter("txt_nombre"));
            empresa.setBreve(request.getParameter("txt_breve"));
            empresa.setDireccion(request.getParameter("txt_direccion"));
            empresa.setLimite(Integer.parseInt(request.getParameter("txt_limite")));
            empresa.setHost(request.getParameter("txt_host"));
            empresa.setBasedatos(request.getParameter("txt_bd"));
            String[] items = request.getParameterValues("cmb_modulo");
            
            if (empresa.getEmpresaId()== null ||empresa.getEmpresaId().equals("")) {
                empresaFacadeLocal.create(empresa);
                siguientePagina = "listaEmpresa.jsp?resultadoEditar=1";
            } else {
                empresaFacadeLocal.edit(empresa);
                siguientePagina = "listaEmpresa.jsp?resultadoEditar=2";
            }
                // borra empresaModulos
                empresamoduloFacadeLocal.borraEmpresaModulo(empresa.getEmpresaId());
                // agrega empresaModulos
                if(items != null) {
                    empresamodulo = new Empresamodulo();
                    for(int i = 0; i < items.length; i++){
                        empresamodulo.setEmpresaId(empresa.getEmpresaId());
                        empresamodulo.setModuloId(Integer.parseInt(items[i]));
                        empresamoduloFacadeLocal.create(empresamodulo);
                    }
                }                
            
            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    public List<datos.general.Empresa> getEmpresas() {
       empresas= empresaFacadeLocal.findAll();
        return empresas;
    }
    public EmpresaFacadeLocal lookupEmpresaFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (EmpresaFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/EmpresaFacade!datos.general.EmpresaFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public datos.general.Empresa getEmpresa() {
        return empresa;
    }

    public void setEmpresa(datos.general.Empresa empresa) {
        this.empresa = empresa;
    }

}
