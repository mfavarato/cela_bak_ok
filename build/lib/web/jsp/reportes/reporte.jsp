<%-- 
    Documento  : listaOpcion
    Clase      : fw1war.mantenimiento.Opcion
    Variable   : opcion
    Items      : opcions
    URL        : editaOpcion.jsp
    Id         : opcionId
    Created on : 19/07/2013, 07:38:01 PM
    Author     : Mario 
--%> 
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %>
<%@page pageEncoding="ISO-8859-1" contentType="text/html" %>
<%@page import="java.util.*" %>

<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <script type="text/javascript" src='<c:out value="${pageContext.request.contextPath}" />/Charts/FusionCharts.jqueryplugin.js' ></script>
        <script type="text/javascript" src='<c:out value="${pageContext.request.contextPath}" />/Charts/FusionCharts.js' ></script>
        <script type="text/javascript" src='<c:out value="${pageContext.request.contextPath}" />/Charts/jquery.min.js' ></script>

    </head>
    <body>
    <br><center><h2>Tablero de Control<c:out value="${periodo.modo}"/></h2></center>
    <form action="dashboard.jsp">
            <center>
                <table border="1" width="520px" class="tabla_detalle">
                    <tr>
                        <td class='td_columna_derecha' >
                        <label for="FromDate"> Desde:</label>
                        <input required  type="date" id="dat_periodo_desde" name="desde" />    

                        <label for="FromDate"> Hasta:</label>
                        <input type="date" id="dat_periodo_hasta" name="hasta" />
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

    </body>
    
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
