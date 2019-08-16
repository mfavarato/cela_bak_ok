<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="/WEB-INF/jspf/sesion.jspf" %>
<%@page pageEncoding="ISO-8859-1" 
        contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.mantenimiento.Rol" %>

<jsp:useBean id="rol" scope="request" class="fw1war.mantenimiento.Rol" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />

<jsp:setProperty name="rol" property="usuarioID" value="${param.usuarioID}" />


<% rol.cargaEditar(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}" >
    <% rol.procesaEditar(request, response, session);%>
</c:if>

<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>        
    </head>
    <body onload="enCarga()" >
        <center><h2>ROLES: <c:out value="${rol.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_rol" name="form_rol" method="post" onsubmit="return enviarFormulario();">
            <center>
                <table border="1" width="480px" class="tabla_detalle">
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Descripción:</td>
                        <td>
                            <input type="text" id="txt_rol_descripcion" name="txt_rol_descripcion" size="70" maxlength="255"  value="<c:out value="${rol.rol.descripcion}"/>" >
                    </tr>
                    <tr>
                        <td nowrap valign="top" class="tabla_detalle_columna_izquierda">Seleccionar Todo&nbsp;&nbsp;</td>
                        <td>
                            <input type=checkbox onclick="selydestodos(this.form,this.checked);">
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top" class="tabla_detalle_columna_izquierda">Opciones:</td>
                        <td>
                            <%=rol.getOpciones()%>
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
            $('txt_rol_descripcion').focus();
        }
        function cancelar(){
            location.replace("listaRol.jsp");

        }
        function enviarFormulario(){
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }

            $('txt_rol_descripcion').value=trim($('txt_rol_descripcion').value);
            if($('txt_rol_descripcion').value==''){
                alert('Ingrese la descripción.');
                $('txt_rol_descripcion').focus();
                $('txt_rol_descripcion').select();
                return false;
            }
           
            submitFormCount=submitFormCount+1;
            return true;
        }
        function selydestodos(form,activa)
        {
        for(i=0;i<form.elements.length;i++)
        if(form.elements[i].type=="checkbox")
        form.elements[i].checked=activa;
        }
        
        
    </script>
</html>
