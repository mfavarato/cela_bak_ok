<%-- 
    Document   : editaCategoria
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.general.Categoria" %>

<jsp:useBean id="categoria"  scope="request" class="fw1war.general.Categoria" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />

<% categoria.cargaEditar(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% categoria.procesaEditar(request, response, session);%>
</c:if>

<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    <body onload="" >
    <center><h2>${categoria.titulo}&nbsp;&nbsp;<c:out value="${categoria.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_categoria" name="form_categoria" method="post" onsubmit="return enviarFormulario();" >
            <center>
                <table border="1" width="60%" class="tabla_detalle">
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Descripción :</td>
                        <td>
                            <input type="text" id="txt_categoria_descripcion" name="txt_categoria_descripcion" size="50" maxlength="255"  value="<c:out value="${categoria.t_categoria.descripcion}"/>" >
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
            location.replace('listaCategoria.jsp?titulo=<c:out value="${categoria.titulo}"/>' );
        }
        function enviarFormulario(){
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            var modulo = trim( document.getElementById("cmb_categoria_modulo").value );                
            if( modulo=='0' || modulo==null) 
            //$('cmb_categoria_modulo').value=trim($('cmb_categoria_modulo').value);
            //if($('cmb_categoria_modulo').value=='0' || $('cmb_categoria_modulo').value==null) 
            {
                alert('Ingrese modulo');
                $('cmb_categoria_modulo').focus();
                $('cmb_categoria_modulo').select();
                return false;
            }
            
            var nombre = trim( document.getElementById("txt_categoria_descripcion").value );                
            if( nombre=='' || nombre==null) 
            //$('txt_categoria_descripcion').value=trim($('txt_categoria_descripcion').value);
            //if($('txt_categoria_descripcion').value=='' || $('txt_categoria_descripcion').value==null)
            {
                alert('Ingrese el nombre ');
                $('txt_categoria_descripcion').focus();
                $('txt_categoria_descripcion').select();
                return false;
            }           
            submitFormCount=submitFormCount+1;
        return true;
        }
        window.onload=function() {
        // document.getElementById("cmb_categoria_categoria").value = "somethingelse";    
        //  attach the click event handler to the radio button            
        //    var radios = document.forms[0].elements["txt_categoria_nivel"];
        //    for (var i = [0]; i < radios.length; i++)            
        //     radios[i].onclick=radioClicked;          
        }            
        function radioClicked() { // inactivo
         switch(this.value) {
             case "modulo" :
                 document.forms[0].elements["cmb_categoria_categoria"].disabled=true;
                // document.forms[0].elements["cmb_categoria_categoria"].value=" ";
                 break;  
             case "submenu" :
                 document.forms[0].elements["cmb_categoria_categoria"].disabled=false;
                // document.forms[0].elements["cmb_categoria_modulo"].value="1";
                 break;  }
        }
        function sub_menu(){
            location.replace("listaCategoria.jsp?titulo=<c:out value="${categoria.titulo}"/>");
        }
        
                    
 </script>    
</html>
