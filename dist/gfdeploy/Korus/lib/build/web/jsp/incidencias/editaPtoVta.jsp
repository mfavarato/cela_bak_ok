<%-- 
    Document   : edita 
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
 --%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.general.PtoVta" %>

<jsp:useBean id="alias"  scope="request" class= "fw1war.general.TabDet" />
<jsp:useBean id="tabdet"     scope="request" class= "fw1war.general.TabDet" />
<jsp:useBean id="ptovta"     scope="request" class= "fw1war.general.PtoVta" />
<jsp:useBean id="mensaje"   scope="request" class= "java.lang.String" />
<jsp:useBean id="usuario"    scope="request" class= "fw1war.mantenimiento.Usuario"/>


<% ptovta.cargaEditar(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% ptovta.procesaEditar(request, response, session);%>
</c:if>

<html>  
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/js/multi-select/css/multi-select.css"/> 
    </head>
   
    <body>
        <center><h2>Punto de Atención&nbsp;&nbsp;<c:out value="${ptovta.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_ptovta" name="form_ptovta" method="post" onsubmit="return enviarFormulario();" >
            <center>
                <table  border="1"  class="tabla_detalle" width="75%">
                    <tr>                        
                        <td class='tabla_detalle_columna_izquierda' >${alias.getCodespe('place')}
                        <td colspan="2">
                        <select  id="cmb_centro" name="cmb_centro" >
                                <option> </option>
                                <c:forEach var="row" items="${ptovta.centros}">
                                    <option ${ptovta.ptoVta.centrocentroId.centroId== row.centroId ? "selected" : ""}  value="<c:out value="${row.centroId}"/>">
                                         <c:out value="${row.descripcion}"/>
                                    </option>
                                </c:forEach>                                
                        </select>
                        </td>
                    <tr>                        
                        <td class='tabla_detalle_columna_izquierda' >${alias.getCodespe('room')}
                        <td colspan="2">
                        <select  id="cmb_room" name="cmb_room" >
                                <option> </option>
                                <c:forEach var="row" items="${ptovta.rooms}">
                                    <option ${ptovta.ptoVta.roomroomId.roomId== row.roomId ? "selected" : ""}  value="<c:out value="${row.roomId}"/>">
                                         <c:out value="${row.descripcion}"/>
                                    </option>
                                </c:forEach>                                
                        </select>
                        </td>
                    <tr>                        
                        <td class='tabla_detalle_columna_izquierda' >${alias.getCodespe('floor')}
                        <td colspan="2">
                        <select  id="cmb_floor" name="cmb_floor" >
                                <option> </option>
                                <c:forEach var="row" items="${ptovta.floors}">
                                    <option ${ptovta.ptoVta.floorfloorId.floorId== row.floorId ? "selected" : ""}  value="<c:out value="${row.floorId}"/>">
                                         <c:out value="${row.descripcion}"/>
                                    </option>
                                </c:forEach>                                
                        </select>
                        </td>
                    <tr>                        
                        <td class='tabla_detalle_columna_izquierda' >Clase 
                        <td colspan="2">
                           <select  id="clase_pos" name="clase_pos">
                                <option> </option>
                                <c:forEach var="row" items="${tabdet.getFilas('CLASE_POS')}">
                                    <option ${ptovta.ptoVta.claseId == row.id ? "selected" : ""}  value="<c:out value="${row.id}"/>">
                                         <c:out value="${row.valor}"/>
                                    </option>
                                </c:forEach>                                
                        </select>
                        </td>
                    <tr>                        
                        <td class='tabla_detalle_columna_izquierda' >Tipo  
                        <td colspan="2">
                           <select  id="tipo_pos" name="tipo_pos">
                                <option> </option>
                                <c:forEach var="row" items="${tabdet.getFilas('TIPO_POS')}">
                                    <option ${ptovta.ptoVta.tipoId.id == row.id ? "selected" : ""}  value="<c:out value="${row.id}"/>">
                                         <c:out value="${row.valor}"/>
                                    </option>
                                </c:forEach>                                
                        </select>
                        </td>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Longitud :</td>
                        <td>
                            <input  type="text" id="txt_longitud" name="txt_longitud" size="50" maxlength="255"  >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Latitud :</td>
                        <td>
                            <input  type="text" id="txt_latitud" name="txt_latitud" size="50" maxlength="255" value=""  >
                        </td>
                    </tr>
                    </tr>
                         <tr>                        
                        <td class='tabla_detalle_columna_izquierda' >Email
                        <td colspan="2"><input id="chk"  name="chk" type="checkbox"  onchange="contactos();"  />
                        <generalFiles:TagFileContactos centro="cmb_centro" room="cmb_room" floor="cmb_floor" contacto1="cmb_contacto1" contacto2="cmb_contacto2" />                            
                            Para:&nbsp;&nbsp;<select required id="cmb_contacto1" name="cmb_contacto1" >
                                <option> </option>
                                <option selected > <c:out value="${ptovta.getContacto(ptovta.ptoVta.contactoId1)}"/></option>
                            </select>
                             Cc:&nbsp;&nbsp;<select required id="cmb_contacto2" name="cmb_contacto2" >
                                <option> </option>
                                <option selected > <c:out value="${ptovta.getContacto(ptovta.ptoVta.contactoId2)}"/></option>
                            </select>
                             Cco:&nbsp;&nbsp;<select  id="cmb_contacto3" name="cmb_contacto3" >
                                <option> </option>
                                <c:forEach var="row" items="${usuario.usuarios}">
                                    <option ${ptovta.ptoVta.contactoId3== row.usuarioId ? "selected" : ""}  value="<c:out value="${row.usuarioId}"/>">
                                         <c:out value="${row.nombres}"/>&nbsp;&nbsp;<c:out value="${row.apellidoPaterno}"/>
                                    </option>
                                </c:forEach>                                
                            </select>
                    <tr>
                        <c:set var="v1" value= "${fn:substring(ptovta.ptoVta.varios, 0, 3)}" />
                        <c:set var="v2" value= "${fn:substring(ptovta.ptoVta.varios, 3, 6)}" />
                        <c:set var="v3" value= "${fn:substring(ptovta.ptoVta.varios, 6, 9)}" />
                        <c:set var="v4" value= "${fn:substring(ptovta.ptoVta.varios, 9, 12)}" />
                        <td style="max-width:60px;  max-height: 40px; vertical-align:top" class='tabla_detalle_columna_izquierda'> Varios<br>(max.4 opciones)
                        <td style="max-width:60px;  max-height: 40px; vertical-align:top">                            
                            <select id='cmb_varios' name="cmb_varios"  size="4" multiple="multiple">
                                <c:forEach var="row" items="${usuario.usuarios}">
                                    <c:set var="foo" value= "${'000'}${row.usuarioId.toString()}" />
                                    <c:set var="userId" value= "${fn:substring(foo, fn:length(foo)-3, fn:length(foo))}" />
                                    <option value="<c:out value="${row.usuarioId}"/>" ${userId==v1||userId==v2||userId==v3||userId==v4?'selected':''} >
                                         <c:out value="${row.nombres}"/>&nbsp;&nbsp;<c:out value="${row.apellidoPaterno}"/>
                                    </option>
                                </c:forEach>                                
                            </select>
                            <script type="text/javascript">
                            // run pre selected options
                            $('#cmb_varios').multiSelect();
                            </script>
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha">Contacto:</td>
                        <td colspan="2">
                            <input type="text" id="txt_contacto" name="txt_contacto" size="45"  value="<c:out value="${ptovta.ptoVta.contacto}"/>" >
                        </td>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Contrato :</td>
                        <td colspan="2">
                            <select name="txt_contrato" id="txt_contrato">
                                <option value='si' ${ptovta.ptoVta.contrato=='si'? 'selected':''}>SI</option>
                                <option value='no' ${ptovta.ptoVta.contrato=='no'? 'selected':''}>NO</option>
                            </select>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Garantia :</td>
                        <td colspan="2">
                            <select name="txt_garantia" id="txt_garantia">
                                <option value='si' ${ptovta.ptoVta.garantia=='si'? 'selected':''}>SI</option>
                                <option value='no' ${ptovta.ptoVta.garantia=='no'? 'selected':''}>NO</option>
                            </select>
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha">Categoria :</td>
                        <td colspan="2">
                           <select  id="categoria_pos" name="categoria_pos">
                                <option> </option>
                                <c:forEach var="row" items="${tabdet.getFilas('CAT_POS')}">
                                    <option ${ptovta.ptoVta.prioridad == row.valor ? "selected" : ""}  value="<c:out value="${row.valor}"/>">
                                         <c:out value="${row.valor}"/>
                                    </option>
                                </c:forEach>                                
                        </select>
                        </td>
                    <tr>                        
                        <td colspan=3 align="center">
                        <input  type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="color:red"  onclick="$('#loading').show(); $('#mensaje').hide();  "/>
                        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="SALIR" onclick='cancelar()' style="color:blue" >
               </table>
            </center>
        </form>
        <div id="loading" style="display:none"><center>
         &nbsp;&nbsp;<img src="../../images/enProceso.gif" height="40" width="40"  >
        </div>
    </body>
    <script type="text/javascript">
        window.onload=function() {
            if ("geolocation" in navigator){
                    navigator.geolocation.getCurrentPosition(function(position){ 
                        var pos = {lat: position.coords.latitude, lng: position.coords.longitude};
                        document.getElementById("txt_longitud").value = pos.lng;
                        document.getElementById("txt_latitud").value  = pos.lat;
                        });
                }else{
                    alert("Browser doesn't support geolocation!");
            }        
        }        
        $("select").change(function() {
            if($("select option:selected").length > 4) { 
             //alert('Seleccione máximo 4 opciones');
             $(this).removeAttr("selected");
          }

        });        

        function cancelar(){
            location.replace('listaPtoVta.jsp' );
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
