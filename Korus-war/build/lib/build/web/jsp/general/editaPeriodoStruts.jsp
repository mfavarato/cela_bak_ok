<%-- 
    Document   : editaPeriodo
    Created on : 19/10/2013, 11:34:43 AM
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
        <center><h2>Periodo <s:property value="modo"/></h2></center>
        <center><font color=red><strong><s:property value="mensaje"/></strong></font>
        <s:form action="procesaPeriodo.action" >
            <center>
                <table border="1" width="500px" class="tabla_detalle">
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Codigo</td>
                        <td><s:textfield  name="periodo.periodoId"/>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Desde</td>
                        <td><s:textfield  name="periodo.desde" />
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Hasta</td>
                        <td><s:textfield  name="periodo.hasta"/>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Estado :</td>
                        <td><s:select name="periodo.estado"  list= "# {'1':'Abierto', '2':'Cerrado'}"/>                                          
                </table>                
                <div><s:submit value="ACEPTAR" cssClass="aceptar" /></div>
            </center>
        </s:form>
    </body>
    <script type="text/javascript">
        function cancelar(){
            location.replace("listaPeriodo");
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
