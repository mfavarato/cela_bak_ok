<%-- 
    Document   : edita Nota de almacen
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 1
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
        <style type="text/css">
input[type=range] {
  -webkit-appearance: none;
  width: 100%;
  margin: 18.8px 0;
}
input[type=range]:focus {
  outline: none;
}
input[type=range]::-webkit-slider-runnable-track {
  width: 100%;
  height: 8.4px;
  cursor: pointer;
  box-shadow: 1px 1px 1px #000000, 0px 0px 1px #0d0d0d;
  background: #3071a9;
  border-radius: 1.3px;
  border: 0.2px solid #010101;
}
input[type=range]::-webkit-slider-thumb {
  box-shadow: 10.9px 10.9px 1px #000000, 0px 0px 10.9px #0d0d0d;
  border: 1px solid #050000;
  height: 46px;
  width: 46px;
  border-radius: 47px;
  background: #ffffff;
  cursor: pointer;
  -webkit-appearance: none;
  margin-top: -19px;
}
input[type=range]:focus::-webkit-slider-runnable-track {
  background: #3f89c8;
}
input[type=range]::-moz-range-track {
  width: 100%;
  height: 8.4px;
  cursor: pointer;
  box-shadow: 1px 1px 1px #000000, 0px 0px 1px #0d0d0d;
  background: #3071a9;
  border-radius: 1.3px;
  border: 0.2px solid #010101;
}
input[type=range]::-moz-range-thumb {
  box-shadow: 10.9px 10.9px 1px #000000, 0px 0px 10.9px #0d0d0d;
  border: 1px solid #050000;
  height: 46px;
  width: 46px;
  border-radius: 47px;
  background: #ffffff;
  cursor: pointer;
}
input[type=range]::-ms-track {
  width: 100%;
  height: 8.4px;
  cursor: pointer;
  background: transparent;
  border-color: transparent;
  color: transparent;
}
input[type=range]::-ms-fill-lower {
  background: #265985;
  border: 0.2px solid #010101;
  border-radius: 2.6px;
  box-shadow: 1px 1px 1px #000000, 0px 0px 1px #0d0d0d;
}
input[type=range]::-ms-fill-upper {
  background: #3071a9;
  border: 0.2px solid #010101;
  border-radius: 2.6px;
  box-shadow: 1px 1px 1px #000000, 0px 0px 1px #0d0d0d;
}
input[type=range]::-ms-thumb {
  box-shadow: 10.9px 10.9px 1px #000000, 0px 0px 10.9px #0d0d0d;
  border: 1px solid #050000;
  height: 46px;
  width: 46px;
  border-radius: 47px;
  background: #ffffff;
  cursor: pointer;
  height: 8.4px;
}
input[type=range]:focus::-ms-fill-lower {
  background: #3071a9;
}
input[type=range]:focus::-ms-fill-upper {
  background: #3f89c8;
}
            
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
    <script src="<c:out value="${pageContext.request.contextPath}" />/js/image-compressor-master/dist/image-compressor.js"></script> 
    <body>
        <form action="<% ticket.procesaEditarAndroid1(request, response, session);%>"  method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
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
                        <td align="center" >
                        <input name="button1" id="button1" type="range" min=0 max="270" step="90" value="0" onchange="boton(this);">
                        <td align="center" >
                        <input name="button2" id="button2" type="range" min=0 max="270" step="90" value="0" onchange="boton(this);">
                    <tr>  
                        <td align="center" onclick="document.getElementById('img_antes').click();">
                        <img id="img"  src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto") %>"  width="360px" height="360px" />                      
                        <input style="display:none" type="file" id="img_antes" name="img_antes"   accept="image/*" class="hidden" /> 
                        <td  align="center" onclick="document.getElementById('img_antes1').click();">
                        <img id="img1" src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto1") %>"  width="360px" height="360px"/>                             
                        <input style="display:none" type="file" id="img_antes1" name="img_antes1" accept="image/*" class="hidden"  />
                    <tr>                        
                        <td colspan="2" align="middle"><br><br>
                        <input  type="submit" id="btn_diagnostico"  name="btn_diagnostico" value="DIAGNOSTICO" style="font-size:64px; color:#00ff00 "  onclick="$('#loading').show();graba_imagenes()  " />
                </table>
        </div>
        </form>
        <div id="loading" style="display:none"><center>
            <img src="../../images/enProceso.gif" height="180" width="180"  >
        </div>
    </body>
    <script type="text/javascript">
        var submitFormCount = 0;        
        function enviarFormulario(){  
            if (submitFormCount !== 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            submitFormCount=submitFormCount+1;
            return true;
        }
        //binds to onchange event of your input field
        $('#img_antes').bind('change', function() {
          /*this.files[0].size gets the size of your file.
            var peso=this.files[0].size;
            //alert('Peso 1='+peso);
            const file = this.files[0];
            const imageCompressor = new ImageCompressor();          
            imageCompressor.compress(file)
            .then((result) => {
            var formData = new FormData(document.forms[0]);
            formData.append("prueba","hola mundo"); //Aquí capturas el fileInput seleccionado por el usuario
            formData.append("compress", file); //l isto agregamos el archivo  
            var xhr = new XMLHttpRequest();
            xhr.open('POST', '/ticket.action/p', true);
            xhr.send(data);      
            } */ 
            );     
        $('#img_antes1').bind('change', function() {
          /*this.files[0].size gets the size of your file.
            var peso=this.files[0].size;
           alert('Peso de la imagen='+peso); */
        });        
        
        $('select').css('font-size', '52px');
        ///Rotar imagen
        function boton(elemento) {
        var opt = elemento.name;
        var ang = parseInt(elemento.value);
            switch(opt){
                case 'button1':
                $("#img").rotate({
                animateTo:ang,
                duration:1000              
                });                   
                break;                    
                case 'button2':
                $("#img1").rotate({
                animateTo:ang,
                duration:1000              
                });                   
                break;
            }
        };
        function cancelar(){
            location.replace('listaTicket.jsp' );
        }
        function init() {
          // antes  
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
               };
             });
           });
    function graba_imagenes(){
        var xhr = new XMLHttpRequest();
        xhr.open('POST', 'upload.php', true);
        const file = $('#img_antes').files[0];
        var data = new FormData();
        data.append('img_antes', file);
        xhr.send(data);        
        }
 
    </script>    
</html>
