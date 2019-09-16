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

<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />
<jsp:useBean id="enviar"  scope="request" class="fw1war.general.EmailAttachmentSender" />
<c:if test="${not empty param.btn_aceptar}">
        <% enviar.sendmail(request, response, session);%>
</c:if>
            
<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body>
    <br><center><h2>Solicitar Autorizacion por Email<c:out value="${periodo.modo}"/></h2></center>
        <form action=""  id="form_anuncio" name="form_anuncio" method="post" onsubmit="return enviarFormulario();" >
            <center>
                <table border="1" width="500px" class="tabla_detalle">
                    </tr>
                        <td colspan=2 align="center"> 
                        <input  type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="font-size:18px; color:red"  onclick="$('#loading').show(); $('#mensaje').hide();  "/>
                        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="font-size:18px; color:blue" >
                        </td>
                    </tr>
                </table>
            </center>
        </form>
        <br><center><h2><c:out value="${mensaje}"/></h2></center>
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


