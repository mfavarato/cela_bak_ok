/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.general;

import datos.incidente.FloorFacadeLocal;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import fw1war.utiles.Utiles;
import java.text.SimpleDateFormat;
import java.util.List;
import javax.persistence.EntityManager;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class Floor {

    //Conexión
    Conexion conexion = new Conexion();
    //Facades
    FloorFacadeLocal floorFacadeLocal = conexion.lookupFloorFacadeLocal();
    //Entity
    private datos.incidente.Floor floor ;
    private List<datos.incidente.Floor> floors; 
    //otros
    private String modo = null;
    
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

    public Floor() {
    }

    public void cargaEditar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            if (cod == null) {
                floor = new datos.incidente.Floor();
                modo = "Nuevo";
            } else {
                floor = floorFacadeLocal.find(Integer.parseInt(cod));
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
            floor.setCodigo(request.getParameter("txt_floor_codigo"));
            floor.setDescripcion(request.getParameter("txt_floor_descripcion"));
            if (floor.getFloorId()== null || floor.getFloorId().equals("")) {
                floorFacadeLocal.create(floor);
                siguientePagina = "listaFloor.jsp?resultadoEditar=1";
            } else {
                floorFacadeLocal.edit(floor);
                siguientePagina = "listaFloor.jsp?resultadoEditar=2";
            }
            response.sendRedirect(siguientePagina);
        } catch (Exception ex) {
            request.setAttribute("mensaje", "ERROR: " + Utiles.getExceptionMessage(ex));
        }
    }

    public void procesaBorrar(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
        try {
            String cod = request.getParameter("cod");
            datos.incidente.Floor floorBorrar = floorFacadeLocal.find(cod);
            if (floorBorrar != null && floorBorrar.getFloorId()!= null && !floorBorrar.getFloorId().equals("")) {
                floorFacadeLocal.remove(floorBorrar);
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

    public datos.incidente.Floor getT_floor() {
        return floor;
    }

    public void setT_floor(datos.incidente.Floor floor) {
        this.floor = floor;
    }

    public String getModo() {
        return modo;
    }

    public void setModo(String modo) {
        this.modo = modo;
    }


    public void setT_floors(List<datos.incidente.Floor> floors) {
        this.floors = floors;
    }

    public List<datos.incidente.Floor> getFloors() {
        floors = floorFacadeLocal.findTodos(); // TODOS
        return floors;
    }

    public void setFloors(List<datos.incidente.Floor> floors) {
        this.floors = floors;
    }
    
}
