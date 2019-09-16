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
<%@include file="/WEB-INF/jspf/sesion_android.jspf" %>

<c:if test="${param.resultadoEditar=='1'}" >
    <c:set var="mensaje" value="El registro fue grabado correctamente." />
</c:if>


<% ticket.cargaAndroid2(request, response, session);%>
<% ticket.procesaEditarAndroid2(request, response, session);%>
<html>  
     <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js_1.jspf" %>
        <%@ include file="/WEB-INF/jspf/css_1.jspf" %>        
        <style type="text/css">
        label {display: inline-block; width: 6em;}
        .rojo {color:#FF0000;}
        .azul {color:#B8D7FF;}
        .verde {color:#009900}
        .naranja {color:#E47211;}
        .negro  {color:#000}
        .blink_text {animation:1s blinker linear infinite;  -webkit-animation:1s blinker linear infinite; -moz-animation:1s blinker linear infinite;  color: #B8D7FF;  }

            @-moz-keyframes blinker {  
             0% { opacity: 1.0; }
             50% { opacity: 0.0; }
             100% { opacity: 1.0; }
             }

            @-webkit-keyframes blinker {  
             0% { opacity: 1.0; }
             50% { opacity: 0.0; }
             100% { opacity: 1.0; }
             }

            @keyframes blinker {  
             0% { opacity: 1.0; }
             50% { opacity: 0.0; }
             100% { opacity: 1.0; }
            }
            @media screen and (max-width: 600px) {
               table {
            width:100%;
             }
            }
            input[type=checkbox] {
              transform: scale(1.5);
            }
            .zoom {
                padding: 0px;
                /*transition: transform .5s;  Animation */
                transition-timing-function: cubic-bezier(0.2, 0.4, 0.7, 0.8);
                width: 360px;
                height: 360px;
                margin: 0 auto;
            }

            .zoom:hover {
                transform: scale(5); /* (150% zoom - Note: if the zoom is too large, it will go outside of the viewport) */
            }
            
            
        </style>
     </head>
    <body>
        <form action=""  method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
        <div id="registro" >
        <center><font color=red><font style="font-size:32px" ><c:out value="${mensaje}"/>
                <table  CELLSPACING=20 cellpadding=20 border="1" width="100%">
                    <tr>  
                        <td colspan="2"  align="center"  ><font style="font-size:52px; color:#FFFFFF" >
                        <c:out value="${ticket.getNombreIncidencia(ticket.ticket.incidenteId)}"/>
                    <tr>  
                        <td align="center" onclick="document.getElementById('img_despues').click();">
                        <img id="img"  src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto4") %>"  width="360px" height="360px" />                      
                        <input style="display:none" type="file" id="img_despues" name="img_despues"   accept="image/*"  class="hidden" /> 
                        <td  align="center" onclick="document.getElementById('img_despues1').click();">
                        <img id="img1" src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto5") %>"  width="360px" height="360px"/>                             
                        <input style="display:none" type="file" id="img_despues1" name="img_despues1"   accept="image/*"  class="hidden"  />
                    <tr>  
                        <td align="center" onclick="document.getElementById('img_despues2').click();">
                        <img id="img2"  src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto6") %>"  width="360px" height="360px" />                      
                        <input style="display:none" type="file" id="img_despues2" name="img_despues2"   accept="image/*"  class="hidden" /> 
                        <td  align="center" onclick="document.getElementById('img_despues3').click();">
                        <img id="img3" src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto7") %>"  width="360px" height="360px"/>                             
                        <input style="display:none" type="file" id="img_despues3" name="img_despues3"   accept="image/*"  class="hidden"  />
                    <tr>                        
                        <td colspan="2" align="middle"><br><br>
                        <input  type="submit" id="btn_atencion"  name="btn_atencion" value="ATENDER" style="font-size:48px; color:#00ff00"   onclick="$('#loading').show();" />
                </table>
        </div>
        </form>
        <div id="loading" style="display:none"><center>
            <img src="../../images/enProceso.gif" height="240" width="240"  >
        </div>
        <script language="JavaScript">
            //document.miform.submit()
        </script>                            
    </body>
    <script type="text/javascript">
        //////////////////////////
        var rotation = 0;
        $('select').css('font-size', '52px');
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
            //
            //document.getElementById('rotar').addEventListener('click', function() {
            //genero un blob del canvas
            //$('#img_antes').value= canvas.toBlob(function(blob) {
            //  console.log('Este es el blob: ', blob);
            //}, 'image/jpeg', 0.95);
            //}
            //)            
        
        function cancelar(){
            location.replace('listaTicket.jsp' );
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
            submitFormCount=submitFormCount+1;
            return true;
        }
        function init() {
          // despues  
          var inputFile = document.getElementById('img_despues');
          inputFile.addEventListener('change', mostrarImagen, false); 
          
          var inputFile1 = document.getElementById('img_despues1');
          inputFile1.addEventListener('change', mostrarImagen1, false);
          
          var inputFile2 = document.getElementById('img_despues2');
          inputFile2.addEventListener('change', mostrarImagen2, false);
          
          var inputFile3 = document.getElementById('img_despues3');
          inputFile3.addEventListener('change', mostrarImagen3, false);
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
        

        function mostrarImagen2(event2) {
          var file2 = event2.target.files[0];
          var reader2 = new FileReader();
          reader2.onload = function(event2) {
            var img2 = document.getElementById('img2');
            img2.src= event2.target.result;
          }
          reader2.readAsDataURL(file2);
        }

        function mostrarImagen3(event3) {
          var file3 = event3.target.files[0];
          var reader3 = new FileReader();
          reader3.onload = function(event3) {
            var img3 = document.getElementById('img3');
            img3.src= event3.target.result;
          }
          reader3.readAsDataURL(file3);
        }
        
        window.addEventListener('load', init, false);  
        ////
        /**
         * Convert a base64 string in a Blob according to the data and contentType.
         * 
         * @param b64Data {String} Pure base64 string without contentType
         * @param contentType {String} the content type of the file i.e (image/jpeg - image/png - text/plain)
         * @param sliceSize {Int} SliceSize to process the byteCharacters
         * @see http://stackoverflow.com/questions/16245767/creating-a-blob-from-a-base64-string-in-javascript
         * @return Blob
         */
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
             document.getElementById("img_despues").innerHTML ='<input style="display:none" type="file" id="img_despues"  name="img_despues"  accept="image/*"  class="hidden"  capture="camera" />';
             document.getElementById("img_despues1").innerHTML='<input style="display:none" type="file" id="img_despues1" name="img_despues1" accept="image/*"  class="hidden"  capture="camera" />';
             document.getElementById("img_despues2").innerHTML='<input style="display:none" type="file" id="img_despues2" name="img_despues2" accept="image/*"  class="hidden"  capture="camera" />';
             document.getElementById("img_despues3").innerHTML='<input style="display:none" type="file" id="img_despues3" name="img_despues3" accept="image/*"  class="hidden"  capture="camera" />';
            };
          });
        });

        
    </script>    
</html>
