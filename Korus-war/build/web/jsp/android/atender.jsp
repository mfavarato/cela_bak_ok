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
<jsp:useBean id="now" class= "java.util.Date" />


<% ticket.cargaAndroid3(request, response, session);%>

<c:if test="${not empty param.btn_aceptar}">
    <% ticket.procesaEditarAndroid3(request, response, session);%>
</c:if>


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
                transform: scale(8);
                vertical-align: auto;
                position:relative;
              
            }
            input[type=text] {
                height: 60px;
                width: 50px;
            }
            select {
                height:60px;
                background-size:52px;                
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
    <c:set var="ptoVtaId" value="<%=session.getAttribute("ptoVtaId")%>" />
        <form method="post" onsubmit="return enviarFormulario();" >            
            <table  CELLSPACING=10 cellpadding=10 border="1" width="100%">
                <tr>                        
                <td colspan="2" align="middle">
                    <table  id="actividades"  CELLSPACING=1 cellpadding=10 border="2" width="100%" >
                        <tr>  
                            <td align="center"  ><font style="font-size:54px; color:#FFFFFF" >Fecha de atencion
                            <td colspan="3"  align="center" ><font style="font-size:54px; color:#FFFFFF" > 
                            <input type="date" id="dat_atencion" name="dat_atencion" style="font-size:52px;" value="<fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${empty ticket.ticket.fecprog ? now : ticket.ticket.fecprog}" pattern="yyyy-MM-dd" />" >                        <tr>
                            <td align="center" onclick ="categoriaSola(${ticket.ticket.categoriaId});" title="" ><font style="font-size:50px; color:#FFFFFF" >Grupo&nbsp;&nbsp;
                            <td align="center" ><font style="font-size:50px; color:#FFFFFF" >Actividad
                            <td align="center" ><font style="font-size:50px; color:#FFFFFF" >Cant.
                            <td align="center" >
                        <tr> 
                            <td>
                                <select  onchange="clase(this);" id="cmb_clase" name="cmb_clase" style="font-size:50px;  width:250px;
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
                                <select id="cmb_tipo" name="cmb_tipo" style="font-size:50px;  width:640px;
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
                              <input type="text" id="txt_cantidad" name="txt_cantidad" size="5" maxlength="5" value="1" style="font-size:36px;vertical-align: top;" >&nbsp;&nbsp;&nbsp;&nbsp;
                              <td>
                              <img src="${pageContext.request.contextPath}/images/descarga.png"  onclick="actividad(this , <c:out value='${ticket.ticket.ticketId}'/>)" />                                    
                              <generalFiles:TagFileAjaxAgregaActividad actividad="tipoId"/>                                
                              <generalFiles:TagFileAjaxCategoriaClaseSola clase="cmb_clase" tipo="cmb_tipo"/>                                         
                                    <c:forEach var="row" items="${ticket.getActividades(ticket.ticket.ticketId)}"> 
                                        <tr>
                                        <td colspan="2"><font style="font-size:52px; color:#000" ><c:out value="${row.tipServId.descripcion}"/>
                                        <td><font style="font-size:48px; color:#000" ><c:out value="${row.canped}"/>&nbsp;&nbsp;
                                        <td><input type="checkbox"  id="<c:out value="${row.ticketactividadId}"/>" name="<c:out value="${row.ticketactividadId}"/>"  ${row.estado == '1' ? "checked" : ""}  >
                                    </c:forEach> 
                    </table>                        
                        <tr>                        
                            <td colspan="3" align="middle"><br><br>
                            <input  type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="font-size:48px; color:blue"  onclick="$('#loading').show();"/>
                            &nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="SALIR" onclick='cancelar()' style="font-size:48px; color:red" >
                </table>                        
        </form>
        <div id="loading" style="display:none"><center>
            <img src="../../images/enProceso.gif" height="240" width="240"  >
        </div>
    </body>
    <script type="text/javascript">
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
            //window.history.back();
            location.replace('listaAtender.jsp?ptoVtaId=<c:out value="${ticket.ptoVtaId}"/>' );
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
          var inputFile4 = document.getElementById('img_despues');
          inputFile4.addEventListener('change', mostrarImagen4, false);
          var inputFile5 = document.getElementById('img_despues1');
          inputFile5.addEventListener('change', mostrarImagen5, false);
          var inputFile6 = document.getElementById('img_despues2');
          inputFile6.addEventListener('change', mostrarImagen6, false);
          var inputFile7 = document.getElementById('img_despues3');
          inputFile7.addEventListener('change', mostrarImagen7, false);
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
                document.getElementById("img_despues").innerHTML ='<input style="display:none" type="file" id="img_despues"  name="img_despues"  accept="image/*"  class="hidden"  capture="camera" />';
                document.getElementById("img_despues1").innerHTML='<input style="display:none" type="file" id="img_despues1" name="img_despues1" accept="image/*"  class="hidden"  capture="camera" />';
                document.getElementById("img_despues2").innerHTML='<input style="display:none" type="file" id="img_despues2" name="img_despues2" accept="image/*"  class="hidden"  capture="camera" />';
                document.getElementById("img_despues3").innerHTML='<input style="display:none" type="file" id="img_despues3" name="img_despues3" accept="image/*"  class="hidden"  capture="camera" />';
               };
             });
           });

        
    </script>    
</html>
