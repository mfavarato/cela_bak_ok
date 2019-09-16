<%-- 
    Document   : editaRoom
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.general.Room" %>

<jsp:useBean id="alias"  scope="request" class="fw1war.general.TabDet" />
<jsp:useBean id="room"  scope="request" class="fw1war.general.Room" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />

<% room.cargaEditar(request, response, session);%>
<% room.procesaEditar(request, response, session);%>

<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    <body onload="" >
        <center><h2>${alias.getCodespe('room')} <c:out value="${room.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_room" name="form_room" method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
            <center>
                <table border="1" width="60%" class="tabla_detalle">
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha">Codigo :</td>
                        <td>
                            <input type="text" id="txt_room_codigo" name="txt_room_codigo" size="10" maxlength="255"  value="<c:out value="${room.room.codigo}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Descripción :</td>
                        <td>
                            <input type="text" id="txt_room_descripcion" name="txt_room_descripcion" size="50" maxlength="255"  value="<c:out value="${room.room.descripcion}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Direccion :</td>
                        <td>
                            <input type="text" id="txt_centro_direccion" name="txt_direccion" size="50" maxlength="255"  value="<c:out value="${room.room.direccion}"/>" >
                        </td>
                    </tr>
<%-- 
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Distrito :</td>
                        <td>
                            <select  id="cmb_distrito" name="cmb_distrito" >
                                <c:forEach var="row" items="${room.distritos}">
                                    <option ${room.room.idubigeo== row.idubigeo ? "selected" : ""}  value="<c:out value="${row.idubigeo}"/>">
                                         <c:out value="${row.nombre}"/>
                                    </option>
                                </c:forEach>                                
                            </select>
                            
                        </td>                    
                    </tr>
--%>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Referencia :</td>
                        <td>
                            <input type="text" id="txt_referencia" name="txt_referencia" size="50" maxlength="255"  value="<c:out value="${room.room.referencia}"/>" >
                        </td>
                    </tr>
                    <tr> 
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha">Carta Compromiso:</td>
                        <td>
                            <input   type="file" id="adjunto1" name="adjunto1" >
                            <c:if test="${not empty room.room.adjunto1}" >                        
                                <input  type="hidden" id="adjunto" name="adjunto" value="1" > 
                                <a href="${pageContext.request.contextPath}/PdfAdjunto1?id=<c:out value="${room.room.roomId}"/>" target="_blank" >
                                <img src="../../images/pdf.gif" height="14" width="14"/></a>
                            </c:if>
                            
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha">Lista de Personal:</td>
                        <td>
                            <input    type="file" id="adjunto2" name="adjunto2" >
                            <c:if test="${not empty room.room.adjunto2}" >
                                <input  type="hidden" id="adjunto" name="adjunto" value="1" > 
                                <img src="../../images/pdf.gif" height="14" width="14"/></a>
                            </c:if>
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha">SCTR :</td>
                        <td>
                            <input  type="file" id="adjunto3" name="adjunto3" >
                            <c:if test="${not empty room.room.adjunto3}" >                        
                                <input  type="hidden" id="adjunto" name="adjunto" value="1" > 
                                <img src="../../images/pdf.gif" height="14" width="14"/></a>
                            </c:if>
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
            location.replace("listaRoom.jsp");
        }
        function enviarFormulario(){
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            
        submitFormCount=submitFormCount+1;
        return true;
        }
        window.onload=function() {
        // document.getElementById("cmb_room_room").value = "somethingelse";    
        //  attach the click event handler to the radio button            
        //    var radios = document.forms[0].elements["txt_room_nivel"];
        //    for (var i = [0]; i < radios.length; i++)            
        //     radios[i].onclick=radioClicked;          
        }            
        function radioClicked() { // inactivo
         switch(this.value) {
             case "modulo" :
                 document.forms[0].elements["cmb_room_room"].disabled=true;
                // document.forms[0].elements["cmb_room_room"].value=" ";
                 break;  
             case "submenu" :
                 document.forms[0].elements["cmb_room_room"].disabled=false;
                // document.forms[0].elements["cmb_room_modulo"].value="1";
                 break;  }
        }
        function sub_menu(){
            location.replace("listaRoom.jsp");
        }
        
                    
 </script>    
</html>
