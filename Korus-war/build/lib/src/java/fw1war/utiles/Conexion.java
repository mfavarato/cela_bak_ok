/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.utiles;
import datos.existencias.T_MAEALMFacadeLocal;
import datos.existencias.T_MAEPROFacadeLocal;
import datos.existencias.T_MOVEXIFacadeLocal;
import datos.existencias.T_NECESIDADFacadeLocal;
import datos.existencias.T_NOTCABFacadeLocal;
import datos.existencias.T_NOTDETFacadeLocal;
import datos.existencias.T_PEDCABFacadeLocal;
import datos.existencias.T_PEDDETFacadeLocal;
import datos.existencias.T_PEDFACFacadeLocal;
import datos.existencias.T_TIPPROFacadeLocal;
import datos.general.EmpresaFacadeLocal;
import datos.general.PeriodoFacadeLocal;
import datos.general.T_CLAMOVFacadeLocal;
import datos.general.T_PERIODOFacadeLocal;
import datos.general.T_TABDETFacadeLocal;
import datos.general.T_TABSECFacadeLocal;
import datos.general.T_TIPMOVFacadeLocal;
import datos.general.UbigeoFacadeLocal;
import datos.incidente.CategoriaFacadeLocal;
import datos.incidente.CentroFacadeLocal;
import datos.incidente.ClaseFacadeLocal;
import datos.incidente.EstadoFacadeLocal;
import datos.incidente.FloorFacadeLocal;
import datos.incidente.ImagenesFacadeLocal;
import datos.incidente.IncidenciaFacadeLocal;
import datos.incidente.ListaIncidenteLocal;
import datos.incidente.LotecabFacadeLocal;
import datos.incidente.LotedetFacadeLocal;
import datos.incidente.PlanCabFacadeLocal;
import datos.incidente.PlanDetFacadeLocal;
import datos.incidente.PtovtaFacadeLocal;
import datos.incidente.RoomFacadeLocal;
import datos.incidente.TicketActividadFacadeLocal;
import datos.incidente.TicketEstadoFacadeLocal;
import datos.incidente.TicketFacadeLocal;
import datos.incidente.TicketMaterialFacadeLocal;
import datos.incidente.TipservFacadeLocal;
import datos.incidente.TipservMaterialFacadeLocal;
import datos.seguridad.EmpresamoduloFacadeLocal;
import datos.seguridad.ModuloFacadeLocal;
import datos.seguridad.OpcionFacadeLocal;
import datos.seguridad.ParametroFacadeLocal;
import datos.seguridad.RolFacadeLocal;
import datos.seguridad.RolopcionFacadeLocal;
import datos.seguridad.UsuarioFacadeLocal;
import datos.seguridad.UsuarioempresaFacadeLocal;
import datos.seguridad.UsuariorolFacadeLocal;
import datos.ventas.T_VTAPEDIDOFacadeLocal;
import fw1war.seguridad.Login;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.naming.Context;
import javax.naming.InitialContext;
import javax.naming.NamingException;

public class Conexion {

    T_PEDFACFacadeLocal t_PEDFACFacade = lookupT_PEDFACFacadeLocal();

    T_PEDDETFacadeLocal t_PEDDETFacade = lookupT_PEDDETFacadeLocal();

    T_PEDCABFacadeLocal t_PEDCABFacade = lookupT_PEDCABFacadeLocal();

    ImagenesFacadeLocal imagenesFacade = lookupImagenesFacadeLocal();

    LotedetFacadeLocal lotedetFacade = lookupLotedetFacadeLocal();

    LotecabFacadeLocal lotecabFacade = lookupLotecabFacadeLocal();

    UsuarioempresaFacadeLocal usuarioempresaFacade = lookupUsuarioempresaFacadeLocal();

    EmpresamoduloFacadeLocal empresamoduloFacade = lookupEmpresamoduloFacadeLocal();

    TipservMaterialFacadeLocal tipservMaterialFacade = lookupTipservMaterialFacadeLocal();

    PlanDetFacadeLocal planDetFacade = lookupPlanDetFacadeLocal();

    PlanCabFacadeLocal planCabFacade = lookupPlanCabFacadeLocal();

    UbigeoFacadeLocal ubigeoFacade = lookupUbigeoFacadeLocal();

    ListaIncidenteLocal listaIncidente = lookupListaIncidenteLocal();

    IncidenciaFacadeLocal incidenciaFacade = lookupIncidenciaFacadeLocal();

    TicketActividadFacadeLocal ticketActividadFacade = lookupTicketActividadFacadeLocal();


    PeriodoFacadeLocal periodoFacade = lookupPeriodoFacadeLocal();

