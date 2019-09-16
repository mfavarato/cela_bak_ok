package fw1war.utiles;

import java.io.PrintWriter;
import java.io.StringWriter;
import java.text.DecimalFormat;
import java.text.NumberFormat;
import java.text.SimpleDateFormat;
import java.util.Locale;
/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

/**
 *
 * @author Mario
 */
public class Utiles {
    //NumberFormat formatter1 = new DecimalFormat("#,###,###");
    //Format formatter = new SimpleDateFormat("dd/MM/yyyy");
    // SimpleDateFormat simpleDateFormat = new SimpleDateFormat("dd/MM/yyyy HH:mm:ss.SSS");

    //NumberFormat formatter2 = new DecimalFormat("#,###,##0.00");

    //Utiles.numeroEntero
    static Locale locale = Locale.US;

    public static String numeroEntero(int numero) {
        return NumberFormat.getNumberInstance(locale).format(numero);
    }
    //Utiles.numeroDecimal

    public static String numeroDecimal(double numero) {
        return NumberFormat.getNumberInstance(locale).format(numero);
    }
    static NumberFormat formatterPorcentaje = new DecimalFormat("0.00");
    public static String numeroDecimalPorcentaje(double numero) {
        return formatterPorcentaje.format(numero).replace(",", ".");
    }
    //Utiles.getSimpleDateFormat()
    static SimpleDateFormat simpleDateFormat = new SimpleDateFormat("dd/MM/yyyy HH:mm:ss.SSS");

    public static SimpleDateFormat getSimpleDateFormat() {
        return simpleDateFormat;
    }


    static SimpleDateFormat simpleDateFormat2 = new SimpleDateFormat("dd/MM/yyyy");

    public static SimpleDateFormat getSimpleDateFormatReducido() {
        return simpleDateFormat2;
    }

     static SimpleDateFormat simpleDateFormat3 = new SimpleDateFormat("d/MM/yy HH:mm:ss");

    public static SimpleDateFormat getSimpleDateFormat3() {
        return simpleDateFormat3; 
    }

    public static String getExceptionMessage(Throwable e) {
        String sRet = "";
        Throwable cause = e;
        do {
            sRet += "[" + cause.getClass().getName() + "] ";
            sRet += cause.getMessage() + "\n";
            cause = cause.getCause();
        } while (cause != null);

//
//        StackTraceElement[] ste = e.getStackTrace();
//        for (int i = 0; i < ste.length; i++) {
//            StackTraceElement cause = ste[i];
//            sRet += "[" + cause.getClass().getName() + "] ";
//            //sRet += cause.getMessage() + "\n";
//        }

        return sRet;
    }

    public static String getStackTrace(Throwable t) {
        StringWriter sw = new StringWriter();
        PrintWriter pw = new PrintWriter(sw, true);
        t.printStackTrace(pw);
        pw.flush();
        sw.flush();
        return sw.toString();
    }

    public String compruebaNombreCampo(String nombre) {
        return nombre.trim().replace("(dd/mm/aaaa)", "").replace(" de ", "").replace("°", "").replace("º", "").replace(" ", "").replace("á", "a").replace("é", "e").replace("í", "i").replace("ó", "o").replace("ú", "u").replace("ñ", "nn").replace("Á", "A").replace("É", "E").replace("Í", "I").replace("Ó", "O").replace("Ú", "U").replace("Ñ", "NN").replace("(", "").replace(")", "").replace("/", "").replace(":", "").replace(".", "");
    }

    public String compruebaNombreArchivo(String nombre) {
        return nombre.trim().replace(" ", "_").replace("á", "a").replace("°", "").replace("º", "").replace("é", "e").replace("í", "i").replace("ó", "o").replace("ú", "u").replace("ñ", "nn").replace("Á", "A").replace("É", "E").replace("Í", "I").replace("Ó", "O").replace("Ú", "U").replace("Ñ", "NN").replace("(", "").replace(")", "").replace("/", "").replace(":", "");
    }

    public String nombreCampo(String nombre) {
        return nombre.trim().replace("(dd/mm/aaaa)", "").replace(" de ", "").replace("°", "").replace("º", "").replace(" ", "").replace("á", "a").replace("é", "e").replace("í", "i").replace("ó", "o").replace("ú", "u").replace("ñ", "nn").replace("Á", "A").replace("É", "E").replace("Í", "I").replace("Ó", "O").replace("Ú", "U").replace("Ñ", "NN").replace("(", "").replace(")", "").replace("/", "").replace(":", "").replace(".", "");
    }
}
