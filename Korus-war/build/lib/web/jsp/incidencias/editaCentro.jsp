<%-- 
    Document   : editaCentro
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.general.Centro" %>

<jsp:useBean id="alias"  scope="request" class="fw1war.general.TabDet" />
<jsp:useBean id="centro"  scope="request" class="fw1war.general.Centro" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />
<jsp:useBean id="usuario"  scope="request" class= "fw1war.mantenimiento.Usuario"/>

<% centro.cargaEditar(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% centro.procesaEditar(request, response, session);%>
</c:if>

<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        
        
        <script type="text/javascript" src="https://www.google.com/jsapi"></script>
        <script src="https://maps.googleapis.com/maps/api/js?libraries=places&key=AIzaSyDr8u8jWL4JjMGdLIcMZ15VghoLpzIvYf4"></script>      
        <script type="text/javascript">
          google.load("visualization", "1", {packages:["map"]});
          google.setOnLoadCallback(drawMap);
          function drawMap() {
                var lat = document.getElementById("txt_centro_latitud").value;
                var lon = document.getElementById("txt_centro_longitud").value;
                var centro = document.getElementById("txt_centro_descripcion").value;
          
                var data = google.visualization.arrayToDataTable([
                  ['Lat', 'Lon', 'Name'],
                  [Number(lat), Number(lon), centro]
                  //[-12.104218, -77.061670, 'Maria Luisa']
                ]);
                var map = new google.visualization.Map(document.getElementById('map_div'));
                map.draw(data, {
                    showTip: true,
                    zoomLevel: 17,
                    mapType: "normal"
                });
                setTimeout(function () {
                    map.draw(data, {
                        showTip: true,
                        zoomLevel: 17,
                        mapType: "normal"
                    });
                }, 500);
            }
        </script>        
    </head>
    <body onload="" >
        <center><h2>${alias.getCodespe('place')} <c:out value="${centro.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_centro" name="form_centro" method="post" onsubmit="return enviarFormulario();" >
            <center>
                <table border="1" width="60%" class="tabla_detalle">
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha">Codigo :</td>
                        <td>
                            <input type="text" id="txt_centro_codigo" name="txt_centro_codigo" size="10" maxlength="255"  value="<c:out value="${centro.t_centro.codigo}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Descripción :</td>
                        <td>
                            <input type="text" id="txt_centro_descripcion" name="txt_centro_descripcion" size="50" maxlength="255"  value="<c:out value="${centro.t_centro.descripcion}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Contacto :</td>
                        <td>
                            <select  id="cmb_contacto" name="cmb_contacto" >
                                <c:forEach var="row" items="${usuario.usuarios}">
                                    <option ${centro.t_centro.contactoId1== row.usuarioId ? "selected" : ""}  value="<c:out value="${row.usuarioId}"/>">
                                         <c:out value="${row.nombres}"/>&nbsp;&nbsp;<c:out value="${row.apellidoPaterno}"/>
                                    </option>
                                </c:forEach>                                
                            </select>
                            
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Direccion :</td>
                        <td>
                            <input type="text" id="txt_centro_direccion" name="txt_centro_direccion" size="50" maxlength="255"  value="<c:out value="${centro.t_centro.direccion}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Longitud :</td>
                        <td>
                            <input type="text" id="txt_centro_longitud" name="txt_centro_longitud" size="50" maxlength="255"  value="<c:out value="${centro.t_centro.longitud}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Latitud :</td>
                        <td>
                            <input type="text" id="txt_centro_latitud" name="txt_centro_latitud" size="50" maxlength="255"  value="<c:out value="${centro.t_centro.latitud}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td colspan=2 >
                        <div id="map_div" style="width: 720px; height: 480px"></div>                
                        </td>        
                    </tr>
                    
                    
                </table>                    
                <div>
                            <input type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="color: blue;" >
                            &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="SALIR" onclick='cancelar()' style="color: red;">
                </div>
            </center>
        </form>
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">      
        var submitFormCount = 0;
        function cancelar(){
            location.replace("listaCentro.jsp");
        }
        function enviarFormulario(){
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            var modulo = trim( document.getElementById("cmb_centro_modulo").value );                
            if( modulo=='0' || modulo==null) 
            //$('cmb_centro_modulo').value=trim($('cmb_centro_modulo').value);
            //if($('cmb_centro_modulo').value=='0' || $('cmb_centro_modulo').value==null) 
            {
                alert('Ingrese modulo');
                $('cmb_centro_modulo').focus();
                $('cmb_centro_modulo').select();
                return false;
            }
            
            var nombre = trim( document.getElementById("txt_centro_descripcion").value );                
            if( nombre=='' || nombre==null) 
            //$('txt_centro_descripcion').value=trim($('txt_centro_descripcion').value);
            //if($('txt_centro_descripcion').value=='' || $('txt_centro_descripcion').value==null)
            {
                alert('Ingrese el nombre ');
                $('txt_centro_descripcion').focus();
                $('txt_centro_descripcion').select();
                return false;
            }           
            submitFormCount=submitFormCount+1;
        return true;
        }
        window.onload=function() {
        // document.getElementById("cmb_centro_centro").value = "somethingelse";    
        //  attach the click event handler to the radio button            
        //    var radios = document.forms[0].elements["txt_centro_nivel"];
        //    for (var i = [0]; i < radios.length; i++)            
        //     radios[i].onclick=radioClicked;          
        }            
        function radioClicked() { // inactivo
         switch(this.value) {
             case "modulo" :
                 document.forms[0].elements["cmb_centro_centro"].disabled=true;
                // document.forms[0].elements["cmb_centro_centro"].value=" ";
                 break;  
             case "submenu" :
                 document.forms[0].elements["cmb_centro_centro"].disabled=false;
                // document.forms[0].elements["cmb_centro_modulo"].value="1";
                 break;  }
        }
        function sub_menu(){
            location.replace("listaCentro.jsp");
        }
        
                    
 </script>    
</html>
