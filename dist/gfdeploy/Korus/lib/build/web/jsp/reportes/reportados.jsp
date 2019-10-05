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
<jsp:useBean id="alias"  scope="request" class= "fw1war.general.TabDet" />
<jsp:useBean id="titulo"  scope="request" class= "fw1war.seguridad.Titulo" />
<% titulo.cargaTitulo(request, response, session);%>

            
<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body>
        <center><h2>${titulo.titulo}</center>
        <form action="${pageContext.request.contextPath}/JasperPdfReportados" onsubmit="return enviarFormulario();" >
            <center>
                <table  CELLSPACING=10 cellpadding=20 border="1" width="60%">
                    <tr><center>
                        <td class='tabla_detalle_columna_izquierda' >
                        <label for="FromDate"> Desde:</label>
                        <input type="date" id="desde" name="desde" />    
                        <td class='tabla_detalle_columna_izquierda' >
                        <label for="FromDate"> Hasta:</label>
                        <input type="date" id="hasta" name="hasta" />
                    <tr>
                        <td class='tabla_detalle_columna_izquierda' >Estado
                        <%-- Estado--%> 
                        <td class='tabla_detalle_columna_izquierda' ><select  id="cmb_estado" name="cmb_estado" >
                            <option value="100"> Reportado  </option>
                            <option value="900"> Finalizado  </option>
                        </select>      
                    <tr>
                        <td class='tabla_detalle_columna_izquierda' >${alias.getCodespe('place')}
                        <%-- Centro--%> 
                        <td class='tabla_detalle_columna_izquierda' ><select  id="cmb_centro" name="cmb_centro"  >
                          <option value="0"> Todos   </option>
                          <c:forEach var="row" items="${ptovta.centros}">
                              <option value="<c:out value="${row.centroId}"/>">
                                   <c:out value="${row.descripcion}"/>
                              </option>
                          </c:forEach> 
                        </select>      
                    <tr>
                        <td class='tabla_detalle_columna_izquierda' >${alias.getCodespe('room')}
                        <%-- Room--%> 
                        <td class='tabla_detalle_columna_izquierda' ><select  id="cmb_floor" name="cmb_room"  >
                            <option value="0"> Todos  </option>
                            <c:forEach var="row" items="${ptovta.rooms}">
                                <option value="<c:out value="${row.roomId}"/>">
                                     <c:out value="${row.descripcion}"/>
                                </option>
                            </c:forEach>                                
                        </select>      
                    <tr>
                        <td class='tabla_detalle_columna_izquierda' >${alias.getCodespe('floor')}
                        <%-- Floor--%> 
                        <td class='tabla_detalle_columna_izquierda' ><select  id="cmb_floor" name="cmb_floor"  >
                            <option value="0"> Todos  </option>
                            <c:forEach var="row" items="${ptovta.floors}">
                                <option value="<c:out value="${row.floorId}"/>">
                                     <c:out value="${row.descripcion}"/>
                                </option>
                            </c:forEach>                                
                        </select>
                    <tr>                        
                        <td  class='tabla_detalle_columna_izquierda' >Tipo de Incidencia                              
                        <%-- Categoria--%> 
                        <td  class='tabla_detalle_columna_izquierda' > <select required onchange="categoria(this);"  id="cmb_categoria" name="cmb_categoria"  >
                        <option value="0"> Todos  </option>
                        <c:forEach var="row" items="${ticket.categorias_reporte}">
                                <option value="<c:out value="${row.categoriaId}"/>">
                                     <c:out value="${row.descripcion}"/>
                                </option>
                        </c:forEach>                                
                        </select>
                        <generalFiles:TagFileAjaxCategoria categoria="cmb_categoria" clase="cmb_clase" tipo="cmb_tipo"/>
                    <tr>
                        <td  colspan="2" align="middle">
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
        document.getElementById("hasta").valueAsDate = new Date()

        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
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


