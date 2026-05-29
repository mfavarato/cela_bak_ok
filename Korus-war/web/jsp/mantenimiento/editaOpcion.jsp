<%-- 
    Document   : editaOpcion
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<a href="editaOpcion.jsp"></a>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.mantenimiento.Opcion" %>

<jsp:useBean id="opcion"  scope="request" class="fw1war.mantenimiento.Opcion" />
<jsp:useBean id="modulo"  scope="request" class="fw1war.mantenimiento.Modulo" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />

<% opcion.cargaEditar(request, response, session);%>
<% opcion.procesaEditar(request, response, session);%>

<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
<%-- 
	Form field tooltip
--%>
    </head>
    <body>
        <center><h2>Menú <c:out value="${opcion.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
            <center>
                <table border="1" width="500px" class="tabla_detalle">
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Módulo:</td>
                        <td>
                            <select id="cmb_opcion_modulo" name="cmb_opcion_modulo" onchange="modulo(this);" >
                                <option></option>
                                <c:forEach var="modulo" items="${modulo.modulos}">
                                    <option ${opcion.opcion.modulo.moduloId == modulo.moduloId ? "selected" : ""}  value="<c:out value="${modulo.moduloId}"/>">
                                        <c:out value="${modulo.descripcion}"/>
                                    </option>
                                </c:forEach>
                            </select>
                            <generalFiles:TagFileAjaxModulo modulo="cmb_opcion_modulo" opcion="cmb_opcion_opcion"/>                            
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Opción:</td>
                        <td>
                            <select title="Debe modificar el Modulo para habilitar la lista de opciones "  id="cmb_opcion_opcion" name="cmb_opcion_opcion" >
                                <option selected  value="<c:out value="${opcion.opcion.itemId}"/>">
                                    <c:out value="${opcion.getDescripcionItemId(opcion.opcion.itemId)}"/>
                                </option>
                            </select>
                        </td>
                    </tr>                    
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Nombre :</td>
                        <td>
                            <input type="text" id="txt_opcion_descripcion" name="txt_opcion_descripcion" size="70" maxlength="255"  value="<c:out value="${opcion.opcion.descripcion}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda" >Programa :</td>
                        <td>
                            <input type="text" id="txt_opcion_url" name="txt_opcion_url" size="70"
                                   maxlength="255" 
                                   value="<c:out value="${opcion.opcion.url}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Icono:</td>
                        <td align="left"><input type="hidden" name="ubica_icono" value="IconServlet">
                            <input type="file" id="fil_opcion_imagen" name="fil_opcion_imagen" >
                                <img src="${pageContext.request.contextPath}/IconServlet?id=<c:out value="${opcion.opcion.opcionId}"/>" border="0" vspace="0" hspace="0" height="15" width="12"  />  
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Secuencia:</td>
                        <td>
                            <input type="text" id="txt_opcion_secuencia" name="txt_opcion_secuencia" size="3" maxlength="3"  value="<c:out value="${opcion.opcion.secuencia}"/>" required >
                        </td>
                    </tr>
                    
                    
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Estado :</td>
                        <td>
                            <select  id="cmb_opcion_estado" name="cmb_opcion_estado"  >
                                <option ${opcion.opcion.estado == 1 ? "selected" : ""} value="1" > Activo  </option>
                                <option ${opcion.opcion.estado == 2 ? "selected" : ""} value="2">  Inactivo </option>
                           </select>
                        </td>
                    </tr>
                </table>                    
                <div>
                            <input type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="color: blue;" >
                            &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
                </div>
            </center>
        </form>
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">      
        var submitFormCount = 0;
        function enCarga(){
            //document.forms[0].elements["cmb_opcion_modulo"].disabled=true;
            //document.forms[0].elements["cmb_opcion_opcion"].disabled=true;
           //  if( $('cmb_opcion_opcion').value!='0'){
           //         equipoZonal($('cmb_opcion_opcion'));
           //     }
        }
        function cancelar(){
            location.replace("listaOpcion.jsp");
        }
        function enviarFormulario(){
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            var modulo = trim( document.getElementById("cmb_opcion_modulo").value );                
            if( modulo=='0' || modulo==null) 
            //$('cmb_opcion_modulo').value=trim($('cmb_opcion_modulo').value);
            //if($('cmb_opcion_modulo').value=='0' || $('cmb_opcion_modulo').value==null) 
            {
                alert('Ingrese modulo');
                $('cmb_opcion_modulo').focus();
                $('cmb_opcion_modulo').select();
                return false;
            }
            
            var nombre = trim( document.getElementById("txt_opcion_descripcion").value );                
            if( nombre=='' || nombre==null) 
            //$('txt_opcion_descripcion').value=trim($('txt_opcion_descripcion').value);
            //if($('txt_opcion_descripcion').value=='' || $('txt_opcion_descripcion').value==null)
            {
                alert('Ingrese el nombre ');
                $('txt_opcion_descripcion').focus();
                $('txt_opcion_descripcion').select();
                return false;
            }           
            submitFormCount=submitFormCount+1;
        return true;
        }
        window.onload=function() {
        // document.getElementById("cmb_opcion_opcion").value = "somethingelse";    
        //  attach the click event handler to the radio button            
        //    var radios = document.forms[0].elements["txt_opcion_nivel"];
        //    for (var i = [0]; i < radios.length; i++)            
        //     radios[i].onclick=radioClicked;          
        }            
        function radioClicked() { // inactivo
         switch(this.value) {
             case "modulo" :
                 document.forms[0].elements["cmb_opcion_opcion"].disabled=true;
                // document.forms[0].elements["cmb_opcion_opcion"].value=" ";
                 break;  
             case "submenu" :
                 document.forms[0].elements["cmb_opcion_opcion"].disabled=false;
                // document.forms[0].elements["cmb_opcion_modulo"].value="1";
                 break;  }
        }
        function sub_menu(){
            location.replace("listaOpcion.jsp");
        }
        
                    
 </script>    
</html>
