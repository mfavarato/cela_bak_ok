
/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.mantenimiento;

import datos.incidente.ListaIncidenteLocal;
import fw1war.utiles.Conexion;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.FillPatternType;
import org.apache.poi.ss.usermodel.IndexedColors;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

/**
 *
 * @author david
 */
public class ExportaXLS  extends HttpServlet    {
    Conexion conexion = new Conexion();
    //Facades
    ListaIncidenteLocal exportarExcel = conexion.lookupListaIncidenteLocal();
    private List<Object[]> hoja;

    protected void doGet(HttpServletRequest request, HttpServletResponse response, Row fila) throws ServletException, IOException {
    hoja=exportarExcel.exportarXLS();
            
    //Facades
        // Creamos el archivo donde almacenaremos la hoja
        // de calculo, recuerde usar la extension correcta,
        // en este caso .xlsx
        File archivo = new File("reporte.xlsx");
        // Creamos el libro de trabajo de Excel formato OOXML
        Workbook workbook = new XSSFWorkbook();

        // La hoja donde pondremos los datos
        Sheet pagina = workbook.createSheet("Reporte de incidentes");

        // Creamos el estilo paga las celdas del encabezado
        CellStyle style = workbook.createCellStyle();
        // Indicamos que tendra un fondo azul aqua
        // con patron solido del color indicado
        style.setFillForegroundColor(IndexedColors.AQUA.getIndex());

        String[] titulos = {"Local", //0
            "Cliente",  //1
            "Marca",    //2
            "Ticket",   //3
            "Incidencia",//4
            "Registro", //5
            "Atencion", //6
            "Fin",      //7
            "Descripcion",//8
            "Usuario",  //9
            "Actividad",//10
            "Cantidad", //11
            "Fecha",    //12
            "Estado"   //13
        };
        // Creamos el encabezado
        fila = pagina.createRow(0);
        for (int i = 0; i < titulos.length; i++) {
            // Creamos una celda en esa fila, en la posicion 
            // indicada por el contador del ciclo
            Cell celda = fila.createCell(i);
            celda.setCellStyle(style);
            celda.setCellValue(titulos[i]);
        }        
        Double[] datos = {1.0, 10.0, 45.5, 25.50};
        for (int i = 1; i < hoja.size(); i++) {
            // Creamos una fila
            fila = pagina.createRow(i);
            // Y colocamos los datos en esa fila
            for (int j = 0; j < hoja.get(i).length; i++) {
                // Creamos una celda en esa fila, en la
                // posicion indicada por el contador del ciclo
                Cell celda = fila.createCell(i);
                celda.setCellValue(datos[i]);
            }
        }        
        // Ahora guardaremos el archivo
        try {
            // Creamos el flujo de salida de datos,
            // apuntando al archivo donde queremos 
            // almacenar el libro de Excel
            FileOutputStream salida = new FileOutputStream(archivo);
            // Almacenamos el libro de 
            // Excel via ese 
            // flujo de datos
            workbook.write(salida);
            // Cerramos el libro para concluir operaciones
            //workbook.close();
        } catch (FileNotFoundException ex) {
            //LOGGER.log(Level.SEVERE, "Archivo no localizable en sistema de archivos");
        } catch (IOException ex) {
            //LOGGER.log(Level.SEVERE, "Error de entrada/salida");
        }
    }

}