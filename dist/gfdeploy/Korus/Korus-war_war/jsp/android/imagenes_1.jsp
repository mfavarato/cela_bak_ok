<%-- 
    Document   : edita Nota de almacen
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
--%>
<%@ page contentType="text/html; charset=UTF-8"%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 
<jsp:useBean id="producto" scope="request" class= "fw1war.existencias.Producto" />
<jsp:useBean id="ticket"   scope="request" class= "ticket.action.TicketAction" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />
<%@include file="/WEB-INF/jspf/sesion.jspf" %>

<% ticket.cargaAndroid1(request, response, session);%>
<html>
<head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js_1.jspf" %>
        <%@ include file="/WEB-INF/jspf/css_1.jspf" %>        
        <link type="text/css" rel="stylesheet" href="<c:out value="${pageContext.request.contextPath}" />/css/imagenes.css"/>                
</head>
    <script src="<c:out value="${pageContext.request.contextPath}" />/js/image-compressor-master/dist/image-compressor.js"></script> 
    <body onload="enCarga()">
        <form id="myForm" name="myForm" action="<% ticket.procesaEditarAndroid1(request, response, session);%>"  method="post" onsubmit="return enviarFormulario();" >
        <div id="registro" >
        <center><font color=red><font style="font-size:32px" ><c:out value="${mensaje}"/>
                <table  CELLSPACING=10 cellpadding=10 border="1" width="100%">
                    <tr>  
                        <td colspan="2"  align="center"  ><font style="font-size:52px; color:#FFFFFF" >Tipo de Incidencia 
                        <br><select required id="cmb_categoria" name="cmb_categoria" style="background-size:52px;
                                                                                -moz-appearance:none;
                                                                                -webkit-appearance:none;
                                                                                -ms-appearance:none;
                                                                                -o-appearance:none;
                                                                                appearance:none;
                                                                                cursor:pointer"  onchange ="incidencia(this);" >                                                                                
                            <option></option>
                            <c:forEach var="row" items="${ticket.categorias}">
                                <option ${ticket.ticket.categoriaId == row.categoriaId ? "selected" : ""}  value="<c:out value="${row.categoriaId}"/>">
                                     <c:out value="${row.descripcion}"/>
                                </option>
                            </c:forEach>                                
                        </select>
                        <generalFiles:TagFileAjaxIncidencia categoria="cmb_categoria" incidencia="cmb_incidencia" />
                    <tr>  
                        <td colspan="2"  align="center"  ><font style="font-size:52px; color:#FFFFFF" >Incidencia
                        <br><select required id="cmb_incidencia" name="cmb_incidencia" style="background-size:52px;
                                                                                -moz-appearance:none;
                                                                                -webkit-appearance:none;
                                                                                -ms-appearance:none;
                                                                                -o-appearance:none;
                                                                                appearance:none;
                                                                                cursor:pointer">
                            <option selected value="<c:out value="${ticket.ticket.incidenteId}"/>">
                                <c:out value="${ticket.getNombreIncidencia(ticket.ticket.incidenteId)}"/>
                            </option>
                        </select>
                    <tr> 
                        <td colspan="2"  align="center"  ><font style="font-size:52px; color:#FFFFFF" >Comentario
                        <br><input type="text" id="txt_descripcion" name="txt_descripcion" style="font-size:52px; width:80%;" value="${ticket.ticket.descripcion}">
                    <tr>  
                        <td align="center" onclick="document.getElementById('files').click();"><font style="font-size:52px; color:#FFFFFF" >Imagenes
                        <br><input  style="display:none" type="file" id="files" name="files[]" multiple accept="image/*" />
                        <output id="result"  />
                    <tr>                        
                        <td colspan="2" align="middle"><br><br>
                        <input id="btn_diagnostico" type="button" value="DIAGNOSTICO" style="font-size:64px; color:#00ff00 "  onClick="$('#loading').show();"></input>
                </table>
        </div>
    </form>
    <div id="loading" style="display:none"><center>
        <img src="../../images/enProceso.gif" height="180" width="180"  >
    </div>
</body>
<script>
var submitFormCount = 0;    
$('select').css('font-size', '52px');    
    function enCarga(){    
    //Check File API support
        var filesInput = document.getElementById("files");
        filesInput.addEventListener("change", function(event){
        var files = event.target.files; //FileList object
        var output = document.getElementById("result");        
        var myForm = document.getElementById('myForm');
            for(var i = 0; i< files.length; i++) {
                const file = files[i];
                var picReader = new FileReader();
                picReader.addEventListener("load",function(event){
                var picFile = event.target;
                var div = document.createElement("td");
                div.innerHTML = "<img class='thumbnail' src='" + picFile.result + "'/>";
                output.insertBefore(div,null);            
                });
                 //Read the image
                picReader.readAsDataURL(file);
                fd.append('files[]', file );        
            }
        });
    }
    function enviarFormulario(){
        if (submitFormCount != 0) {
            alert('La transacción ya fue enviada espere por favor.');
            return false;
        }
        var filesInput = document.getElementById("files");
        filesInput.addEventListener("change", function(event){
        var files = event.target.files; //FileList object
        fd = new FormData(myForm);                
            for(var i = 0; i< files.length; i++) {
                const file = files[i];
                // compress fie
                const imageCompressor = new ImageCompressor();          
                imageCompressor.compress(file)
                .then((result) => {fd.set('files[]', result)};  
            }
        });        
        // ajax summit
        $.ajax({
            url: '<c:out value="${pageContext.request.contextPath}" />/jsp/utiles/agregaTicket.jsp',
            data: fd,
            method: 'POST',
            type: 'POST',
            cache: false,
            contentType: false, // NEEDED, DON'T OMIT THIS (requires jQuery 1.6+)
            processData: false, // NEEDED, DON'T OMIT THIS
            success: function() {
               //alert("ok");
            },
            error: function() {
               //alert("error");
            }
        });
        submitFormCount=submitFormCount+1;
    return true;
    }

</script> 
</html>
    