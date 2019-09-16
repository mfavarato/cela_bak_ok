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
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />

<c:if test="${param.resultadoEditar=='1'}" >
    <c:set var="mensaje" value="El registro fue grabado correctamente." />    
</c:if>
<% ticket.cargaImagen(request, response, session);%>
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
              display: block;
              font-size:10px;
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
        </style>        
    </head>
    <script src="<c:out value="${pageContext.request.contextPath}" />/js/image-compressor-master/dist/image-compressor.js"></script> 
    <body>
    <center><c:out value="${ticket.modo}"/> 
    <font  size="10" color=blue><strong><c:out value="${ticket.ticket.ticketId}"/></strong></font>
        <form id="formId"  method="post"  enctype="multipart/form-data">
            <center>
            <tr>
            <div class="new_img">Seleccione Imagen</div><br>
            <table CELLSPACING=1 cellpadding=10 border="2" width="700px">
                    <td colspan="2"  class='td_columna_derecha'  >
                    <input  style="display:none" type="file" id="files" name="files[]" multiple accept="image/*" />
                    <c:forEach var="row" items="${ticket.getFotos_antes(ticket.ticket.ticketId)}">
                            <span class="pip">
                            <img id='img1' class='zoom' src="data:image/jpeg;base64,${row.base64}"  title='${row.descripcion}' ><br/>
                            <br/><span><input type="checkbox" id="borrar" name="borrar"  value="${row.imagenid}"  >Borrar</span>
                            </span>
                    </c:forEach>
            </table>
            <tr><h2>Pre-Diagnostico</h2>
            <table id="actividades" CELLSPACING=1 cellpadding=10 border="2"  width="700px" >
                <tr>
                        <td class='td_columna_derecha' >Grupo
                        <td class='td_columna_derecha' >Actividad
                        <td class='td_columna_derecha' >Cantidad
                <tr> 
                    <td class='td_columna_derecha' ><a class="iconEdit"  onclick ="categoriaSola(${ticket.ticket.categoriaId});" ></a>
                        <select   onchange="clase(this);" id="cmb_clase" name="cmb_clase" >
                            <option></option>
                            <option value="<c:out value="${ticket.ticket.clase}"/>">
                            <c:out value="${ticket.getNombreClase(ticket.ticket.clase)}"/>
                            </option>
                        </select>
                        <generalFiles:TagFileAjaxCategoriaSola clase="cmb_clase" tipo="cmb_tipo"/>                            
                        <generalFiles:TagFileAjaxCategoriaClase clase="cmb_clase" tipo="cmb_tipo"/>                            
                    <td class='td_columna_derecha' >
                        <select id="cmb_tipo" name="cmb_tipo" >
                            <option></option>
                            <option  value="<c:out value="${tipoId}"/>">
                                <c:out value="${ticket.ticket.tipServtipServId.descripcion}"/>
                            </option>
                        </select>&nbsp;&nbsp;
                    <td class='td_columna_derecha' >
                    <input type="text" id="txt_cantidad" name="txt_cantidad" size="2" maxlength="2" value="1" >
                    <a class="iconAdd"  onclick="actividad(this , <c:out value='${ticket.ticket.ticketId}'/>)" ></a>
                    <generalFiles:TagFileAjaxAgregaActividad actividad="tipoId"/>                                
                    <generalFiles:TagFileAjaxCategoriaClaseSola clase="cmb_clase" tipo="cmb_tipo"/>                                         
                    <c:forEach var="row" items="${ticket.getActividades(ticket.ticket.ticketId)}"> 
                        <tr>
                        <td class='td_columna_derecha'><a class="iconNull" href='eliminaActividad.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.ticketactividadId}"/>&id=<c:out value="${row.ticketid.ticketId}"/> ' ></a>
                        <c:out value="${ticket.getNombreClase(row.tipServId.claseId.claseId)}"/>
                        <td class='td_columna_derecha'><c:out value="${row.tipServId.descripcion}"/>
                        <td class='td_columna_derecha'><c:out value="${row.canped}"/>
                    </c:forEach> 
            </table>
            <table  CELLSPACING=1 cellpadding=10 border="2"  width="700px">
                <tr>  
                <td colspan="2"   align="middle">
                    &nbsp;<input  type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="font-size:18px; color:red"  onclick="$('#loading').show();"/>
                    &nbsp;<input type="button"  value="SALIR" onclick='cancelar()' style="font-size:18px; color:blue" >
            </table>
            </center>
        </form>
        <div id="loading" style="display:none"><center>
         &nbsp;&nbsp;<img src="../../images/enProceso.gif" height="40" width="40"  >
        </div>
    </body>
    <script type="text/javascript">
    var submitFormCount = 0 ;       
    var filesToUpload = [];
        $('.new_img').bind("click" , function () {
            $('#files').click();
        });
        /////
        $(document).ready(function() {
            $("#files").on("change", function(e) {
            var files = e.target.files,
            filesLength = files.length;
                for (var i = 0; i < filesLength; i++) {
                    var f = files[i];
                    var fileId = f.name;
                    //alert(f.name);
                    var allowedExtensions = /(\.jpg|\.jpeg|\.jfif)$/i;
                    if(!allowedExtensions.exec(fileId)){
                        alert('La extension debe ser  .jpeg/.jpg/.bmp ');
                    } else {                                       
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
                    }; // if allowedExtensions
                } // end for
            }); // end onchange
        }); // end ready function  
        
        $( '#formId' ).submit( function( e ) {
            e.preventDefault();
            var form = $('form')[0]; // You need to use standard javascript object here
            var fd = new FormData(form);            
            for (var i = 0; i < filesToUpload.length; ++i) {
                var id = filesToUpload[i].id;
                fd.append('newFiles[]', filesToUpload[i].file);            
                fd.append('newDescripcion', document.getElementById(id).value);            
            }
            
            $.ajax( {
                url: '<c:out value="${pageContext.request.contextPath}" />/Imagenes?cod=<c:out value="${ticket.ticket.ticketId}"/>&tipo=1',
                type: 'POST', // importante post                
                data: fd,
                processData: false,
                contentType: false,
                success: function() {
                    //location.replace('listaIncidente.jsp?cod=<c:out value='${ticket.ticket.ticketId}'/>');
                    location.replace('listaIncidente.jsp');
                },
                error: function() {
                   alert("Intente nuevamente");
                }
            });
        });        
        
        $('#city').keyup(function () {
              var valthis = $(this).val().toLowerCase();
              var num = 0;
              $('select#cmb_ptovta>option').each(function () {
                  var text = $(this).text().toLowerCase();
                  if(text.indexOf(valthis) !== -1)  
                      {$(this).show(); $(this).prop('selected',true);}
                  else{$(this).hide();}
                   });
        });  
        function nuevo(){
            location.replace('editaIncidente.jsp?titulo=<c:out value="${ticket.titulo}"/>' );
        }        
        function cancelar(){
            var imgVal = $('#img1').val();
            var filVal = $( "#files" ).val();
            if( typeof imgVal === 'undefined' && filVal=='' ){
                    alert(" No se ha registrado ninguna FOTO !!");
            }
            location.replace('listaIncidente.jsp?titulo=<c:out value="${ticket.titulo}"/>' );
            //if(document.getElementById("files").value==""){
            //        alert(" No se ha registrado ninguna FOTO !!");
            //}
            //location.replace('listaIncidente.jsp?titulo=<c:out value="${ticket.titulo}"/>' );
        }
        function enviarFormulario(){   
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            submitFormCount=submitFormCount+1;
            return true;
        }
        var rotation = 0;
        function rotar(elemento){
            rotation += 90;
            $(elemento).rotate(rotation);
        }
        //            
        function rotarxx(elemento,degree){
            var canvas = document.createElement("canvas");
            canvas.setAttribute("id", "hidden-canvas");
            canvas.style.display = "none";
            //
            var context = canvas.getContext("2d");
            var image = new Image();
            image.src = document.getElementById(elemento).src;
            //use translated width and height for new canvas
            canvas.width  = image.width;
            canvas.height = image.height;
            //
            context.translate(image.width, image.height);
            context.rotate(degree * Math.PI / 90);
            context.drawImage(image, 0, 0);
            var rotatedImageSrc =  canvas.toDataURL();
            $('#img').attr('src', rotatedImageSrc); 
            canvas.toBlob(function(blob) {
            var newImg = document.createElement("img_antesx"),
            url = URL.createObjectURL(blob);
            newImg.onload = function() {
            // no longer need to read the blob so it's revoked
            URL.revokeObjectURL(url);
            };
            newImg.src = url;
            document.body.appendChild(newImg);
            });     
        }
        function init() {
          var inputFile = document.getElementById('img_antes');
          inputFile.addEventListener('change', mostrarImagen, false);
          
          var inputFile1 = document.getElementById('img_antes1');
          inputFile1.addEventListener('change', mostrarImagen1, false);
        }
        function mostrarImagen(event) {
          var file = event.target.files[0];
          var reader = new FileReader();
          reader.onload = function(event) {
            var img = document.getElementById('img');
            img.src= event.target.result;
          }
          reader.readAsDataURL(file);
        }
        function mostrarImagen1(event1) {
          var file1 = event1.target.files[0];
          var reader1 = new FileReader();
          reader1.onload = function(event1) {
            var img1 = document.getElementById('img1');
            img1.src= event1.target.result;
          }
          reader1.readAsDataURL(file1);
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
        //$('#dvOcultar').show();
        $(function(){
                $('.fantasma').change(function(){
                if(!$(this).prop('checked')){
                    $('#dvOcultar').hide();
                }else{
                    document.forms[0].submit();
                    $('#dvOcultar').show();
                }
          })
        })
        $(function mostrar(){
                if(!$('.fantasma').prop('checked') ){
                    $('#dvOcultar').hide();
                }else{
                    $('#dvOcultar').show();
                }
        })
    </script>    
</html>
