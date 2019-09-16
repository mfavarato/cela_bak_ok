<%-- 
    Document   : editaNotaAlmacen.jsp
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
<%@page import="fw1war.existencias.NotaAlmacen" %>

<jsp:useBean id="factura"    scope="request" class="fw1war.existencias.Pedido" />
<jsp:useBean id="pedido"    scope="request" class="fw1war.existencias.Pedido" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />
<html>

    <% pedido.cargaFac(request, response, session);%>
    <% pedido.procesaFac(request, response, session);%>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>   
    <body onload="" >
        
        <center><h2> FACTURA <c:out value="${nota.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form   method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
            <center>                
                <table border="1" width="50%" class="tabla_detalle">
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Factura </td>
                        <td><input  type="text" id="fac_numero" name="fac_numero"  maxlength="120"  value="<c:out value="${pedido.t_pedfac.numfac}"/>" ></td>
                    </tr>
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Fecha </td>
                        <td><input required type="date" id="fac_fecha" name="fac_fecha" size="12" maxlength="12"  value="<fmt:formatDate type = "date"  pattern="yyyy-MM-dd"  value="${pedido.t_pedfac.fecha}" />" ></td>
                    </tr>
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> RUC</td>
                        <td><input  type="text" id="fac_ruc" name="fac_ruc" size="10" maxlength="10"  value="<c:out value="${pedido.t_pedfac.ruc}"/>" ></td>
                    </tr>
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Razon Social</td>
                        <td><input  type="text" id="fac_proveedor" name="fac_proveedor" size="15" maxlength="15"  value="<c:out value="${pedido.t_pedfac.razsoc}"/>" ></td>
                    </tr>
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Importe</td>
                        <td><input  type="text" id="fac_importe" name="fac_importe" size="15" maxlength="15"  value="<c:out value="${pedido.t_pedfac.importe}"/>" ></td>
                    </tr>
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Imagen</td>
                        <td>
                            <input   type="file" id="fac_imagen" name="fac_imagen" >
                            <img id='img' class='zooml' src="data:image/jpeg;base64,${row.base64}"  ></td>
                            
                        </td>
                    </tr>
                </table>
                    <tr>
                        <td colspan=2 align="center"> 
                            <input type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="color: blue;"  onclick="$('#loading').show();">
                            &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
                        </td>
                    </tr>
            </center>
        <div id="loading" style="display:none"><center>
         &nbsp;&nbsp;<img src="../../images/enProceso.gif" height="40" width="40"  >
        </div>
        </form>
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">
        var submitFormCount = 0;
        function enCarga(){
        }
        function cancelar(){            
            location.replace('editaPedido.jsp?&numped=<c:out value="${pedido.numped}"/>');
        }
        function enviarFormulario(){
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }            
            $('txt_modulo_descripcion').value=trim($('txt_modulo_descripcion').value);
            if($('txt_modulo_descripcion').value==''){
                alert('Ingrese la descripción del modulo.');
                $('txt_modulo_descripcion').focus();
                $('txt_modulo_descripcion').select();
                return false;
            }           
            if($('dat_fecha').value === ""){
                alert('Ingrese fecha de movimiento');
                $('dat_fecha').focus();
                $('dat_fecha').select();
                return false;
            }           
        submitFormCount=submitFormCount+1;
        return true;
        }
    var submitFormCount = 0 ;       
    var filesToUpload = [];
        $(document).ready(function() {
            $("#files").on("change", function(e) {
            var files = e.target.files,
            filesLength = files.length;
                for (var i = 0; i < filesLength; i++) {
                    var f = files[i];
                    var fileId = f.name;
                    //alert(f.name);
                    var fileReader = new FileReader();
                    fileReader.onload = (function(theFile) {
                    return function(e) {
                        var file = e.target;
                        $("<span class=\"pip\">" +
                            "<img class=\"zoom\" src=\"" + e.target.result + "\" title=\"" + theFile.name + "\"/>" +
                            "<br/><span><textarea rows='2' cols='25' name='descripcion' id='"+theFile.name+"' /></span>" +
                            "</span>").insertAfter("#files");
                    };
                    })(f);
                    fileReader.readAsDataURL(f);
                } // end for
            }); // end onchange
        }); // end ready function  
        
    </script>    
</html>
