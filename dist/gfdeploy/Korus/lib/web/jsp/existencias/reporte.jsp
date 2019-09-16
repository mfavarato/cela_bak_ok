
<%-- 
    Created on : 19/07/2013, 11:40:46 AM
    Author     : Mario 

--%> 

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>


    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <script type="text/javascript" src='../../js/prototype.js'> </script>        
        <script type="text/javascript" src="../../js/jquery-1.7.1.js"></script>
    </head>    
    <body topmargin="0" bottommargin="0" leftmargin="0" rightmargin="0" >
    <%@ include file="/WEB-INF/jspf/paginaCabecera.jspf" %>
        <center><h2>Reporte de Movimientos de Almacen </h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>        
        <form action="<c:out value='${pageContext.request.contextPath}'/>/PdfMovimiento" target="_blank" id="form_param" name="form_param" method="get"  >
        <table border="0"  align="center" width="120"  >
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Marca:</td>
                        <td>
                            <select id="txt_marca" name="txt_marca">
                                    <option value="ESTEE"    ${"ESTEE"    == pedido.t_VTAPEDIDO.estado ? 'selected="selected"' : ''} >ESTEE</option>
                                    <option value="MAC"      ${"MAC"      == pedido.t_VTAPEDIDO.estado ? 'selected="selected"' : ''} >MAC</option>
                                    <option value="CLINIQUE" ${"CLINIQUE" == pedido.t_VTAPEDIDO.estado ? 'selected="selected"' : ''} >CLINIQUE</option>
                                    <option value="KORUS"    ${"KORUS"    == pedido.t_VTAPEDIDO.estado ? 'selected="selected"' : ''} >KORUS</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Desde</td>
                        <td>
                            <input required type="date" id="txt_fecha_desde" name="txt_fecha_desde" size="10" maxlength="10"  >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Hasta</td>
                        <td>
                            <input required type="date" id="txt_fecha_hasta" name="txt_fecha_hasta" size="10" maxlength="10"  >
                        </td>
                    </tr>
                    <tr>                       
                        <td colspan=2 align="center"> 
                            <input type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="color: blue;" >
                            &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
                        </td>
                    </tr>
        </table>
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
        function imprimeMovimiento()  {
            var f = document.forms['form_param'];
            var par1 = $('txt_marca').value;
            var par2 = $('txt_fecha_desde').value;
            var par3 = $('txt_fecha_hasta').value;  
            alert(f.txt_marca);
            alert("par111"+$('txt_marca').value);
            alert(par2);
            alert(par3);
            document.location.href='<c:out value="${pageContext.request.contextPath}"/>/PdfMovimiento?marca='+par1+'&desde='+par2+'&hasta='+par3;
        }        
     
    </script>    
    </html>
