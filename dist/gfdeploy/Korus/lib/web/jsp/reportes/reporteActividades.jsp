<%-- 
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

            
<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body>
    <br><center><h2>Reporte de Actividades<c:out value="${periodo.modo}"/></h2></center>
    
        <form action="${pageContext.request.contextPath}/JasperPdfReporte" onsubmit="return enviarFormulario();">
            <center>
                <table border="1" width="520px" class="tabla_detalle">
                    <tr>
                        <td class='td_columna_derecha' >
                        <label for="FromDate"> Desde:</label>
                        <input required type="date" id="desde" name="desde" />    

                        <label for="FromDate"> Hasta:</label>
                        <input type="date" id="hasta" name="hasta" />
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
            var fecha1= document.getElementById("desde").value;
            var fecha2= document.getElementById("hasta").value;
            var date1 = new Date(fecha1);
            var date2 = new Date(fecha2);
            if(date2 < date1) {
               alert('Fecha Final debe ser mayor o igual que fecha inicial');
                return false;
            }            
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            submitFormCount=submitFormCount+1;
            return true;
        }
    </script>    
</html>


