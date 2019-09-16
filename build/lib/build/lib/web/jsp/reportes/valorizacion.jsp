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
<jsp:useBean id="floor"   scope="request" class= "fw1war.general.Floor" />
<jsp:useBean id="periodo"  scope="request" class= "fw1war.general.Periodo" />
<jsp:useBean id="ticket"  scope="request" class= "ticket.action.TicketAction" />

            
<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body>
        <center><h2> Valorización de Insumos y Suministros</center>
        <form action="${pageContext.request.contextPath}/JasperPdfValorizacionNew" >
            <center>
                <table border="1" width="480px" class="tabla_detalle">
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Brand:</td>
                        <td>
                            <select required id="txt_floor" name="txt_floor">
                                <c:forEach var="row" items="${floor.floors}">
                                    <option value="${row.floorId}" >${row.descripcion}</option>
                                </c:forEach>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Mes</td>
                        <td>
                            <select required id="txt_periodo" name="txt_mes">
                                    <option value="01" >Enero</option>
                                    <option value="02" >Febrero</option>
                                    <option value="03" >Marzo</option>
                                    <option value="04" >Abril</option>
                                    <option value="05" >Mayo</option>
                                    <option value="06" >Junio</option>
                                    <option value="07" >Julio</option>
                                    <option value="08" >Agosto</option>
                                    <option value="09" >Setiembre</option>
                                    <option value="10" >Octubre</option>
                                    <option value="11" >Noviembre</option>
                                    <option value="12" >Diciembre</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Año</td>
                        <td>
                            <select required id="txt_ano" name="txt_ano">
                                    <option value="2017" >2017</option>
                                    <option value="2018" selected >2018</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2" align="middle">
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


