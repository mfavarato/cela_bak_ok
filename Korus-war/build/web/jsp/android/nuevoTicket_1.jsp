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


<% ticket.cargaAndroid(request, response, session);%>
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
        <form id="miform" action="<% ticket.procesaEditarAndroid1(request, response, session);%>"  method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
        <center><font color=red><font style="font-size:32px" ><c:out value="${mensaje}"/>
                <div id="registro" ><center>
                <table  CELLSPACING=50 cellpadding=20 border="1" width="100%">
                    <tr>  
                        <td colspan="2"  align="center"  ><font style="font-size:52px; color:#FFFFFF" >Tipo de Incidencia 
                        <br><select id="cmb_categoria" name="cmb_categoria" style="background-size:52px;
                                                                                -moz-appearance:none;
                                                                                -webkit-appearance:none;
                                                                                -ms-appearance:none;
                                                                                -o-appearance:none;
                                                                                appearance:none;
                                                                                cursor:pointer"  onclick ="incidencia(this);" >                                                                                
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
                        <br><select  id="cmb_incidencia" name="cmb_incidencia" style="background-size:52px;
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
                        <td colspan="2"  align="center"  ><font style="font-size:52px; color:#FFFFFF" >Descripción
                        <br><input type="text" id="txt_descripcion" name="txt_descripcion" style="font-size:52px;" value="${ticket.ticket.descripcion}">
                    <tr>                      
                        <td colspan="2"  align="center"  >
                            <table width="100%"  border="0">
                            <tr>
                                <td align="center" onclick="document.getElementById('img_antes').click();">
                                <img id="img"  src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto") %>"  width="360px" height="360px" />                      
                                <input style="display:none" type="file" id="img_antes" name="img_antes"   accept="image/*"  class="hidden" /> 
                                <td  align="center" onclick="document.getElementById('img_antes1').click();">
                                <img id="img1" src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto1") %>"  width="360px" height="360px"/>                             
                                <input style="display:none" type="file" id="img_antes1" name="img_antes1"   accept="image/*"  class="hidden"  />
                            </table>
                    <tr>                        
                        <td colspan="2" align="middle"><br><br>
                            <input  type="submit" id="btn_diagnostico"  name="btn_diagnostico" value="DIAGNOSTICO" style="font-size:48px; color:#00ff00"   onclick="$('#registro').hide();$('#diagnostico').show();"/>
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="SALIR" onclick='cancelar()' style="font-size:48px; color:blue" >
                </table>
                </div>
                <div id="diagnostico"  ><center>
                            <table  CELLSPACING=50 cellpadding=20 border="1" width="100%">
                            <tr>
                                <td align="center" onclick="document.getElementById('img_despues').click();">
                                <img id="img4"  src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto4") %>"  width="360px" height="360px" />                      
                                <input style="display:none" type="file" id="img_despues" name="img_despues"   accept="image/*"  class="hidden" /> 
                                <td  align="center" onclick="document.getElementById('img_despues1').click();">
                                <img id="img5" src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto5") %>"  width="360px" height="360px"/>                             
                                <input style="display:none" type="file" id="img_despues1" name="img_despues1"   accept="image/*"  class="hidden"  />
                            <tr>  
                                <td align="center" onclick="document.getElementById('img_despues2').click();">
                                <img id="img6"  src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto6") %>"  width="360px" height="360px" />                      
                                <input style="display:none" type="file" id="img_despues2" name="img_despues2"   accept="image/*"  class="hidden" /> 
                                <td  align="center" onclick="document.getElementById('img_despues3').click();">
                                <img id="img7" src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto7") %>"  width="360px" height="360px"/>                             
                                <input style="display:none" type="file" id="img_despues3" name="img_despues3"   accept="image/*"  class="hidden"  />
                            </table>
                    <tr> 
                        <td colspan="2"  align="center"  ><font style="font-size:52px; color:#FFFFFF" >Observaciones
                        <br><textarea rows="2"  cols="30" id="txt_descripcion" name="txt_descripcion" style="font-size:52px;
                                                                                -moz-appearance:none;
                                                                                -webkit-appearance:none;
                                                                                -ms-appearance:none;
                                                                                -o-appearance:none;
                                                                                appearance:none;
                                                                                cursor:pointer">
                            
                        ${ticket.ticket.descripcion}
                        </textarea>
                </table>                        
                <table  id="actividades"  CELLSPACING=1 cellpadding=10 border="2" width="100%" >
                    <tr>
                            <td><font style="font-size:50px" >Grupo&nbsp;&nbsp;
                                <a class="iconEdita"  onclick ="categoriaSola(${ticket.ticket.categoriaId});" ></a>
                            <td><font style="font-size:50px" >Actividad
                            <td><font style="font-size:50px" >Cantidad
                    <tr> 
                        <td>
                            <select  onclick="clase(this);" id="cmb_clase" name="cmb_clase" style="background-size:52px; width:250px;
                                                                                -moz-appearance:none;
                                                                                -webkit-appearance:none;
                                                                                -ms-appearance:none;
                                                                                -o-appearance:none;
                                                                                appearance:none;
                                                                                cursor:pointer"  >
                                <option></option>
                                <option value="<c:out value="${ticket.ticket.clase}"/>">
                                <c:out value="${ticket.getNombreClase(ticket.ticket.clase)}"/>
                                </option>
                            </select>
                            <generalFiles:TagFileAjaxCategoriaSola clase="cmb_clase" tipo="cmb_tipo"/>                            
                            <generalFiles:TagFileAjaxCategoriaClase clase="cmb_clase" tipo="cmb_tipo"/>                            
                        <td>
                            <select id="cmb_tipo" name="cmb_tipo" style="background-size:52px; width:640px;
                                                                                -moz-appearance:none;
                                                                                -webkit-appearance:none;
                                                                                -ms-appearance:none;
                                                                                -o-appearance:none;
                                                                                appearance:none;
                                                                                cursor:pointer"  >
                                <option></option>
                                <option  value="<c:out value="${tipoId}"/>">
                                    <c:out value="${ticket.ticket.tipServtipServId.descripcion}"/>
                                </option>
                            </select>&nbsp;&nbsp;
                        <td>
                        <input type="text" id="txt_cantidad" name="txt_cantidad" size="2" maxlength="2" value="1" >
                        <a class="iconAdd"  onclick="actividad(this , <c:out value='${ticket.ticket.ticketId}'/>)" ></a>
                        <generalFiles:TagFileAjaxAgregaActividad actividad="tipoId"/>                                
                        <generalFiles:TagFileAjaxCategoriaClaseSola clase="cmb_clase" tipo="cmb_tipo"/>                                         
                        <c:forEach var="row" items="${ticket.getActividades(ticket.ticket.ticketId)}"> 
                            <tr>
                            <td><a class="iconNull" href='eliminaActividad.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.ticketactividadId}"/>&id=<c:out value="${row.ticketid.ticketId}"/> ' ></a>
                            <td><font style="font-size:48px" ><c:out value="${row.tipServId.descripcion}"/>
                            <td><font style="font-size:48px" ><c:out value="${row.canped}"/>
                        </c:forEach> 
                    <tr>                        
                        <td colspan="3" align="middle"><br><br>
                            <input  type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="font-size:48px; color:#00ff00"   onclick="$('#diagnostico').show();"/>
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="SALIR" onclick='cancelar()' style="font-size:48px; color:blue" >
                </table>                        
                </div>                        
            </center>
        </form>
    </body>
    <script type="text/javascript">
        var rotation = 0;
        $('select').css('font-size', '64px');
        $("#cmb_tipo").selectBoxIt({
                autoWidth: false
        });
        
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
          // antes  
          var inputFile = document.getElementById('img_antes');
          inputFile.addEventListener('change', mostrarImagen, false);          
          var inputFile1 = document.getElementById('img_antes1');
          inputFile1.addEventListener('change', mostrarImagen1, false);
          // despues
          var inputFile4 = document.getElementById('img_despues');
          inputFile4.addEventListener('change', mostrarImagen4, false);
          var inputFile5 = document.getElementById('img_despues1');
          inputFile5.addEventListener('change', mostrarImagen5, false);
          var inputFile6 = document.getElementById('img_despues2');
          inputFile6.addEventListener('change', mostrarImagen6, false);
          var inputFile7 = document.getElementById('img_despues3');
          inputFile7.addEventListener('change', mostrarImagen7, false);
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
        function mostrarImagen4(event4) {
          var file4 = event4.target.files[0];
          var reader4 = new FileReader();
          reader4.onload = function(event4) {
            var img4 = document.getElementById('img4');
            img4.src= event4.target.result;
          }
          reader4.readAsDataURL(file4);
        }
        function mostrarImagen5(event5) {
          var file5 = event5.target.files[0];
          var reader5 = new FileReader();
          reader5.onload = function(event5) {
            var img5 = document.getElementById('img5');
            img5.src= event5.target.result;
          }
          reader5.readAsDataURL(file5);
        }
        function mostrarImagen6(event6) {
          var file6 = event6.target.files[0];
          var reader6 = new FileReader();
          reader6.onload = function(event6) {
            var img6 = document.getElementById('img6');
            img6.src= event6.target.result;
          }
          reader6.readAsDataURL(file6);
        }
        function mostrarImagen7(event7) {
          var file7 = event7.target.files[0];
          var reader7 = new FileReader();
          reader7.onload = function(event7) {
            var img7 = document.getElementById('img7');
            img7.src= event7.target.result;
          }
          reader7.readAsDataURL(file7);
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
                document.getElementById("img_antes").innerHTML ='<input style="display:none" type="file" id="img_antes"  name="img_antes"  accept="image/*"  class="hidden"  capture="camera" />';
                document.getElementById("img_antes1").innerHTML='<input style="display:none" type="file" id="img_antes1" name="img_antes1" accept="image/*"  class="hidden"  capture="camera" />';
                //
                document.getElementById("img_despues" ).innerHTML='<input style="display:none" type="file" id="img_despues"  name="img_despues"  accept="image/*"  class="hidden"  capture="camera" />';
                document.getElementById("img_despues1").innerHTML='<input style="display:none" type="file" id="img_despues1" name="img_despues1" accept="image/*"  class="hidden"  capture="camera" />';
                document.getElementById("img_despues2").innerHTML='<input style="display:none" type="file" id="img_despues2" name="img_despues2" accept="image/*"  class="hidden"  capture="camera" />';
                document.getElementById("img_despues3").innerHTML='<input style="display:none" type="file" id="img_despues3" name="img_despues3" accept="image/*"  class="hidden"  capture="camera" />';
               };
             });
           });

        
    </script>    
</html>
