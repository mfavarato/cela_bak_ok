<%-- 
    Document   : edita 
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
                        <c:out value="${ticket.ticket.descripcion}" escapeXml="false"/> 
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="ticket.action.TicketAction" %>

<jsp:useBean id="usuario" scope="request" class="fw1war.mantenimiento.Usuario" />
<jsp:useBean id="ticket"  scope="request" class="ticket.action.TicketAction" />
<jsp:useBean id="producto"    scope="request" class="fw1war.existencias.Producto" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />
<jsp:useBean id="titulo"  scope="request" class= "fw1war.seguridad.Titulo" />
<% titulo.cargaTitulo(request, response, session);%>
<% ticket.cargaEditar(request, response, session);%>
<html>  
     <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <style type="text/css">
            .pip {
              display: inline-block;
              margin: 10px 10px 0 0;
            }
            .remove {
          margin-left: 15px;
          width:auto;  
              display: block;
              font-size:12px;
              background: #444;
              border: 1px solid black;
              color: white;
              text-align: center;
              cursor: pointer;
            }
            .remove:hover {
              background: white;
              color: black;
            }            
            img.verticalcenter {
                display: table-cell;
                height: 400px;
                vertical-align: middle;
            }
            img.center {
            display: block;
            margin-left: auto;
            margin-right: auto;
            }
        span.container {
           float: left;
        }        
        </style>        
    </head>
    <script src="<c:out value="${pageContext.request.contextPath}" />/js/image-compressor-master/dist/image-compressor.js"></script>    
    <body>
    <center><h2>ATENDER</h2>&nbsp;&nbsp;<c:out value="${ticket.modo}"/> 
    <font  size="10" color=blue><strong><c:out value="${ticket.ticket.ticketId}"/></strong></font>
        <form id="formId"  method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
            <center>
                <table  CELLSPACING=1 cellpadding=10 border="2" width="700px" >
                    <tr>                        
                        <td class='td_columna_derecha' >Punto de Venta
                        <td class='td_columna_derecha' >
                        <c:out value="${ticket.ticket.ptoVtaptoVtaId.centrocentroId.descripcion}"/>-<c:out value="${ticket.ticket.ptoVtaptoVtaId.roomroomId.descripcion}"/>-<c:out value="${ticket.ticket.ptoVtaptoVtaId.floorfloorId.descripcion}"/>
                    <tr>  
                        <td class='td_columna_derecha' >Reportado por
                        <td class='td_columna_derecha' ><c:out value="${ticket.ticket.solicitado}"/> &nbsp;&nbsp;  <fmt:formatDate type = "date"  pattern="E dd-MM-yyyy"  value="${ticket.ticket.fecreg}" />
                    <tr>  
                        <td class='td_columna_derecha' >Incidencia 
                        <td class='td_columna_derecha' ><c:out value="${ticket.getNombreIncidencia(ticket.ticket.incidenteId)}"/>
                </table>
                <table  CELLSPACING=1 cellpadding=10 border="2" width="700px" >
                        <tr><h2>Imagenes Antes</h2>
                        <c:forEach var="row" items="${ticket.getFotos_antes(ticket.ticket.ticketId)}">
                                <img id="img1" class='zoom' src="data:image/jpeg;base64,${row.base64}"  title='${row.descripcion}' >
                        </c:forEach>
                        <tr><h2>Ingresar Imagenes </h2>
                        <table CELLSPACING=1 cellpadding=10 border="2" width="700px">
                                <td colspan="2"  class='td_columna_derecha'  onclick="document.getElementById('files').click();"  >
                                <input  type="file" style="display:none" id="files" name="files[]" multiple accept="image/*" />
                                <c:forEach var="row" items="${ticket.getFotos_despues(ticket.ticket.ticketId)}">
                                        <img id='img2' class='zoom' src="data:image/jpeg;base64,${row.base64}"  title='${row.descripcion}' >
                                </c:forEach>
                        </table>
                <table  CELLSPACING=1 cellpadding=10 border="2" width="700px" >
                    <tr>  
                    <td colspan="2"   align="middle">
                        &nbsp;<input  type="submit" id="btn_aceptar"  name="btn_aceptar" value="SIGUIENTE" style="font-size:18px; color:red"  />
                        &nbsp;<input type="button"  value="SALIR" onclick='cancelar()' style="font-size:18px; color:blue" >
                </table>
        </form>
        <div id="loading" style="display:none"><center>
         &nbsp;&nbsp;<img src="../../images/enProceso.gif" height="40" width="40"  >
        </div>
    </body>
    <script type="text/javascript">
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
                    // compress file
                    const imageCompressor = new ImageCompressor();     
                    imageCompressor.compress(f)
                    .then((result) => {
                        filesToUpload.push({
                            id: result.name,
                            file: result
                        });
                    }); // end compress                      
                } // end for
            }); // end onchange
        }); // end ready function  
        
        $('#formId').submit( function( e ) {
            e.preventDefault();
            //var fd = new FormData('#formId');  
            var fd = new FormData(this);
            for (var i = 0; i < filesToUpload.length; ++i) {
                var id = filesToUpload[i].id;
                fd.append('files[]', filesToUpload[i].file);            
                fd.append('descripcion', document.getElementById(id).value);            
            }
            $.ajax( {
                url: '<c:out value="${pageContext.request.contextPath}" />/Imagenes?cod=<c:out value="${ticket.ticket.ticketId}"/>&tipo=2',
                type: 'POST',                
                data: fd,
                processData: false,
                contentType: false,
                success: function() {
                            var imgVal = $('#img2').val();
                            var filVal = $( "#files" ).val();
                            if( typeof imgVal === 'undefined' && filVal=='' ){
                                alert("Ingrese FOTO para continuar ...");
                            }else{
                                location.replace('editaAtender.jsp?cod=<c:out value='${ticket.ticket.ticketId}'/>');
                            }
                },
                error: function() {
                   alert("error");
                }
            });
        });        
        function cancelar(){
            location.replace('listaAtender.jsp?titulo=<c:out value="${ticket.titulo}"/>' );
        }
        function enviarFormulario(){   
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            submitFormCount=submitFormCount+1;
            return true;
        }
        
        window.addEventListener('load', init, false);  
        function b64toBlob(b64Data, contentType, sliceSize) {
                contentType = contentType || '';
                sliceSize = sliceSize || 512;

                var byteCharacters = atob(b64Data);
                var byteArrays = [];

                for (var offset = 0; offset < byteCharacters.length; offset += sliceSize) {
                    var slice = byteCharacters.slice(offset, offset + sliceSize);

                    var byteNumbers = new Array(slice.length);
                    for (var i = 0; i < slice.length; i++) {
                        byteNumbers[i] = slice.charCodeAt(i);
                    }

                    var byteArray = new Uint8Array(byteNumbers);

                    byteArrays.push(byteArray);
                }
              var blob = new Blob(byteArrays, {type: contentType});
              return blob;
        }
        $(function()
        {
         $('[name="galeria"]').change(function()
         {
           if ($(this).is(':checked')) {                   
            document.getElementById("img_antes").innerHTML ='<input style="display:none" type="file" id="img_antes"  name="img_antes"  accept="image/*"  class="hidden"  capture="camera" />';
            document.getElementById("img_antes1").innerHTML='<input style="display:none" type="file" id="img_antes1" name="img_antes1" accept="image/*"  class="hidden"  capture="camera" />';
           };
         });
        });
        function siguiente(){
            if (!$( "#imagen" ).length || !$( "#files" ).length ) {
                alert(" Se debe registrar FOTO del incidente");
                return false;
            }else{                
                location.replace('editaAtender.jsp?cod=<c:out value='${ticket.ticket.ticketId}'/>');
            }
        }
    </script>    
</html>
