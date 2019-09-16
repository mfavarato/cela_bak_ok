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
        <center><h2>Incidente<c:out value="${ptovta.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
            <center>
                <table  CELLSPACING=10 cellpadding=12 border="2" width="64%">
                    <tr>                        
                        <td class='td_columna_derecha' >Punto de Venta &nbsp;&nbsp; <input type="text"  size="6"  id="city"/>
                        <img src='<c:out value="${pageContext.request.contextPath}"/>/images/Iconos/find.png' title="Buscar" >

                        <select id="cmb_ptovta" name="cmb_ptovta" >
                                <option> </option>
                                <c:forEach var="row" items="${ticket.ptovtas}">
                                    <option ${ticket.ticket.ptoVtaptoVtaId.ptoVtaId == row.ptoVtaId ? "selected" : ""}  value="<c:out value="${row.ptoVtaId}"/>">
                                         <c:out value="${row.corta}"/>
                                    </option>
                                </c:forEach>                                
                        </select>
                        <td  colspan="2"   class='td_columna_derecha' >Reportado por:
                        <input type="text" id="txt_solicitado" name="txt_solicitado" size="10" maxlength="25"  value="<c:out value="${ticket.ticket.solicitado}"/>" >
                        <br><fmt:formatDate type = "date"  pattern="E dd-MM-yyyy"  value="${ticket.ticket.fecreg}" />

                    <tr>                        
                        <td  class='td_columna_derecha' >                              
                        <c:forEach var="row" items="${ticket.categorias}">
                            <input required type="radio"  onClick="categoria(this);" ${ticket.ticket.categoriaId == row.categoriaId ? "checked" : ""}  id="cmb_categoria"  name="cmb_categoria" value="<c:out value='${row.categoriaId}'/>" />
                            <c:out value="${row.descripcion}"/><br>
                        </c:forEach>                                
                        <generalFiles:TagFileAjaxCategoria categoria="cmb_categoria" clase="cmb_clase" tipo="cmb_tipo"/>
                        
                        <td  class='td_columna_derecha' >Clase
                        <br><select  title ="Debe modificar la Categoria para activar este campo"  onchange="clase(this);" id="cmb_clase" name="cmb_clase" >
                            <option selected value="<c:out value="${claseId}"/>">
                                <c:out value="${ticket.getNombreClase(ticket.ticket.clase)}"/>
                            </option>
                        </select>
                        <generalFiles:TagFileAjaxCategoriaClase clase="cmb_clase" tipo="cmb_tipo"/>                            
                        <br>Tipo
                        <br><select  title ="Debe modificar la Clase para activar este campo"   id="cmb_tipo" name="cmb_tipo" >
                            <option selected value="<c:out value="${tipoId}"/>">
                                <c:out value="${ticket.ticket.tipServtipServId.descripcion}"/>
                            </option>
                        </select>
                    <tr> 
                        <td class='td_columna_derecha' >Descripción
                        <textarea rows="4" cols="60"  id="txt_descripcion" name="txt_descripcion"  >${ticket.ticket.descripcion}
                        </textarea> 
                        <td colspan="2"  class='td_columna_derecha' >Subir imagen Inicial
                            <input type="hidden" name="ubica_foto" value="TicketServlet">
                            <img  class="zoom" src="${pageContext.request.contextPath}/TicketServlet?id=<c:out value="${ticket.ticket.ticketId}"/>"   />  
                            <input type="file" id="img_antes" name="img_antes" >
                    <tr>  
                    <tr> 
                        <td class='td_columna_derecha' >Trabajo realizado
                            
                            <textarea ${ticket.pod != 1 ? "readonly" : ""} rows="3" cols="60" id="txt_realizado" name="txt_realizado"/>${ticket.ticket.realizado}
                            </textarea><br> 
                            Finalizado <br>
                            <input   required type="date" id="dat_fecha_fin" name="dat_fecha_fin" size="10" maxlength="10"  value="<fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${ticket.ticket.fecFin}" pattern="yyyy-MM-dd" />" >
                        <td colspan="2"  class='td_columna_derecha' >Subir Imagen Final
                            <input type="hidden" name="ubica_foto1" value="TicketServlet1">
                            <img  class="zoom"  src="${pageContext.request.contextPath}/TicketServlet1?id=<c:out value="${ticket.ticket.ticketId}"/>" /> <br> 
                            <input type="file" id="img_despues" name="img_despues" >
                    <tr>  
                    <td colspan="3"   align="middle">
                        <input  type="submit" id="btn_aceptar"  name="btn_aceptar" value="FINALIZAR" style="font-size:18px; color:red"  onclick="$('#loading').show(); $('#mensaje').hide();  "/>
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
            location.replace('listaFinalizar.jsp' );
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
