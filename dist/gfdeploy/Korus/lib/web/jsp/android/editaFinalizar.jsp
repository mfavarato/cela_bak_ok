<%-- 
    Document   : edita 
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="ticket.action.TicketAction" %>

<jsp:useBean id="ticket"  scope="request" class="ticket.action.TicketAction" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />

<% ticket.cargaEditar(request, response, session);%>
<% ticket.procesaFinalizar(request, response, session);%>
<html>  
     <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
     </head>   
    <body>
        <font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
            <center>
                <table  CELLSPACING=40 cellpadding=20 border="2" width="100%">
                    <tr>                        
                        <td colspan="2" align="middle"  class='td_columna_derecha' ><font style="font-size:52px" >FINALIZAR INCIDENTE
                    <tr>
                        <td  colspan="2" ><font style="font-size:52px" >Trabajo realizado
                            <br><textarea required  style="font-size: 52pt"  rows="3" cols="32" id="txt_observaciones" name="txt_observaciones"/></textarea> 
                    <tr>
                        <td  colspan="2" ><font style="font-size:52px" >Subir Imagen Final
                            <input  style="font-size:52px"  type="file" id="fil_imagen" name="fil_imagen"  >                            
                    <tr>  
                        <td colspan="2" align="middle"><br><br>
                            <input  type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="font-size:52px; color:red"  onclick="$('#loading').show(); $('#mensaje').hide();  "/>
                            &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="SALIR" onclick='cancelar()' style="font-size:52px; color:blue" >
               </table>
            </center>
        </form>
    </body>
    <script type="text/javascript">
        function cancelar(){
            location.replace('listaFinalizar.jsp?ptoVtaId=${param.ptoVtaId}' );
        }
        
        function enviarFormulario(){ 
            var fecha1= document.getElementById("dat_fecha_prog").value;
            var fecha2= document.getElementById("dat_fecha_fin").value;
            var date1 = new Date(fecha1);
            var date2 = new Date(fecha2);
            if(date2 < date1) {
               alert('Fecha Final debe ser mayor o igual que fecha programada');
                return false;
            }            
            
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            submitFormCount=submitFormCount+1;
        }
    </script>    
</html>
