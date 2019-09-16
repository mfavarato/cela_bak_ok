<%-- 
    Document   : edita 
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
                        <c:out value="${ticket.ticket.descripcion}" escapeXml="false"/> 
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="ticket.action.TicketAction" %>

<jsp:useBean id="centro"  scope="request" class="fw1war.general.Centro" />
<jsp:useBean id="ptovta"  scope="request" class="fw1war.general.PtoVta" />
<jsp:useBean id="ticket"  scope="request" class="ticket.action.TicketAction" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />

<c:if test="${param.resultadoEditar=='1'}" >
    <c:set var="mensaje" value="El registro fue grabado correctamente." />
</c:if>

<% ticket.cargaEditar(request, response, session);%>
<% ticket.procesaEditar(request, response, session);%>

<html>  
     <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
   
    <body>
        <center><h2>Incidente<c:out value="${ticket.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
            <center>
                <table  CELLSPACING=10 cellpadding=12 border="2" width="70%">
                    <tr>
                        <td class='td_columna_derecha' >
                        <img src='<c:out value="${pageContext.request.contextPath}"/>/images/Iconos/find.png' title="Buscar" >
                        <input type="text"  size="6"  id="city"/>
                    <tr>
                        <td class='td_columna_derecha' >Punto de Venta
                        <td class='td_columna_derecha' ><select id="cmb_ptovta" name="cmb_ptovta" >
                            <option> </option>
                            <c:forEach var="row" items="${ticket.ptovtas}">
                                <option ${ticket.ticket.ptoVtaptoVtaId.ptoVtaId == row.ptoVtaId ? "selected" : ""}  value="<c:out value="${row.ptoVtaId}"/>">
                                    <c:out  value="${row.corta}"/>
                                </option>
                            </c:forEach>                                
                        </select>
                    <tr>
                        <%-- Tipo --%>
                        <td  class='td_columna_derecha' >Tipo de Incidencia
                        <td class='td_columna_derecha' ><select onchange="categoria(this);"  id="cmb_categoria" name="cmb_categoria" >  
                        <option></option>        
                        <c:forEach var="row" items="${ticket.categorias}">
                            <option ${ticket.ticket.tipServtipServId.claseId.categoriaID.categoriaId == row.categoriaId ? "selected" : ""}  value="<c:out value="${row.categoriaId}"/>">
                                 <c:out value="${row.descripcion}"/>
                            </option>
                        </c:forEach>                                
                        </select> 
                        <generalFiles:TagFileAjaxIncidencia categoria="cmb_categoria" incidencia="cmb_incidencia" />
                    <tr>
                        <td class='td_columna_derecha' >Incidencia 
                        <td class='td_columna_derecha' ><select  id="cmb_incidencia" name="cmb_incidencia" >
                            <option>Seleccione incidencia .......</option>
                            <option selected value="<c:out value="${incidenciaId}"/>">
                                <c:out value="${ticket.getNombreIncidencia(ticket.ticket.incidenteId)}"/>
                            </option>
                        </select>
                    <tr>                      
                        <%-- Clasificacion 
                        <td  class='td_columna_derecha' > Clasificacion
                        <td  class='td_columna_derecha' ><select onchange="clase(this);" id="cmb_clase" name="cmb_clase" >
                            <option selected value="<c:out value="${claseId}"/>">
                                <c:out value="${ticket.getNombreClase(ticket.ticket.clase)}"/>
                            </option>
                        </select>
                        <generalFiles:TagFileAjaxCategoriaClase clase="cmb_clase" tipo="cmb_tipo"/>                            
                        <tr>
                        <%-- Actividad  
                        <td  class='td_columna_derecha' > Actividad
                        <td  class='td_columna_derecha' ><select id="cmb_tipo" name="cmb_tipo" >
                            <option selected value="<c:out value="${tipoId}"/>">
                                <c:out value="${ticket.ticket.tipServtipServId.descripcion}"/>
                            </option>
                        </select>
                        </table>                           
                    <tr> --%>
                    <tr>
                        <td class='td_columna_derecha' >Observaciones
                        <td class='td_columna_derecha' ><textarea rows="3" cols="50"  id="txt_descripcion" name="txt_descripcion"  >${ticket.ticket.descripcion}
                        </textarea> 
                            <%-- 
                            <td colspan="2"  class='td_columna_derecha' >Subir imagen
                            <input type="hidden" name="ubica_foto" value="TicketServlet">
                            <img  class="zoom" src="${pageContext.request.contextPath}/TicketServlet?id=<c:out value="${ticket.ticket.ticketId}"/>"   />
                            --%>
                    <tr>
                        <td class='td_columna_derecha' >Imagen 
                        <td class='td_columna_derecha' >
                            <img  class="zoom" src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto") %> " />                             
                            <input type="file" id="img_antes" name="img_antes" >
                    <tr>  
                    <td colspan="2"   align="middle">
                        <input  type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="font-size:18px; color:red"  onclick="$('#loading').show(); $('#mensaje').hide();  "/>
                        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="font-size:18px; color:blue" >
               </table>
            </center>
        </form>
        <div id="loading" style="display:none"><center>
         &nbsp;&nbsp;<img src="../../images/enProceso.gif" height="40" width="40"  >
        </div>
    </body>
    <script type="text/javascript">
        $('#city').keyup(function () {
              var valthis = $(this).val().toLowerCase();
              var num = 0;
              $('select#cmb_ptovta>option').each(function () {
                  var text = $(this).text().toLowerCase();
                  if(text.indexOf(valthis) !== -1)  
                      {$(this).show(); $(this).prop('selected',true);}
                  else{$(this).hide();}
                   });
        });        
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
