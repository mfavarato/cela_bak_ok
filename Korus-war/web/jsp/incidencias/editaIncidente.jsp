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

<jsp:useBean id="usuario" scope="request" class="fw1war.mantenimiento.Usuario" />
<jsp:useBean id="ticket"  scope="request" class="ticket.action.TicketAction" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />
<jsp:useBean id="now" class="java.util.Date"/>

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
        <style type="text/css">
            .pip {
              display: inline-block;
              margin: 10px 10px 0 0;
            }
            .remove {
              display: block;
              font-size:10px;
              background: #444;
              border: 1px solid black;
              color: white;
              text-align: center;
              cursor: pointer;
            }
            .remove:hover {
              background: white;
              color: black;
            }            
            img.verticalcenter {
                display: table-cell;
                height: 400px;
                vertical-align: middle;
            }
            img.center {
            display: block;
            margin-left: auto;
            margin-right: auto;
            }
        </style>        
    </head>
    <script src="<c:out value="${pageContext.request.contextPath}" />/js/image-compressor-master/dist/image-compressor.js"></script> 
    <body>
    <center><h2><c:out value="${ticket.titulo}"/></h2>&nbsp;&nbsp;<c:out value="${ticket.modo}"/> 
    <font  size="10" color=blue><strong><c:out value="${ticket.ticket.ticketId}"/></strong></font>
        <form id="formId"  method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
            <center>
            <table CELLSPACING=1 cellpadding=10 border="2" width="700px">
                <tr>                        
                    <td class='td_columna_derecha' >Punto de Venta &nbsp;&nbsp; 
                    <td class='td_columna_derecha' >
                    <input type="text"  size="6"  id="city"/>
                    <img src='<c:out value="${pageContext.request.contextPath}"/>/images/Iconos/find.png' title="Buscar" >
                    <select required id="cmb_ptovta" name="cmb_ptovta" >
                            <option> </option>
                            <c:forEach var="row" items="${ticket.ptovtas}">
                                <option ${ticket.ticket.ptoVtaptoVtaId.ptoVtaId == row.ptoVtaId ? "selected" : ""}  value="<c:out value="${row.ptoVtaId}"/>">
                                    <c:out  value="${row.corta}"/>
                                </option>
                            </c:forEach>                                
                    </select>
                <tr>                        
                    <td  class='td_columna_derecha' > Reportado por  &nbsp;&nbsp;                            
                    <td class='td_columna_derecha' >
                    <select required id="txt_solicitado" name="txt_solicitado" >
                            <option selected >${sessionScope.user}</option>
                            <c:forEach var="row" items="${ticket.responsables}">
                                <option ${ticket.ticket.solicitado == row.usuario ? "selected" : ""}  value="<c:out value="${row.usuario}"/>">
                                     <c:out value="${row.usuario}"/>
                                </option>
                            </c:forEach>                                
                    </select>
                            &nbsp;&nbsp;<fmt:formatDate type = "date"  pattern="E dd-MM-yyyy"  value="${ticket.ticket.fecIni}" />
                <tr>  
                    <td class='td_columna_derecha' > Tipo de Incidencia  &nbsp;&nbsp;                            
                    <td class='td_columna_derecha' >
                        <select required id="cmb_categoria" name="cmb_categoria" onclick ="incidencia(this);categoria(this);" >                                                                                
                        <option></option>
                        <c:forEach var="row" items="${ticket.categorias}">
                            <option ${ticket.ticket.categoriaId == row.categoriaId ? "selected" : ""}  value="<c:out value="${row.categoriaId}"/>">
                                 <c:out value="${row.descripcion}"/>
                            </option>
                        </c:forEach>                                
                    </select>
                    <generalFiles:TagFileAjaxIncidencia categoria="cmb_categoria" incidencia="cmb_incidencia" />
                    <generalFiles:TagFileAjaxCategoria categoria="cmb_categoria" clase="cmb_clase" tipo="cmb_tipo"/>

                <tr>  
                    <td class='td_columna_derecha' >Incidencia  &nbsp;&nbsp;
                    <td class='td_columna_derecha' >
                    <select required id="cmb_incidencia" name="cmb_incidencia" >
                        <option selected value="<c:out value="${ticket.ticket.incidenteId}"/>">
                            <c:out value="${ticket.getNombreIncidencia(ticket.ticket.incidenteId)}"/>
                        </option>
                    </select>
                <tr>      
                    <td class='td_columna_derecha' >Fecha de Incidencia
                    <td class='td_columna_derecha' >
                        <input required type="date" id="dat_ini" name="dat_ini" size="10" maxlength="10"  value="<fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${empty ticket.ticket.fecIni ? now : ticket.ticket.fecIni}" pattern="yyyy-MM-dd" />" ><br>
                <tr> 
                    <td class='td_columna_derecha' >Observaciones
                    <td class='td_columna_derecha' >
                    <textarea  rows="2" cols="40"  id="txt_descripcion" name="txt_descripcion"  >${ticket.ticket.descripcion}
                    </textarea>                                                 
            </table>
            <table  CELLSPACING=1 cellpadding=10 border="2"  width="700px">
                <tr>  
                <td colspan="2"   align="middle">
                    &nbsp;<input  type="submit" id="btn_aceptar"  name="btn_aceptar" value="SIGUIENTE" style="font-size:18px; color:red" />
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
        function nuevo(){
            location.replace('editaIncidente.jsp?titulo=<c:out value="${ticket.titulo}"/>' );
        }        
        function cancelar(){
            location.replace('listaIncidente.jsp?titulo=<c:out value="${ticket.titulo}"/>' );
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
