<%-- 
    Document   : edita Nota de almacen
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
--%>
<%@ page contentType="text/html; charset=UTF-8"%>

<%@taglib prefix="s" uri="/struts-tags"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body>
        <center><h2>Nota de Almacen <s:property value="modo"/></h2></center>
        <center><font color=red><strong><s:property value="mensaje"/></strong></font>
        
        <s:form action="procesaNota.action" >
            <center>
                <table border="1" width="800px" class="tabla_detalle">
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Almacen</td>
                        <td><s:select name="almacen" list="almacenes" listKey="codAlm" listValue="nomAlm"/>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Clase y Tipo de Movimiento</td>
                        <td><s:doubleselect name="primeraLista"     list="mapaValores.keySet()" 
                                            doubleName="segundalista" doubleList="mapaValores.get(top)" />                        
                    <tr>  
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Numero</td>
                        <td><s:textfield  name="numero"/>                     
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Clase y Tipo de Movimiento</td>
                        <td><s:doubleselect name="primera"  list="#resultado.keys" listValue="#resultado[top]"
                                       doubleName="segunda" doubleList="#resultado2[top]" doubleListKey="key" doubleListValue="value"/>                        
                    </tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Fecha</td>
                        <td><s:textfield  name="fecha"/>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Pedido</td>
                        <td><s:textfield  name="pedido"/>
                    </tr>
                </table>
                <div><s:submit value="ACEPTAR" cssClass="aceptar" /></div>
            </center>
        </s:form>
    </body>
    <script type="text/javascript">
        function cancelar(){
            location.replace("listaNota.action");
        }
        function enviarFormulario(){
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            $('txt_modulo_descripcion').value=trim($('txt_modulo_descripcion').value);
            if($('txt_modulo_descripcion').value==''){
                alert('Ingrese la descripción del modulo.');
                $('txt_modulo_descripcion').focus();
                $('txt_modulo_descripcion').select();
                return false;
            }           
            submitFormCount=submitFormCount+1;
            return true;
        }
    </script>    
</html>
