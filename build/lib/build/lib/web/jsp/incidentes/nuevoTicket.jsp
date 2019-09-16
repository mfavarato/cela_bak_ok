<%-- 
    Document   : edita Nota de almacen
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
--%>
<%@ page contentType="text/html; charset=UTF-8"%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:useBean id="ticket"  scope="request" class= "ticket.action.TicketAction" />
<% ticket.procesaEditar(request, response, session);%>

<html>  
     <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    <body>
        <form action=""  method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
            <center>
                <table  CELLSPACING=10 cellpadding=12 border="2" width="100%">
                    <tr>                        
                        <td colspan="2"   class='td_columna_derecha' ><font style="font-size:42px; font-weight: bold"  color=#EFEFEF >1. Clase de Incidente
                    <tr>                        
                        <td >
                        <input  style="width: 10%;height: 4em;" type="radio" name="txt_clase" value="10" /><font style="font-size:52px" >Mantenimiento y Reparación
                        <br><br><input  style="width: 10%;height: 4em;" type="radio" name="txt_clase" value="30" /><font style="font-size:52px" >Pintura
                        <br><br><input  style="width: 10%;height: 4em;" type="radio" name="txt_clase" value="40" /><font style="font-size:52px" >Limpieza
                    <tr>  
                        <td colspan="2"     class='td_columna_derecha' ><font style="font-size:42px; font-weight: bold"  color=#EFEFEF >2. Descripción
                    <tr>  
                        <td  colspan="2" >
                        <textarea  style="font-size: 42pt" required rows="4" cols="40" id="txt_descripcion" name="txt_descripcion"/></textarea> 
                    <tr>  
                        <td  colspan="2"    class='td_columna_derecha' ><font style="font-size:42px; font-weight: bold"  color=#EFEFEF >3. Imagen
                    <tr>  
                        <td colspan="2" ><input  style="font-size:52px" type="file" id="imagen" name="imagen" >
                    <tr>  
                        <td colspan="2"   align="middle"><input  type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="font-size:52px; color:red"  onclick="$('#loading').show(); $('#mensaje').hide();  "/>
                            &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="font-size:52px; color:blue" >
               </table>
            </center>
        </form>
        <div id="loading" style="display:none"><center>
         &nbsp;&nbsp;<img src="../../images/enProceso.gif" height="40" width="40"  >
        </div>
    </body>
    <script type="text/javascript">
        function cancelar(){
            location.replace('listaIncidente.jsp?ptoVtaId=<c:out value="${sessionScope.ptoVtaId}"/>' );
           ${sessionScope.ptoVtaId}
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
