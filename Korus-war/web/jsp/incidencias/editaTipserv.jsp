<%-- 
    Document   : editaTipserv
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.general.TipServ" %>

<jsp:useBean id="clase"  scope="request" class="fw1war.general.Clase" />
<jsp:useBean id="tipserv"  scope="request" class="fw1war.general.TipServ" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />
<jsp:useBean id="producto"  scope="request" class="fw1war.existencias.Producto" />

<% tipserv.cargaEditar(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% tipserv.procesaEditar(request, response, session);%>
</c:if>

<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/js/multi-select/css/multi-select.css"/> 
    </head>
    <body onload="" >
        <center><h2>Actividad <c:out value="${tipserv.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_tipserv" name="form_tipserv" method="post" onsubmit="return enviarFormulario();" >
            <c:set var="items"  value = "${fn:join(tipserv.items, '-')}"/>
                <center>
                <table border="1" width="80%" class="tabla_detalle">
                    <tr>                        
                        <td  class='tabla_detalle_columna_derecha' >Clasificacion
                        <td>
                        <select  id="cmb_clase" name="cmb_clase" >
                            <c:forEach var="row" items="${clase.clases}">
                                <option value="<c:out value="${row.claseId}"/>"  ${tipserv.t_tipserv.claseId.claseId == row.claseId ? "selected" : ""} >
                                     <c:out value="${row.descripcion}"/>
                                </option>
                            </c:forEach>                                
                        </select>                     
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Actividad :</td>
                        <td>
                            <input type="text" id="txt_tipserv_descripcion" name="txt_tipserv_descripcion" size="50" maxlength="255"  value="<c:out value="${tipserv.t_tipserv.descripcion}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Prioridad :</td>
                        <td>
                            <input required type="text" id="txt_tipserv_prioridad" name="txt_tipserv_prioridad" size="50" maxlength="255"  value="<c:out value="${tipserv.t_tipserv.prioridadId}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Costo de Actividad :</td>
                        <td>
                            <input  required type="text" id="txt_tipserv_precio" name="txt_tipserv_precio" size="50" maxlength="255"  value="<c:out value="${tipserv.t_tipserv.prioridadId}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Costo de Diagnostico :</td>
                        <td>
                            <input  required type="text" id="txt_precio_diagnostico" name="txt_precio_diagnostico" size="50" maxlength="255"  value="<c:out value="${tipserv.t_tipserv.prioridadId}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Materiales :</td>
                        <td>
                            <select id='cmb_material' name="cmb_material"  size="4" multiple="multiple">
                                <c:forEach var="row" items="${producto.getT_maeproTipos('MAT')}">
                                    <option value="<c:out value="${row.codPro}"/>" ${fn:contains(items,row.codPro) ? 'selected':''}  >
                                         <c:out value="${row.nomPro}"/>
                                    </option>
                                </c:forEach>                                
                            </select>
                            <script type="text/javascript">
                            // run pre selected options
                            $('#cmb_material').multiSelect({
                                keepOrder: true,
                                selectableHeader: "<div class='custom-header'><center><font color=red>SELECCIONAR</div>",
                                selectionHeader:  "<div class='custom-header'><center><font color=red>SELECCIONADOS</div>"
                            });
                            </script>
                        </td>
                    </tr>
                </table>                    
                        
                <div>
                            <input type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="color: blue;" >
                            &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="SALIR" onclick='cancelar()' style="color: red;">
                </div>
            </center>
        </form>
    </body>
    <script type="text/javascript">      
        var submitFormCount = 0;
        function cancelar(){
            location.replace("listaTipo.jsp");
        }
        function enviarFormulario(){
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            var modulo = trim( document.getElementById("cmb_tipserv_modulo").value );                
            if( modulo=='0' || modulo==null) 
            //$('cmb_tipserv_modulo').value=trim($('cmb_tipserv_modulo').value);
            //if($('cmb_tipserv_modulo').value=='0' || $('cmb_tipserv_modulo').value==null) 
            {
                alert('Ingrese modulo');
                $('cmb_tipserv_modulo').focus();
                $('cmb_tipserv_modulo').select();
                return false;
            }
            
            var nombre = trim( document.getElementById("txt_tipserv_descripcion").value );                
            if( nombre=='' || nombre==null) 
            //$('txt_tipserv_descripcion').value=trim($('txt_tipserv_descripcion').value);
            //if($('txt_tipserv_descripcion').value=='' || $('txt_tipserv_descripcion').value==null)
            {
                alert('Ingrese el nombre ');
                $('txt_tipserv_descripcion').focus();
                $('txt_tipserv_descripcion').select();
                return false;
            }           
            submitFormCount=submitFormCount+1;
        return true;
        }
        window.onload=function() {
        // document.getElementById("cmb_tipserv_tipserv").value = "somethingelse";    
        //  attach the click event handler to the radio button            
        //    var radios = document.forms[0].elements["txt_tipserv_nivel"];
        //    for (var i = [0]; i < radios.length; i++)            
        //     radios[i].onclick=radioClicked;          
        }            
        function radioClicked() { // inactivo
         switch(this.value) {
             case "modulo" :
                 document.forms[0].elements["cmb_tipserv_tipserv"].disabled=true;
                // document.forms[0].elements["cmb_tipserv_tipserv"].value=" ";
                 break;  
             case "submenu" :
                 document.forms[0].elements["cmb_tipserv_tipserv"].disabled=false;
                // document.forms[0].elements["cmb_tipserv_modulo"].value="1";
                 break;  }
        }
        function sub_menu(){
            location.replace("listaTipserv.jsp");
        }
        
                    
 </script>    
</html>
