package fw1war.general;

import datos.incidente.TipservFacadeLocal;
import datos.incidente.TipservMaterial;
import datos.incidente.TipservMaterialFacadeLocal;
import datos.incidente.TipservMaterialPK;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class TipServ {

    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    TipservFacadeLocal tipservFacadeLocal = conexion.lookupTipservFacadeLocal();
    TipservMaterialFacadeLocal tipservMaterialFacadeLocal = conexion.lookupTipservMaterialFacadeLocal();
    private datos.incidente.Tipserv tipserv ;
    private List<datos.incidente.Tipserv> tipservs; 
    private List<datos.incidente.TipservMaterial> tipservmaterials; 

    private String[] items = new String[5];  

    //otros
    private String modo = null;
    
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    private TipservMaterialPK tipservMaterialPK;
    private TipservMaterial tipservMaterial = null;

    public TipServ() {
    }

    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            if (cod == null) {
                tipserv = new datos.incidente.Tipserv();
                modo = "Nuevo";
            } else {
                tipservmaterials=tipservMaterialFacadeLocal.findByTipoId(Integer.parseInt(cod));
                int i = 0; 
                for (TipservMaterial material : tipservmaterials) { 
                 items[i]= material.getTipservMaterialPK().getCodprod();
                 i++;
                }
                tipserv = tipservFacadeLocal.find(Integer.parseInt(cod));
                modo = "Editar";
            }

        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR cargaEditar" );
        }
    }

    public void procesaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        String siguientePagina = "";
        try {
            //Atributos Simple
            tipserv.setDescripcion(request.getParameter("txt_tipserv_descripcion"));
            tipserv.setClaseId(new datos.incidente.Clase(Integer.parseInt(request.getParameter("cmb_clase"))));
            tipserv.setPrioridadId(Integer.parseInt(request.getParameter("txt_tipserv_prioridad")));
            tipserv.setPrecio(Float.parseFloat(request.getParameter("txt_tipserv_precio")));
            tipserv.setDiagnostico(Float.parseFloat(request.getParameter("txt_precio_diagnostico")));
            items = request.getParameterValues("cmb_material");           
            
            if (tipserv.getTipServId()== null || tipserv.getTipServId().equals("")) {
                tipservFacadeLocal.create(tipserv);
                siguientePagina = "listaTipo.jsp?resultadoEditar=1";
            } else {
                tipservFacadeLocal.edit(tipserv);
                siguientePagina = "listaTipo.jsp?resultadoEditar=2";
            }
            // borra materiales
            tipservMaterialFacadeLocal.borraMateriales(tipserv.getTipServId());
            // crea materiales
            if(items != null) {
                for(int i = 0; i < items.length; i++){
                    tipservMaterialPK = new TipservMaterialPK ( tipserv.getTipServId(),items[i]);
                    tipservMaterial= new TipservMaterial(tipservMaterialPK);
                    tipservMaterialFacadeLocal.create(tipservMaterial);
                }
            }

            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR procesaEditar: " + Utiles.getExceptionMessage(ex));
        }
    }

    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            datos.incidente.Tipserv tipservBorrar = tipservFacadeLocal.find(cod);
            if (tipservBorrar != null && tipservBorrar.getTipServId()!= null && !tipservBorrar.getTipServId().equals("")) {
                tipservFacadeLocal.remove(tipservBorrar);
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

    public datos.incidente.Tipserv getT_tipserv() {
        return tipserv;
    }

    public void setT_tipserv(datos.incidente.Tipserv tipserv) {
        this.tipserv = tipserv;
    }

    public String getModo() {
        return modo;
    }

    public void setModo(String modo) {
        this.modo = modo;
    }


    public void setT_tipservs(List<datos.incidente.Tipserv> tipservs) {
        this.tipservs = tipservs;
    }

    public List<datos.incidente.Tipserv> getTipservs() {
        tipservs = tipservFacadeLocal.findAll(); // TODOS
        return tipservs;
    }

    public void setTipservs(List<datos.incidente.Tipserv> tipservs) {
        this.tipservs = tipservs;
    }

    public String[] getItems() {
        return items;
    }

    public void setItems(String[] items) {
        this.items = items;
    }
}
