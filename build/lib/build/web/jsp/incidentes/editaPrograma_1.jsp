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

<% ticket.cargaProgramar(request, response, session);%>

<html>  
     <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
   
    <body  onload="showContent()">
        <center><h2> Programar Atencion de Incidentes
                <c:out value="${ticket.siguiente}"/><h2> Ticket N°${ticket.ticket.ticketId}<h2/> 
        <form action="<% ticket.procesaPrograma(request, response, session);%>"  method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
        <center><font color=red><strong><c:out value="${ticket.mensaje}"/></strong></font></center>       
                <table  CELLSPACING=10 cellpadding=12 border="2" width="75%">
                    <tr>                        
                        <td class='td_columna_derecha' >Punto de Venta
                        <select disabled  id="cmb_ptovta" name="cmb_ptovta" >
                                <option> </option>
                                <c:forEach var="row" items="${ticket.ptovtas}">
                                    <option ${ticket.ticket.ptoVtaptoVtaId.ptoVtaId == row.ptoVtaId ? "selected" : ""}  value="<c:out value="${row.ptoVtaId}"/>">
                                         <c:out value="${row.centrocentroId.descripcion}"/>-<c:out value="${row.roomroomId.descripcion}"/>-<c:out value="${row.floorfloorId.descripcion}"/>
                                    </option>
                                </c:forEach>                                
                        </select>
                        <td class='td_columna_derecha' >Solicitado<br>
                        el dia <fmt:formatDate type = "date"  pattern="E dd-MM-yyyy"  value="${ticket.ticket.fecreg}" />
                        <td class='td_columna_derecha' >Por <input readonly type="text" id="txt_solicitado" name="txt_solicitado" size="10" maxlength="25"  value="<c:out value="${ticket.ticket.solicitado}"/>" >

                    <tr>                        
                        <td  class='td_columna_derecha' >Categoria
                        <select disabled onchange="categoria(this);"  id="cmb_categoria" name="cmb_categoria" >
                            <option> </option>
                            <c:forEach var="row" items="${ticket.categorias}">
                                <option ${ticket.ticket.tipServtipServId.claseId.categoriaID.categoriaId == row.categoriaId ? "selected" : ""}  value="<c:out value="${row.categoriaId}"/>">
                                     <c:out value="${row.descripcion}"/>
                                </option>
                            </c:forEach>                                
                        </select> 
                        <generalFiles:TagFileAjaxCategoria categoria="cmb_categoria" clase="cmb_clase" tipo="cmb_tipo"/>                            
                        <td  class='td_columna_derecha' >Clase
                        <select  disabled onchange="clase(this);" id="cmb_clase" name="cmb_clase" >
                            <option  value="<c:out value="${claseId}"/>">
                                <c:out value="${ticket.getNombreClase(ticket.ticket.clase)}"/>
                            </option>
                        </select>
                        <generalFiles:TagFileAjaxCategoriaClase clase="cmb_clase" tipo="cmb_tipo"/>                            
                        <td class='td_columna_derecha' >Tipo
                        <select disabled id="cmb_tipo" name="cmb_tipo" >
                            <option  value="<c:out value="${tipoId}"/>">
                                <c:out value="${ticket.ticket.tipServtipServId.descripcion}"/>
                            </option>
                        </select>
                    <tr> 
                        <td class='td_columna_derecha' >Descripción
                        <input disabled  type="text" id="txt_descripcion" name="txt_descripcion" size="50" maxlength="255"  value="<c:out value='${ticket.ticket.descripcion}'/>" >
                        <td colspan="2"  class='td_columna_derecha' >Imagen
                            <input type="hidden" name="ubica_foto" value="TicketServlet">
                            <img  style="vertical-align:middle" src="${pageContext.request.contextPath}/TicketServlet?id=<c:out value="${ticket.ticket.ticketId}"/>" height="20" width="20"  /> <br> 
                            <input type="file" id="fil_imagen" name="fil_imagen" >
                    <tr> 
                        
                    <tr>  
                        <td    style="vertical-align:top" class='td_columna_derecha' >Material necesario
                        <input onChange="javascript:showContent()" type="checkbox" id="chk_1"  name="chk_1" value="1" ${ticket.ticket.flagMateriales == 1  ? "checked" : ""}><br>
                            <textarea id="txt_material" name="txt_material" cols="60" rows="6">${ticket.ticket.materiales}</textarea> 
                        <td  class='td_columna_derecha' >Responsable<br>                            
                        <select required id="cmb_rol" name="cmb_rol" >
                                <option></option>
                                <c:forEach var="row" items="${ticket.responsables}">
                                    <option ${ticket.ticket.responsable == row.usuarioId ? "selected" : ""}  value="<c:out value="${row.usuarioId}"/>">
                                         <c:out value="${row.usuario}"/>
                                    </option>
                                </c:forEach>                                
                        </select>
                        <td colspan="2"  valign="top"  class='td_columna_derecha'>Fecha programada<br>
                            <div id="content" style="display:none ;">    
                                <input type="date" id="dat_fecha_prog" name="dat_fecha_prog" size="10" maxlength="10"  value="<fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${ticket.ticket.fecprog}" pattern="yyyy-MM-dd" />" >
                                <br><input type="radio" name="txt_turno"  id="txt_turno" value="1" style="width: 10%;height: 1em;" ${ticket.ticket.turno == 1 ? "checked" : ""} /> Turno 1
                                <br><input type="radio" name="txt_turno"  id="txt_turno" value="2" style="width: 10%;height: 1em;" ${ticket.ticket.turno == 2 ? "checked" : ""} /> Turno 2
                                <br><input type="radio" name="txt_turno"  id="txt_turno" value="3" style="width: 10%;height: 1em;" ${ticket.ticket.turno == 3 ? "checked" : ""} /> Turno 3
                            </div>  
                    <tr>  
                        <td class='td_columna_derecha' >Observaciones<br>
                            <input type="text" id="txt_observaciones" name="txt_observaciones" size="60" maxlength="255"  value="<c:out value="${ticket.ticket.observaciones}"/>" ><br>
                        <td  colspan="2" class='td_columna_derecha' >Trabajo a Realizar
                            <input  required type="text" id="txt_trabajo" name="txt_trabajo" size="60" maxlength="255"   value="<c:out value="${ticket.ticket.trabajo}"/>" >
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
            
            if ($('input[type=radio]:checked').size() < 1) {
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
            if (check.checked) {
                element.style.display="block";
            } else {
                element.style.display="none";
            }           
        }

        
    </script>    
</html>
