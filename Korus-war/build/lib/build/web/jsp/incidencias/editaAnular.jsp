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

<% ticket.cargaVerificar(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% ticket.procesaAnular(request, response, session);%>
</c:if>

<html>  
     <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <style type="text/css">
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
            select  {
                font-size: 24pt;
                outline: 0;
                overflow: hidden;
                height: 80px;
                background: #DDD;
                color: #000;
                border: #fcf8e3;
                padding: 5px 3px 5px 10px;
                -moz-border-radius: 6px;
                -webkit-border-radius: 6px;
                border-radius: 10px;
                -webkit-appearance:none;            
            }
        </style>        
    </head>
    <body>
    <center><h2>${ticket.titulo}</h2>&nbsp;&nbsp;<c:out value="${ticket.modo}"/>
    <font  size="8" color=blue><strong><c:out value="${ticket.ticket.ticketId}"/></strong></font>
        <form  method="post" onsubmit="return enviarFormulario();" >
            <br><select  id="cmb_estado" name="cmb_estado">
            <c:forEach var="row" items="${ticket.estados}">
                <option ${ticket.ticket.estadoestadoId.codigo == row.codigo ? "selected" : ""}  value="<c:out value="${row.estadoId}"/>">
                    <c:out value="${row.descripcion}"/>
                </option>
            </c:forEach>                                
            </select>
            <table CELLSPACING=1 cellpadding=1 border="0"  width="90%"  >
            <td>
                <table  CELLSPACING=10 cellpadding=20 border="4" >
                    <tr>
                        <td class='td_columna_derecha'>Punto de Venta
                        <td  ><c:out value="${ticket.ticket.ptoVtaptoVtaId.centrocentroId.descripcion}"/>-<c:out value="${ticket.ticket.ptoVtaptoVtaId.roomroomId.descripcion}"/>-<c:out value="${ticket.ticket.ptoVtaptoVtaId.floorfloorId.descripcion}"/><br>
                    <tr>
                        <td class='td_columna_derecha'>Fecha
                        <td>Reportado :<fmt:formatDate type = "date"  pattern="dd-MM-yyyy"  value="${ticket.ticket.fecIni}" />
                        &nbsp;&nbsp;Finalizado :<fmt:formatDate type = "date"  pattern="dd-MM-yyyy"  value="${ticket.ticket.fecFin}" /><br>
                    <tr>
                        <td class='td_columna_derecha' >Incidencia
                        <td ><c:out value="${ticket.getNombreIncidencia(ticket.ticket.incidenteId)}"/><br>
                    <tr>
                        <td class='td_columna_derecha' >Comentario
                        <td ><c:out value="${ticket.ticket.descripcion}"/>
                </table>
            </td>
            <td>
            <table id="actividades" CELLSPACING=10 cellpadding=20 border="4" >
                <tr>
                        <td width="80%" class='td_columna_derecha' >Actividad
                        <td class='td_columna_derecha' >Cantidad
                        <td class='td_columna_derecha' >Atendido
                    <c:forEach var="row" items="${ticket.getActividades(ticket.ticket.ticketId)}"> 
                        <tr>
                        <td ><c:out value="${row.tipServId.descripcion}"/>
                        <td ><c:out value="${row.canped}"/>
                        <td ><fmt:formatDate type = "date"  pattern="dd-MM-yyyy"  value="${row.fecatn}" />
                    </c:forEach> 
            </table>
            </td>
            </table><br>
    
            <table CELLSPACING=1 cellpadding=1 border="1"  width="90%" >
                <tr>
                    <td align="center">Antes
                    <td align="center">Despues
                <tr>
                    <td>
                    <c:forEach var="row" items="${ticket.getFotos_antes(ticket.ticket.ticketId)}">
                        <img  class='zoom' src="data:image/jpeg;base64,${row.base64}"   title='${row.descripcion}'>
                    </c:forEach>
                    <td>
                    <c:forEach var="row" items="${ticket.getFotos_despues(ticket.ticket.ticketId)}">
                        <img  class='zoom' src="data:image/jpeg;base64,${row.base64}"  title='${row.descripcion}' >
                    </c:forEach>
                <tr>  
                <td  colspan="2" align="middle">
                        <input type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="font-size:18px; color:red" >
                    &nbsp;<input type="button"  value="SALIR" onclick='cancelar()' style="font-size:18px; color:blue" >
            </table>
            </center>
        </form>
    </body>
    <script type="text/javascript">
        $(document).ready(function(){
                $("#img").mousedown(function(e){
                        if(e.which == 3) 
                        {
                            rotar(this);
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
        function cancelar(){
            location.replace('listaAnular.jsp' );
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
