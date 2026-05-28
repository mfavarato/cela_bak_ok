/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.util.List;
import javax.ejb.Local;

/**
 *
 * @author user
 */
@Local
public interface ListaIncidenteLocal {
    public List<Object[]> listaReportados();
    public List<Object[]> listaProgramar() ;
    public List<Object[]> listaConsultar() ;
    public List<Object[]> listaFinalizar() ;
    public List<Object[]> listaAnular() ;
    public List<Object[]> listaAtender() ;  
    public List<Object[]> listaAtenderAndroid(Integer ptovtaid) ; 
    public List<Object[]> listaDiagnosticados();
    public List<Object[]> listaAtendidos();
    public List<Object[]> exportarXLS() ; 
    public List<Object[]> exportarMaterialXLS() ; 
}
