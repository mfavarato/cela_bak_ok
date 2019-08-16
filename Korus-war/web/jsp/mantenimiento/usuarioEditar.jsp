<%@page import="com.sun.org.apache.xerces.internal.impl.dv.util.Base64"%>
<%@page import="java.io.OutputStream"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %> 
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%@ include file="/WEB-INF/jspf/sesion.jspf" %>
<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.mantenimiento.Usuario" %>

<jsp:useBean id="usuario" scope="request" class="fw1war.mantenimiento.Usuario" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />
<jsp:useBean id="ptovta"   scope="request" class="fw1war.general.PtoVta" />
<jsp:useBean id="empresa"  scope="request" class="fw1war.general.Empresa" />
<jsp:useBean id="alias"  scope="request" class="fw1war.general.TabDet" />

<% usuario.cargaEditar(request, response, session);%>
    <% usuario.procesaEditar(request, response, session);%>
<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/js/multi-select/css/multi-select.css"/> 

    </head>
    <body onload="enCarga()" >
        <center><h2>Personas <c:out value="${usuario.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>

        <form action=""  id="form_usuario" name="form_usuario" method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
            <c:set var="empresas"  value = "${fn:join(usuario.empresas, '-')}"/>
            <center>
                <table border="1" width="75%" class="tabla_detalle">
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Nombres:</td>
                        <td>
                            <input type="text" id="txt_usuario_nombres" name="txt_usuario_nombres" size="80" maxlength="255"  value="<c:out value="${usuario.usuario.nombres}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Apellido Paterno:</td>
                        <td>
                            <input type="text" id="txt_usuario_apellido_paterno" name="txt_usuario_apellido_paterno" size="80" maxlength="255"  value="<c:out value="${usuario.usuario.apellidoPaterno}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Apellido Materno:</td>
                        <td>
                            <input type="text" id="txt_usuario_apellido_materno" name="txt_usuario_apellido_materno" size="80" maxlength="255"  value="<c:out value="${usuario.usuario.apellidoMaterno}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Email:</td>
                        <td>
                            <input type="text" id="txt_usuario_email" name="txt_usuario_email" size="80" maxlength="255"  value="<c:out value="${usuario.usuario.email}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Login:</td>
                        <td>
                            <input type="text" id="txt_usuario_usuario" name="txt_usuario_usuario" size="70" maxlength="255"  value="<c:out value="${usuario.usuario.usuario}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Clave:</td>
                        <td>
                            <input type="password" id="txt_usuario_clave" name="txt_usuario_clave" size="80" maxlength="255"  value="<c:out value="${usuario.usuario.clave}"/>" >
                        </td>
                    </tr>
<%-- 
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Empresas :</td>
                        <td>
                            <select id='cmb_usuario_empresa' name="cmb_usuario_empresa"  multiple="multiple">
                                <c:forEach var="row" items="${empresa.empresas}"> 
                                    <option value="<c:out value="${row.empresaId}"/>" ${fn:contains(empresas,row.empresaId) ? 'selected':''}  >
                                         <c:out value="${row.nombre}"/>
                                    </option>
                                </c:forEach>                                
                            </select>
                            <script type="text/javascript">
                            // run pre selected options
                            $('#cmb_usuario_empresa').multiSelect({
                                keepOrder: true,
                                selectableHeader: "<div class='custom-header'><center><font color=red>SELECCIONAR</div>",
                                selectionHeader:  "<div class='custom-header'><center><font color=red>SELECCIONADOS</div>"
                            });
                            </script>
                        </td>
--%>
                    
                    </tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Rol:</td>
                        <td>
                            <select id="cmb_usuario_rol" name="cmb_usuario_rol">
                                <option value="0"></option>
                                <%=usuario.getRoles()%>
                            </select>

                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Nivel:</td>
                        <td>
                            <input type="number" id="txt_usuario_nivel" name="txt_usuario_nivel" min="0" max="9"  value="<c:out value="${usuario.usuario.nivel }"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Ubicación</td>
                        <td>
                            
                        ${alias.getCodespe('place')}&nbsp<select  id="cmb_centro" name="cmb_centro" style="width: 200px" >
                                <option> </option>
                                <c:forEach var="row" items="${ptovta.centros}">
                                    <option ${usuario.usuario.centrocentroId.centroId== row.centroId ? "selected" : ""}  value="<c:out value="${row.centroId}"/>">
                                         <c:out value="${row.descripcion}"/>
                                    </option>
                                </c:forEach>                                
                        </select>
                        ${alias.getCodespe('room')}&nbsp;<select    id="cmb_room" name="cmb_room" >
                                <option> </option>
                                <c:forEach var="row" items="${ptovta.rooms}">
                                    <option ${usuario.usuario.roomroomId.roomId== row.roomId ? "selected" : ""}  value="<c:out value="${row.roomId}"/>">
                                         <c:out value="${row.descripcion}"/>
                                    </option>
                                </c:forEach>                                
                        </select>
                        ${alias.getCodespe('floor')}&nbsp;<select    id="cmb_floor" name="cmb_floor" >
                                <option> </option>
                                <c:forEach var="row" items="${ptovta.floors}">
                                    <option ${usuario.usuario.floorfloorId.floorId== row.floorId ? "selected" : ""}  value="<c:out value="${row.floorId}"/>">
                                         <c:out value="${row.descripcion}"/>
                                    </option>
                                </c:forEach>                                
                        </select>
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Estado:</td>
                        <td>
                            <select id="cmb_usuario_estadoId" name="cmb_usuario_estadoId">
                                <option ${usuario.usuario.estadoId == 1 ? "selected" : ""} value="1" > Activo </option>
                                <option ${usuario.usuario.estadoId == 9 ? "selected" : ""} value="9">  Inactivo </option>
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
            $('txt_rol_descripcion').focus();
        }
        function cancelar(){
            location.replace("usuarioLista.jsp");

        }
        function enviarFormulario(){
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }

            var f = document.forms['form_usuario'];
            if (!Validator.isEmail(f.txt_usuario_email))  {
		alert('Invalid email.');
                $('txt_usuario_email').focus();
                $('txt_usuario_email').select();
                return false;
            }

            $('txt_usuario_nombres').value=trim($('txt_usuario_nombres').value);
            if($('txt_usuario_nombres').value==''){
                alert('Ingrese el nombre.');
                $('txt_usuario_nombres').focus();
                $('txt_usuario_nombres').select();
                return false;
            }

            $('txt_usuario_nombres').value=trim($('txt_usuario_nombres').value);
            if($('txt_usuario_nombres').value==''){
                alert('Ingrese el nombre.');
                $('txt_usuario_nombres').focus();
                $('txt_usuario_nombres').select();
                return false;
            }

            submitFormCount=submitFormCount+1;
            return true;
        }


    </script>
</html>