    private String ciaName= Login.getCiaName();
    EmpresaFacadeLocal empresaFacade = lookupEmpresaFacadeLocal();    
    TicketMaterialFacadeLocal ticketMaterialFacade = lookupTicketMaterialFacadeLocal();
    T_TIPPROFacadeLocal t_TIPPROFacade = lookupT_TIPPROFacadeLocal();
    T_MOVEXIFacadeLocal t_MOVEXIFacade = lookupT_MOVEXIFacadeLocal();
    T_TIPMOVFacadeLocal t_TIPMOVFacade = lookupT_TIPMOVFacadeLocal();
    T_CLAMOVFacadeLocal t_CLAMOVFacade = lookupT_CLAMOVFacadeLocal();
    T_VTAPEDIDOFacadeLocal t_VTAPEDIDOFacade = lookupT_VTAPEDIDOFacadeLocal();
    T_TABSECFacadeLocal t_TABSECFacade = lookupT_TABSECFacadeLocal();
    T_NOTDETFacadeLocal t_NOTDETFacade = lookupT_NOTDETFacadeLocal();
    T_NOTCABFacadeLocal t_NOTCABFacade = lookupT_NOTCABFacadeLocal();
    T_MAEALMFacadeLocal t_MAEALMFacade = lookupT_MAEALMFacadeLocal();
    T_MAEPROFacadeLocal t_MAEPROFacade = lookupT_MAEPROFacadeLocal();
    T_PERIODOFacadeLocal t_PERIODOFacade = lookupT_PERIODOFacadeLocal();
    T_NECESIDADFacadeLocal t_NECESIDADFacade = lookupT_NECESIDADFacadeLocal();
    T_TABDETFacadeLocal t_TABDETFacade = lookupT_TABDETFacadeLocal();
    TicketEstadoFacadeLocal ticketEstadoFacade = lookupTicketEstadoFacadeLocal();
    RoomFacadeLocal roomFacade = lookupRoomFacadeLocal();
    FloorFacadeLocal floorFacade = lookupFloorFacadeLocal();
    CentroFacadeLocal centroFacade = lookupCentroFacadeLocal();
    CategoriaFacadeLocal categoriaFacade = lookupCategoriaFacadeLocal();
    ClaseFacadeLocal claseFacade = lookupClaseFacadeLocal();
    PtovtaFacadeLocal ptovtaFacade = lookupPtovtaFacadeLocal();
    TipservFacadeLocal tipservFacade = lookupTipservFacadeLocal();
    EstadoFacadeLocal estadoFacade = lookupEstadoFacadeLocal();
    TicketFacadeLocal ticketFacade = lookupTicketFacadeLocal();
    UsuariorolFacadeLocal usuariorolFacade = lookupUsuariorolFacadeLocal();
    UsuarioFacadeLocal usuarioFacade = lookupUsuarioFacadeLocal();
    RolopcionFacadeLocal rolopcionFacade = lookupRolopcionFacadeLocal();
    RolFacadeLocal rolFacade = lookupRolFacadeLocal();
    ParametroFacadeLocal parametroFacade = lookupParametroFacadeLocal();
    OpcionFacadeLocal opcionFacade = lookupOpcionFacadeLocal();
    ModuloFacadeLocal moduloFacade = lookupModuloFacadeLocal();
//
     
