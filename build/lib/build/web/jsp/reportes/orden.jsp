<%-- 
    Document   : edita Nota de almacen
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

<jsp:useBean id="mensaje" scope="request" class= "java.lang.String" />
<jsp:useBean id="ptovta"   scope="request" class= "fw1war.general.PtoVta" />
<jsp:useBean id="periodo"  scope="request" class= "fw1war.general.Periodo" />
<jsp:useBean id="ticket"  scope="request" class= "ticket.action.TicketAction" />

            
<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body>
    <br><center><h2>Imprimir Orden de Trabajo<c:out value="${periodo.modo}"/></h2></center>
        <form action="${pageContext.request.contextPath}/JasperPdfOrden" >
            <center>
                <table border="1" width="420px" class="tabla_detalle">
                    <tr>
                        <td class='td_columna_derecha' >
                        Turno 1<input type="radio" id="turno" name="turno" value="1"   />
                        &nbsp;&nbsp;Turno 2<input type="radio" id="turno" name="turno" value="2"     />
                        &nbsp;&nbsp;Turno 3<input type="radio" id="turno" name="turno"  value="3"    />
                    <tr>
                        <td class='td_columna_derecha' >
                        <label > Fecha de Programación :</label>
                        &nbsp;&nbsp;<input required type="date" id="fecprog" name="fecprog" onchange="orden(this);"/><br>
                        <generalFiles:TagFileOrden fecha="fecprog" responsable="cmb_responsable" />                            
                    <tr>
                        <td class='td_columna_derecha' >
                        <label> Responsable :</label>&nbsp;&nbsp;                        
                        <%-- Responsabe--%> 
                        <select required id="cmb_responsable" name="cmb_responsable" >
                        </select>
                    <tr>
                        <td align="middle">
                        <input  type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="font-size:18px; color:red"  onclick="$('#loading').show(); $('#mensaje').hide();  "/>
                        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="font-size:18px; color:blue" >

                    </tr>
                </table>
            </center>
        </form>
        <div id="loading" style="display:none"><center>
         &nbsp;&nbsp;<img src="../../images/enProceso.gif" height="40" width="40"  >
        </div>
    <script type="text/javascript">
        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
           ${sessionScope.ptoVtaId}
        }
        function enviarFormulario(){            
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            submitFormCount=submitFormCount+1;
            return true;
        }
    </script>    
</html>


