<%-- 
    Document   : edita 
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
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
<jsp:useBean id="now" class="java.util.Date"/>

<c:if test="${param.resultadoEditar=='1'}" >
    <c:set var="mensaje" value="El registro fue grabado correctamente." />
</c:if>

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
        <form action="<% ticket.procesaAtender(request, response, session);%>" id="formId"  method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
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
                        <td class='td_columna_derecha' >Fecha de Atencion 
                        <td class='td_columna_derecha' >
                            <input type="date" id="dat_atencion" name="dat_atencion" value="<fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${empty ticket.ticket.fecprog ? now : ticket.ticket.fecprog}" pattern="yyyy-MM-dd" />" >
                    <tr>  
                        <td class='td_columna_derecha' >Incidencia 
                        <td class='td_columna_derecha' ><c:out value="${ticket.getNombreIncidencia(ticket.ticket.incidenteId)}"/>
                </table>
                <table  CELLSPACING=1 cellpadding=10 border="2" width="700px" >
                        <tr> 
                            <td class='td_columna_derecha' >Trabajo realizado
                            <td class='td_columna_derecha' >
                                <textarea rows="2" cols="60"  id="txt_realizado" name="txt_realizado"  >${ticket.ticket.realizado}
                            </textarea> 
                        </table>
                </table>
                <table  id="actividades"  CELLSPACING=1 cellpadding=10 border="2" width="700px" >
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
                            <c:choose>
                                <c:when test="${row.estado=='2'}">
                                    <tr>
                                    <td class='td_columna_rojo'><a class="iconCancel" href='cancelaActividad.jsp?titulo=<c:out value="${ticket.titulo}"/>&cod=<c:out value="${row.ticketactividadId}"/>&id=<c:out value="${row.ticketid.ticketId}"/> ' ></a>
                                    <c:out value="${ticket.getNombreClase(row.tipServId.claseId.claseId)}"/>
                                    <td class='td_columna_rojo'><c:out value="${row.tipServId.descripcion}"/>
                                    <td class='td_columna_rojo'><c:out value="${row.canped}"/>
                                </c:when>    
                                <c:otherwise>
                                    <tr>
                                    <td class='td_columna_derecha'><a class="iconCancel" href='cancelaActividad.jsp?titulo=<c:out value="${ticket.titulo}"/>&cod=<c:out value="${row.ticketactividadId}"/>&id=<c:out value="${row.ticketid.ticketId}"/> ' onclick="return confirm('¿ Desea anular ?');" ></a>
                                    <c:out value="${ticket.getNombreClase(row.tipServId.claseId.claseId)}"/>
                                    <td class='td_columna_derecha'><c:out value="${row.tipServId.descripcion}"/>
                                    <td class='td_columna_derecha'><c:out value="${row.canped}"/>
                                    <input type="checkbox"  id="<c:out value="${row.ticketactividadId}"/>" name="<c:out value="${row.ticketactividadId}"/>"  ${row.estado == '1' ? "checked" : ""}  >
                                </c:otherwise>
                            </c:choose>                                
                        </c:forEach> 
                </table>
                <table  CELLSPACING=1 cellpadding=10 border="2" width="700px" >
                    <tr>  
                    <td colspan="2"   align="middle">
                        &nbsp;<input  type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="font-size:18px; color:red"  onclick="$('#loading').show();"/>
                        &nbsp;<input type="button"  value="SALIR" onclick='cancelar()' style="font-size:18px; color:blue" >
                </table>
        </form>
        <div id="loading" style="display:none"><center>
         &nbsp;&nbsp;<img src="../../images/enProceso.gif" height="40" width="40"  >
        </div>
    </body>
    <script type="text/javascript">
        function nuevo(){
            location.replace('editaIncidente.jsp' );
        }        
        function cancelar(){
            location.replace('listaAtender.jsp?titulo=Atender Incidencias' );
        }
        function enviarFormulario(){   
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            var input = document.getElementById('img_despues');
            var file = input.files[0];
            if (file.size === 0) {
                alert('Ingrese una foto');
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
        
    </script>    
</html>