    public UsuarioFacadeLocal lookupUsuarioFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (UsuarioFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/UsuarioFacade!datos.seguridad.UsuarioFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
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



    public T_TABDETFacadeLocal lookupT_TABDETFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (T_TABDETFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/T_TABDETFacade!datos.general.T_TABDETFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    
    public ModuloFacadeLocal lookupModuloFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (ModuloFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/ModuloFacade!datos.seguridad.ModuloFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public OpcionFacadeLocal lookupOpcionFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (OpcionFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/OpcionFacade!datos.seguridad.OpcionFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public ParametroFacadeLocal lookupParametroFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (ParametroFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/ParametroFacade!datos.seguridad.ParametroFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public RolFacadeLocal lookupRolFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (RolFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/RolFacade!datos.seguridad.RolFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public RolopcionFacadeLocal lookupRolopcionFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (RolopcionFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/RolopcionFacade!datos.seguridad.RolopcionFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }
    public UsuariorolFacadeLocal lookupUsuariorolFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (UsuariorolFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/UsuariorolFacade!datos.seguridad.UsuariorolFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }



    public EstadoFacadeLocal lookupEstadoFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (EstadoFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/EstadoFacade!datos.incidente.EstadoFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public TicketFacadeLocal lookupTicketFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (TicketFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/TicketFacade!datos.incidente.TicketFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public TipservFacadeLocal lookupTipservFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (TipservFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/TipservFacade!datos.incidente.TipservFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public PtovtaFacadeLocal lookupPtovtaFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (PtovtaFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/PtovtaFacade!datos.incidente.PtovtaFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public ClaseFacadeLocal lookupClaseFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (ClaseFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/ClaseFacade!datos.incidente.ClaseFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public CategoriaFacadeLocal lookupCategoriaFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (CategoriaFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/CategoriaFacade!datos.incidente.CategoriaFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public CentroFacadeLocal lookupCentroFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (CentroFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/CentroFacade!datos.incidente.CentroFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public FloorFacadeLocal lookupFloorFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (FloorFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/FloorFacade!datos.incidente.FloorFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public RoomFacadeLocal lookupRoomFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (RoomFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/RoomFacade!datos.incidente.RoomFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public TicketEstadoFacadeLocal lookupTicketEstadoFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (TicketEstadoFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/TicketEstadoFacade!datos.incidente.TicketEstadoFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }
    public T_NECESIDADFacadeLocal lookupT_NECESIDADFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (T_NECESIDADFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/T_NECESIDADFacade!datos.existencias.T_NECESIDADFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public T_PERIODOFacadeLocal lookupT_PERIODOFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (T_PERIODOFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/T_PERIODOFacade!datos.general.T_PERIODOFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public T_MAEPROFacadeLocal lookupT_MAEPROFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (T_MAEPROFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/T_MAEPROFacade!datos.existencias.T_MAEPROFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public T_MAEALMFacadeLocal lookupT_MAEALMFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (T_MAEALMFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/T_MAEALMFacade!datos.existencias.T_MAEALMFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public T_NOTCABFacadeLocal lookupT_NOTCABFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (T_NOTCABFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/T_NOTCABFacade!datos.existencias.T_NOTCABFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public T_NOTDETFacadeLocal lookupT_NOTDETFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (T_NOTDETFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/T_NOTDETFacade!datos.existencias.T_NOTDETFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public T_TABSECFacadeLocal lookupT_TABSECFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (T_TABSECFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/T_TABSECFacade!datos.general.T_TABSECFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public T_VTAPEDIDOFacadeLocal lookupT_VTAPEDIDOFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (T_VTAPEDIDOFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/T_VTAPEDIDOFacade!datos.ventas.T_VTAPEDIDOFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

     public T_CLAMOVFacadeLocal lookupT_CLAMOVFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (T_CLAMOVFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/T_CLAMOVFacade!datos.general.T_CLAMOVFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

     public T_TIPMOVFacadeLocal lookupT_TIPMOVFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (T_TIPMOVFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/T_TIPMOVFacade!datos.general.T_TIPMOVFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public T_MOVEXIFacadeLocal lookupT_MOVEXIFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (T_MOVEXIFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/T_MOVEXIFacade!datos.existencias.T_MOVEXIFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public T_TIPPROFacadeLocal lookupT_TIPPROFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (T_TIPPROFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/T_TIPPROFacade!datos.existencias.T_TIPPROFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public TicketMaterialFacadeLocal lookupTicketMaterialFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (TicketMaterialFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/TicketMaterialFacade!datos.incidente.TicketMaterialFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public PeriodoFacadeLocal lookupPeriodoFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (PeriodoFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/PeriodoFacade!datos.general.PeriodoFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public TicketActividadFacadeLocal lookupTicketActividadFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (TicketActividadFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/TicketActividadFacade!datos.incidente.TicketActividadFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public IncidenciaFacadeLocal lookupIncidenciaFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (IncidenciaFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/IncidenciaFacade!datos.incidente.IncidenciaFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public ListaIncidenteLocal lookupListaIncidenteLocal() {
        try {
            Context c = new InitialContext();
            return (ListaIncidenteLocal) c.lookup("java:global/Korus/Korus-ejb/ListaIncidente!datos.incidente.ListaIncidenteLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public UbigeoFacadeLocal lookupUbigeoFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (UbigeoFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/UbigeoFacade!datos.general.UbigeoFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public PlanCabFacadeLocal lookupPlanCabFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (PlanCabFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/PlanCabFacade!datos.incidente.PlanCabFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public PlanDetFacadeLocal lookupPlanDetFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (PlanDetFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/PlanDetFacade!datos.incidente.PlanDetFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public TipservMaterialFacadeLocal lookupTipservMaterialFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (TipservMaterialFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/TipservMaterialFacade!datos.incidente.TipservMaterialFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public EmpresamoduloFacadeLocal lookupEmpresamoduloFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (EmpresamoduloFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/EmpresamoduloFacade!datos.seguridad.EmpresamoduloFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public UsuarioempresaFacadeLocal lookupUsuarioempresaFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (UsuarioempresaFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/UsuarioempresaFacade!datos.seguridad.UsuarioempresaFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public LotecabFacadeLocal lookupLotecabFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (LotecabFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/LotecabFacade!datos.incidente.LotecabFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public LotedetFacadeLocal lookupLotedetFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (LotedetFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/LotedetFacade!datos.incidente.LotedetFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public ImagenesFacadeLocal lookupImagenesFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (ImagenesFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/ImagenesFacade!datos.incidente.ImagenesFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public T_PEDCABFacadeLocal lookupT_PEDCABFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (T_PEDCABFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/T_PEDCABFacade!datos.existencias.T_PEDCABFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public T_PEDDETFacadeLocal lookupT_PEDDETFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (T_PEDDETFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/T_PEDDETFacade!datos.existencias.T_PEDDETFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }

    public T_PEDFACFacadeLocal lookupT_PEDFACFacadeLocal() {
        try {
            Context c = new InitialContext();
            return (T_PEDFACFacadeLocal) c.lookup("java:global/Korus/Korus-ejb/T_PEDFACFacade!datos.existencias.T_PEDFACFacadeLocal");
        } catch (NamingException ne) {
            Logger.getLogger(getClass().getName()).log(Level.SEVERE, "exception caught", ne);
            throw new RuntimeException(ne);
        }
    }
}
