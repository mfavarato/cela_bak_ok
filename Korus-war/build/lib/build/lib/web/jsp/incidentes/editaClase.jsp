<%-- 
    Document   : editaClase
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.general.Clase" %>

<jsp:useBean id="ticket"  scope="request" class="ticket.action.TicketAction" />
<jsp:useBean id="clase"  scope="request" class="fw1war.general.Clase" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />

<% clase.cargaEditar(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% clase.procesaEditar(request, response, session);%>
</c:if>

<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    <body onload="" >
        <center><h2>Clasificacion de Incidencias <c:out value="${clase.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_clase" name="form_clase" method="post" onsubmit="return enviarFormulario();" >
            <center>
                <table border="1" width="60%" class="tabla_detalle">
                    <tr>                        
                        <td  class='tabla_detalle_columna_derecha' >Tipo de Incidencia
                        <td>
                        <select  id="cmb_categoria" name="cmb_categoria" >
                            <c:forEach var="row" items="${ticket.categorias}">
                                <option ${clase.t_clase.categoriaID.categoriaId == row.categoriaId ? "selected" : ""}  value="<c:out value="${row.categoriaId}"/>">
                                     <c:out value="${row.descripcion}"/>
                                </option>
                            </c:forEach>                                
                        </select> 
                    
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_derecha" >Clasificacion :</td>
                        <td>
                            <input type="text" id="txt_clase_descripcion" name="txt_clase_descripcion" size="50" maxlength="255"  value="<c:out value="${clase.t_clase.descripcion}"/>" >
                        </td>
                    </tr>
                </table>                    
                <div>
                            <input type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="color: blue;" >
                            &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
                </div>
            </center>
        </form>
    </body>
    <script type="text/javascript">      
        var submitFormCount = 0;
        function cancelar(){
            location.replace("listaClase.jsp");
        }
        function enviarFormulario(){
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            var modulo = trim( document.getElementById("cmb_clase_modulo").value );                
            if( modulo=='0' || modulo==null) 
            //$('cmb_clase_modulo').value=trim($('cmb_clase_modulo').value);
            //if($('cmb_clase_modulo').value=='0' || $('cmb_clase_modulo').value==null) 
            {
                alert('Ingrese modulo');
                $('cmb_clase_modulo').focus();
                $('cmb_clase_modulo').select();
                return false;
            }
            
            var nombre = trim( document.getElementById("txt_clase_descripcion").value );                
            if( nombre=='' || nombre==null) 
            //$('txt_clase_descripcion').value=trim($('txt_clase_descripcion').value);
            //if($('txt_clase_descripcion').value=='' || $('txt_clase_descripcion').value==null)
            {
                alert('Ingrese el nombre ');
                $('txt_clase_descripcion').focus();
                $('txt_clase_descripcion').select();
                return false;
            }           
            submitFormCount=submitFormCount+1;
        return true;
        }
        window.onload=function() {
        // document.getElementById("cmb_clase_clase").value = "somethingelse";    
        //  attach the click event handler to the radio button            
        //    var radios = document.forms[0].elements["txt_clase_nivel"];
        //    for (var i = [0]; i < radios.length; i++)            
        //     radios[i].onclick=radioClicked;          
        }            
        function radioClicked() { // inactivo
         switch(this.value) {
             case "modulo" :
                 document.forms[0].elements["cmb_clase_clase"].disabled=true;
                // document.forms[0].elements["cmb_clase_clase"].value=" ";
                 break;  
             case "submenu" :
                 document.forms[0].elements["cmb_clase_clase"].disabled=false;
                // document.forms[0].elements["cmb_clase_modulo"].value="1";
                 break;  }
        }
        function sub_menu(){
            location.replace("listaClase.jsp");
        }
        
                    
 </script>    
</html>
