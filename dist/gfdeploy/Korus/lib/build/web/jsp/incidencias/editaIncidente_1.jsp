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

<% ticket.cargaEditar(request, response, session);%>
<% ticket.procesaEditar(request, response, session);%>
<html>  
     <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    <body onload="mostrar()">
        <center><h2>Incidente<c:out value="${ptovta.modo}"/></h2></center>
        <center><font color=red><strong><c:out value="${mensaje1}"/></strong></font></center>
        <form  method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
            <center>
                <table  CELLSPACING=1 cellpadding=10 border="2" width="75%">
                    <tr>                        
                        <td class='td_columna_derecha' >Punto de Venta &nbsp;&nbsp; 
                        <td class='td_columna_derecha' >
                        <input type="text"  size="6"  id="city"/>
                        <img src='<c:out value="${pageContext.request.contextPath}"/>/images/Iconos/find.png' title="Buscar" >
                        <select required id="cmb_ptovta" name="cmb_ptovta" >
                                <option> </option>
                                <c:forEach var="row" items="${ticket.ptovtas}">
                                    <option ${ticket.ticket.ptoVtaptoVtaId.ptoVtaId == row.ptoVtaId ? "selected" : ""}  value="<c:out value="${row.ptoVtaId}"/>">
                                        <c:out  value="${row.corta}"/>
                                    </option>
                                </c:forEach>                                
                        </select>
                    <tr>                        
                        <td  class='td_columna_derecha' > Reportado por  &nbsp;&nbsp;                            
                        <td class='td_columna_derecha' >
                        <select required id="txt_solicitado" name="txt_solicitado" >
                                <option></option>
                                <c:forEach var="row" items="${ticket.responsables}">
                                    <option ${ticket.ticket.solicitado == row.usuario ? "selected" : ""}  value="<c:out value="${row.usuario}"/>">
                                         <c:out value="${row.usuario}"/>
                                    </option>
                                </c:forEach>                                
                        </select>
                        &nbsp;&nbsp;<fmt:formatDate type = "date"  pattern="E dd-MM-yyyy"  value="${ticket.ticket.fecreg}" />
                    <tr>  
                        <td class='td_columna_derecha' > Tipo de Incidencia  &nbsp;&nbsp;                            
                        <td class='td_columna_derecha' >
                        <select required id="cmb_categoria" name="cmb_categoria" onclick ="incidencia(this);categoria(this);" >                                                                                
                            <option></option>
                            <c:forEach var="row" items="${ticket.categorias}">
                                <option ${ticket.ticket.categoriaId == row.categoriaId ? "selected" : ""}  value="<c:out value="${row.categoriaId}"/>">
                                     <c:out value="${row.descripcion}"/>
                                </option>
                            </c:forEach>                                
                        </select>
                        <generalFiles:TagFileAjaxIncidencia categoria="cmb_categoria" incidencia="cmb_incidencia" />
                        <generalFiles:TagFileAjaxCategoria categoria="cmb_categoria" clase="cmb_clase" tipo="cmb_tipo"/>
                        
                    <tr>  
                        <td class='td_columna_derecha' >Incidencia  &nbsp;&nbsp;
                        <td class='td_columna_derecha' >
                        <select required id="cmb_incidencia" name="cmb_incidencia" >
                            <option selected value="<c:out value="${ticket.ticket.incidenteId}"/>">
                                <c:out value="${ticket.getNombreIncidencia(ticket.ticket.incidenteId)}"/>
                            </option>
                        </select>
                    <tr> 
                        <td class='td_columna_derecha' >Descripción
                        <td class='td_columna_derecha' >
                        <textarea rows="2" cols="60"  id="txt_descripcion" name="txt_descripcion"  >${ticket.ticket.descripcion}
                        </textarea> 
                    <tr>
                        <td colspan="2"  class='td_columna_derecha' >
                            <table width="100%"  border="0">
                            <tr>
                                <td class='td_columna_derecha' align="center" onclick="document.getElementById('img_antes').click();">
                                <img class='zoom' id="img"  src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto") %>"  />                      
                                <input style="display:none" type="file" id="img_antes" name="img_antes"   accept="image/*"  class="hidden" /> 
                                <td  class='td_columna_derecha' align="center" onclick="document.getElementById('img_antes1').click();">
                                <img class='zoom' id="img1" src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto1") %>" />                             
                                <input style="display:none" type="file" id="img_antes1" name="img_antes1"   accept="image/*"  class="hidden" />
                            </table>
                    <tr>
                        <td class='td_columna_derecha' >Pre-Diagnóstico
                        <td class='td_columna_derecha' >
                            <input type="checkbox" id='nover' name='nover' class="fantasma" ${sessionScope.nivel > 5 ? 'disabled': ''}  ${param.nover == 'on' ? "checked" : ""} />
                </table>
                <div id="dvOcultar" >                
                <table  CELLSPACING=1 cellpadding=10 border="2" width="75%">
                        <tr> 
                            <td class='td_columna_derecha' > Grupo
                            <td class='td_columna_derecha' > Actividad
                            <td class='td_columna_derecha' > Cantidad
                                
                                
                            <table>
                                <tr>
                                <td class='td_columna_derecha'><a class="iconEdit"  onclick ="categoriaSola(${ticket.ticket.categoriaId});" >
                                <td class='td_columna_derecha' >
                                <select   onchange="clase(this);" id="cmb_clase" name="cmb_clase" >
                                    <option selected value="<c:out value="${ticket.ticket.clase}"/>">
                                    <c:out value="${ticket.getNombreClase(ticket.ticket.clase)}"/>
                                    </option>
                                </select>
                            </table>
                            <generalFiles:TagFileAjaxCategoriaSola clase="cmb_clase" tipo="cmb_tipo"/>                            
                            <generalFiles:TagFileAjaxCategoriaClase clase="cmb_clase" tipo="cmb_tipo"/>                            
                        <tr> 
                            <td class='td_columna_derecha' >Actividades
                            <td class='td_columna_derecha' >
                            <table id="actividad">
                                <c:forEach var="row" items="${ticket.getActividades(ticket.ticket.ticketId)}"> 
                                    <tr>
                                    <td class='td_columna_derecha'><a class="iconNull" href='eliminaActividad.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.ticketactividadId}"/>&id=<c:out value="${row.ticketid.ticketId}"/> ' >
                                    <td class='td_columna_derecha'><c:out value="${row.tipServId.descripcion}"/>&nbsp;&nbsp;<c:out value="${row.canped}"/>
                                </c:forEach> 
                            </table>
                            <table>
                                <tr>
                                <td class='td_columna_derecha' ><a class="iconAdd"   onclick ="claseSola(${ticket.ticket.clase}); $('#ocultar').show(); "  >
                                <td class='td_columna_derecha' id="ocultar" style="display:none">
                                <select id="cmb_tipo" name="cmb_tipo" >
                                <option></option>
                                <option  value="<c:out value="${tipoId}"/>">
                                    <c:out value="${ticket.ticket.tipServtipServId.descripcion}"/>
                                </option>
                                </select>&nbsp;&nbsp;
                                Cantidad:&nbsp;<input  type="text" id="txt_cantidad" name="txt_cantidad" size="3" maxlength="3" value="0" onchange="actividad(this , <c:out value='${ticket.ticket.ticketId}'/>) " >
                            </table>
                            <generalFiles:TagFileAjaxAgregaActividad actividad="tipoId"/>                                
                            <generalFiles:TagFileAjaxCategoriaClaseSola clase="cmb_clase" tipo="cmb_tipo"/>                                         
                </table>
                </div>
                <table  CELLSPACING=1 cellpadding=10 border="2" width="75%">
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
            location.replace('editaIncidente.jsp' );
        }        
        function cancelar(){
            location.replace('listaIncidente.jsp?ptoVtaId=<c:out value="${sessionScope.ptoVtaId}"/>' );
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
            var ww='${param.resultadoEditar}'.length;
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
            var ww='${param.resultadoEditar}'.length;
                if(!$('.fantasma').prop('checked') && ww===0 ){
                    $('#dvOcultar').hide();
                }else{
                    $('#dvOcultar').show();
                }
        })                
    </script>    
</html>
