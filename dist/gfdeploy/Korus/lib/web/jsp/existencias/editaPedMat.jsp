<%-- 
    Document   : editaModulo
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 

<%@include file="/WEB-INF/jspf/sesion.jspf" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.existencias.Almacen" %>

<%@page import="java.util.*" %>

<jsp:useBean id="pedido"  scope="request" class= "fw1war.existencias.Pedido" />
<jsp:useBean id="formula" scope="request" class= "fw1war.cosest.Formula" />
<jsp:useBean id="nota"    scope="request" class= "fw1war.existencias.NotaAlmacen" />
<jsp:useBean id="almacen" scope="request" class= "fw1war.existencias.Almacen" />
<jsp:useBean id="tipo"    scope="request" class= "fw1war.general.TipMov" />
<jsp:useBean id="clase"   scope="request" class= "fw1war.general.ClaMov" />
<jsp:useBean id="mensaje" scope="request" class= "java.lang.String" />

<c:if test="${not empty param.btn_aceptar}">
    <% pedido.generaNota(request, response, session);%>
</c:if>
<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    <%@ include file="/WEB-INF/jspf/paginaCabecera.jspf" %>    
    <body topmargin="0" bottommargin="0" leftmargin="0" rightmargin="0" onload="enCarga()" >
        <center><h2>PEDIDO DE MATERIALES <c:out value="${almacen.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_almacen" name="form_almacen" method="post" onsubmit="return enviarFormulario();" >
            <center>
            <%= pedido.procesaDetalle(request, response, session)%>
            <table> 
            <tr>
                <td colspan=2 align="center"> 
                    <input type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="color: blue;" >
                    &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
                </td>
            </tr>
            </table>
            </center>
        </form>
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">
        var submitFormCount = 0;
        function enCarga(){
        }
        function cancelar(){
            location.replace('<c:out value="${pageContext.request.contextPath}" />/index.jsp');
        }
        function enviarFormulario(){
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            submitFormCount=submitFormCount+1;
            return true;
        }
        function tipmov(v)  { 
        var d1="none"; 
        var d2="block"; 
        switch(v)  { 
            case "T10": { // transferencia
            d1="block"; 
            d2="block"; 
            } 
            break; 
        } 
        document.getElementById('cmb_almacen_origen').style.display=d2; 
        document.getElementById('cmb_almacen_destino').style.display=d1; 
        } 
        
        function selydestodos(form,activa) {
        for(i=0;i<form.elements.length;i++) {
            if(form.elements[i].type=="checkbox") {
                form.elements[i].checked=activa;
             }
         }
        var inputs = document.getElementsByTagName("input");
        for (i=0; i < inputs.length; i++) {            
            if (inputs[i].type == "text") {
             if (inputs[i].name.substring(0, 14) === "can_pendiente_") {
                var secuencia = trim(inputs[i].name.substring(14));
                if (activa) {
                     document.getElementById(inputs[i].name).value =  document.getElementById("cantidad"+secuencia).value ;
                }else{
                     document.getElementById(inputs[i].name).value = 0;                    
                }
             }
            }
         }
        }
        
        function handleClick(key,cantidad,activa) {
            if (activa)  {
            //document.getElementById("can_pendiente_"+key).value = cantidad;
            document.getElementById("can_pendiente_"+key).value = document.getElementById("cantidad"+key).value ;
            }else{
            document.getElementById("can_pendiente_"+key).value = 0;
            }            
        }            
    </script>    
</html>
