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
<jsp:useBean id="producto"    scope="request" class="fw1war.existencias.Producto" />

<% ticket.cargaProgramar(request, response, session);%>

<html>  
     <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>        
        <style type="text/css">
        label {
          display: inline-block;
          width: 6em;
        }
        .rojo {color:#FF0000;}
        .azul {color:#B8D7FF; background-color: #00488c}
        .verde {color:#009900}
        .naranja {color:#E47211;}
        .negro  {color:#000}
        .blink_text {
            animation:1s blinker linear infinite;
            -webkit-animation:1s blinker linear infinite;
            -moz-animation:1s blinker linear infinite;
             color: #B8D7FF;background-color: #00488c
            }

            @-moz-keyframes blinker {  
             0% { opacity: 1.0; }
             50% { opacity: 0.0; }
             100% { opacity: 1.0; }
             }

            @-webkit-keyframes blinker {  
             0% { opacity: 1.0; }
             50% { opacity: 0.0; }
             100% { opacity: 1.0; }
             }

            @keyframes blinker {  
             0% { opacity: 1.0; }
             50% { opacity: 0.0; }
             100% { opacity: 1.0; }
         }        
        </style>
     </head>
   
    <body  onload="showContent()">
        <center><h2> Programar Atencion de Incidentes
                <br> Ticket N°${ticket.ticket.ticketId}<h2/> 
        <form action="<% ticket.procesaPrograma(request, response, session);%>"  method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
        <center><font color=red><strong><c:out value="${ticket.mensaje}"/></strong></font></center>       
                <table  CELLSPACING=10 cellpadding=12 border="2" width="75%">
                    <tr>                        
                        <td class='td_columna_derecha' >Punto de Venta:<br>
                        <c:out value="${ticket.ticket.ptoVtaptoVtaId.centrocentroId.descripcion}"/>-<c:out value="${ticket.ticket.ptoVtaptoVtaId.roomroomId.descripcion}"/>-<c:out value="${ticket.ticket.ptoVtaptoVtaId.floorfloorId.descripcion}"/>
                        <td colspan='2' class='td_columna_derecha' >Reportado por:
                            <br><c:out value="${ticket.ticket.solicitado}"/> &nbsp;&nbsp;  <fmt:formatDate type = "date"  pattern="E dd-MM-yyyy"  value="${ticket.ticket.fecreg}" />
                    <tr>                        
                        <td  class='td_columna_derecha' >Categoria:&nbsp;&nbsp;
                            <c:out value="${ticket.getNombreCategoria(ticket.ticket.categoriaId)}"/>
                        <td  class='td_columna_derecha' >Clase:&nbsp;&nbsp;
                        <c:out value="${ticket.getNombreClase(ticket.ticket.clase)}"/>
                        
                        <td class='td_columna_derecha' >Tipo:&nbsp;&nbsp;
                        <c:out value="${ticket.ticket.tipServtipServId.descripcion}" />
                    <tr> 
                        <td class='td_columna_derecha' >Descripción:
                        <c:out value="${ticket.ticket.descripcion}" escapeXml="false"/> 
                        <td colspan="2"  class='td_columna_derecha' >Imagen:&nbsp;&nbsp; 
                            <%-- 
                            <input type="hidden" name="ubica_foto" value="TicketServlet">
                            <img   class="zoom"  src="${pageContext.request.contextPath}/TicketServlet?id=<c:out value="${ticket.ticket.ticketId}"/>" /> <br> 
                            --%>
                            <img  class="zoom" src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto") %> " /> 
                            <input type="file" id="img_antes" name="img_antes" >
                    <tr> 
                        
                    <tr>  
                        <td style="vertical-align:top" class='td_columna_derecha' >Material:&nbsp;
                        <select id="cmb_material" name="cmb_material" >
                                <option> </option>
                                <c:forEach var="row" items="${producto.getT_maeproTipos('MAT')}">
                                    <option value="<c:out value="${row.codPro}"/>">
                                         <c:out value="${row.nomPro}"/>
                                    </option>
                                </c:forEach>
                        </select>
                        Cantidad:&nbsp;<input  type="text" id="txt_cantidad" name="txt_cantidad" size="2" onchange="material(this ,<c:out value="${ticket.ticket.ticketId}"/> );" >
                        <generalFiles:TagFileAjaxAgregaMaterial material="cmb_material"/> 
                        <table>
                            <c:forEach var="row" items="${ticket.getMateriales(ticket.ticket.ticketId)}">
                            <c:choose>
                                <c:when test="${row.estado=='1'}">
                                    <tr><td class='azul'  ><c:out value="${row.canped}"/>&nbsp;&nbsp;<c:out value="${row.codpro.nomPro}"/><a class="iconNull" href='eliminaMaterial.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.ticketmaterialId}"/>&id=<c:out value="${row.ticketid.ticketId}"/> '  >
                                </c:when>    
                                <c:otherwise>
                                    <input  type="hidden" id="chk_1"  name="chk_1" value="1" >
                                    <tr><td class='blink_text' ><c:out value="${row.canped}"/>&nbsp;&nbsp;<c:out value="${row.codpro.nomPro}"/><a class="iconNull" href='eliminaMaterial.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.ticketmaterialId}"/>&id=<c:out value="${row.ticketid.ticketId}"/> '  >
                                </c:otherwise>
                            </c:choose>                                
                            </c:forEach>                                
                        </table>
                        <td  colspan='2'  class='td_columna_derecha' >Responsable:&nbsp;&nbsp;                           
                        <select required id="cmb_rol" name="cmb_rol" >
                                <option></option>
                                <c:forEach var="row" items="${ticket.responsables}">
                                    <option ${ticket.ticket.responsable == row.usuarioId ? "selected" : ""}  value="<c:out value="${row.usuarioId}"/>">
                                         <c:out value="${row.usuario}"/>
                                    </option>
                                </c:forEach>                                
                        </select>
                            <div id="content" > Fecha programada:&nbsp;&nbsp;    
                                <input type="date" id="dat_fecha_prog" name="dat_fecha_prog" size="10" maxlength="10"  value="<fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${ticket.ticket.fecprog}" pattern="yyyy-MM-dd" />" ><br>
                                <input type="radio" name="txt_turno"  id="txt_turno" value="1" style="width: 5%;height: 1em;" ${ticket.ticket.turno == 1 ? "checked" : ""} /> Turno 1
                                <input type="radio" name="txt_turno"  id="txt_turno" value="2" style="width: 5%;height: 1em;" ${ticket.ticket.turno == 2 ? "checked" : ""} /> Turno 2
                                <input type="radio" name="txt_turno"  id="txt_turno" value="3" style="width: 5%;height: 1em;" ${ticket.ticket.turno == 3 ? "checked" : ""} /> Turno 3
                            </div>  
                    <tr>  
                        <td class='td_columna_derecha' >Observaciones<br>
                            <textarea rows="4" cols="60" id="txt_observaciones" name="txt_observaciones"/>${ticket.ticket.observaciones}
                            </textarea> 
                        <td  colspan="2" class='td_columna_derecha' >Trabajo a Realizar
                            <textarea rows="4" cols="60" id="txt_trabajo" name="txt_trabajo"/>${ticket.ticket.trabajo}
                            </textarea> 
                    <tr>  
                    <td colspan="3"   align="middle">
                        <input  type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="font-size:18px; color:red"  onclick="$('#loading').show(); "/>
                        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="font-size:18px; color:blue" >
                        &nbsp;&nbsp;<input type="button" id="btn_siguiente"  name="btn_siguiente" value="SIGUIENTE" onclick='siguiente()' style="font-size:18px; color:blue" >
               </table>
            </center>
        </form>
        <div id="loading" style="display:none"><center>
         &nbsp;&nbsp;<img src="../../images/enProceso.gif" height="40" width="40"  >
        </div>
    </body>
    <script type="text/javascript">
        function cancelar(){
                location.replace('listaPrograma.jsp?pod=1' );
        }
        function siguiente(){
                location.replace('editaPrograma.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${ticket.ticket.ticketId}"/>&pos=<c:out value="${ticket.ticket.ptoVtaptoVtaId.ptoVtaId}"/>');
        }
        function enviarFormulario(){ 
            var d = Date.parse($('dat_fecha_prog'));
            $('dat_fecha_prog').value=trim($('dat_fecha_prog').value);
            if ($('input[type=radio]:checked').size() < 1  &&  !isNaN(d) ) {
                alert('Debe seleccionar un turno');
                return false;
            }
        
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }

            submitFormCount=submitFormCount+1;
            return true;
        }
        function showContent() {
            element= document.getElementById("content");
            check = document.getElementById("chk_1");
            if (check.value="1") {
                element.style.display="none";
            } else {
                element.style.display="block";
            }           
        }

        
    </script>    
</html>
