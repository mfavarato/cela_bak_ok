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
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="ticket.action.TicketAction" %>

<jsp:useBean id="usuario" scope="request" class="fw1war.mantenimiento.Usuario" />
<jsp:useBean id="ticket"  scope="request" class="ticket.action.TicketAction" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />
<jsp:useBean id="now" class="java.util.Date"/>

<c:if test="${param.resultadoEditar=='1'}" >
    <c:set var="mensaje" value="El registro fue grabado correctamente." />    
</c:if>

<% ticket.cargaAtendidos(request, response, session);%>
<% ticket.procesaEditar(request, response, session);%>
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
            img{
            width : 200;
            heigh: 200;
            }
        .container1 {
           float: left;
        }        
        .container2 {
           float: left;
        }        
        </style>        
    </head>
    <script src="<c:out value="${pageContext.request.contextPath}" />/js/image-compressor-master/dist/image-compressor.js"></script> 
    <body>
    <center><h2>${ticket.titulo}</h2>&nbsp;&nbsp;<c:out value="${ticket.modo}"/> 
    <font  size="8" color=blue><strong><c:out value="${ticket.ticket.ticketId}"/></strong></font>
        <form id="formId"  method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
            <table  CELLSPACING=1 cellpadding=10 border="0">
                <tr>  
                <td colspan="2"   align="middle">
                    &nbsp;<input type="submit" id="btn_verificar"  name="btn_verificar" value="FINALIZAR" style="font-size:18px; color:red"  onclick="$('#loading').show(); " />
                    &nbsp;<input type="button"  value="SALIR" onclick='cancelar()' style="font-size:18px; color:blue" >
            </table>
            <table CELLSPACING=1 cellpadding=10 border="2" width="80%" >
                <tr>                        
                    <td class='td_columna_derecha' >Punto de Venta &nbsp;&nbsp; 
                    <td class='td_columna_derecha' >
                    <input type="text"  size="6"  id="city"/>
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
                    <td colspan='2' class='td_columna_derecha' >
                    <select required id="txt_solicitado" name="txt_solicitado" >
                            <option selected >${sessionScope.user}</option>
                            <c:forEach var="row" items="${ticket.responsables}">
                                <option ${ticket.ticket.solicitado == row.usuario ? "selected" : ""}  value="<c:out value="${row.usuario}"/>">
                                     <c:out value="${row.usuario}"/>
                                </option>
                            </c:forEach>                                
                    </select>
                            &nbsp;&nbsp;<input readonly type="date" id="dat_ini" name="dat_ini" size="10" maxlength="10"  value="<fmt:formatDate type="date" value='${ticket.ticket.fecIni}' pattern="yyyy-MM-dd" />" ><br>
                <tr>  
                    <td class='td_columna_derecha' > Tipo de Incidencia  &nbsp;&nbsp;                            
                    <td colspan='2' class='td_columna_derecha' >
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
                    <td colspan='2' class='td_columna_derecha' >
                    <select required id="cmb_incidencia" name="cmb_incidencia" >
                        <option selected value="<c:out value="${ticket.ticket.incidenteId}"/>">
                            <c:out value="${ticket.getNombreIncidencia(ticket.ticket.incidenteId)}"/>
                        </option>
                    </select>
                <tr> 
                    <td class='td_columna_derecha' >Trabajo Realizado
                    <td colspan='2' class='td_columna_derecha' >
                        <textarea  rows="2" cols="50"  id="txt_descripcion" name="txt_descripcion"  >${ticket.ticket.realizado}
                    </textarea> 
                <tr>                        
                    <td class='td_columna_derecha' >Fecha de Finalización
                    <td colspan='2' class='td_columna_derecha' >
                        <input required type="date" id="dat_fin" name="dat_fin" size="10" maxlength="10" onchange="alert('Verifique fecha de Finalizacion');"
                               value="<fmt:formatDate type="date" value="${empty ticket.ticket.fecprog ? ticket.getMaxFecAtn(ticket.ticket.ticketId) : ticket.ticket.fecprog}" pattern="yyyy-MM-dd" />" ><br>
                <tr>
                        <td align='center'>Fecha de Atencion
                        <td align='center'>Actividad
                        <td align='center'>Cantidad
                <tr> 
                    <c:forEach var="row" items="${ticket.getActividades(ticket.ticket.ticketId)}"> 
                        <tr>
                        <td class='td_columna_derecha' align='center'><fmt:formatDate type="date" value="${row.fecatn}" pattern="dd-MM-yyyy" />
                        <td class='td_columna_derecha' align='center'><c:out value="${row.tipServId.descripcion}"/>
                        <td class='td_columna_derecha' align='center'><c:out value="${row.canped}"/>
                    </c:forEach>                         
                <tr> 
                    <td colspan='3' class='td_columna_derecha' >
                    <table CELLSPACING=1 cellpadding=10 border="0" >
                        <tr>
                            <td class='td_columna_derecha' >Antes
                            <td class='td_columna_derecha' >Despues
                        <tr>
                            <td>
                            <c:forEach var="row" items="${ticket.getFotos_antes(ticket.ticket.ticketId)}">
                                <span class="container1"  style="position:relative">
                                    <img  src="data:image/jpeg;base64,${row.base64}" >
                                    <input style="position:absolute; top:0; left:10 ;transform: scale(1.5)" class='antes' type='checkbox' id='${row.imagenid}' name='${row.imagenid}' ${row.defa==1 ? "checked" : ""} >
                                </span>    
                            </c:forEach>
                            <td>
                            <c:forEach var="row" items="${ticket.getFotos_despues(ticket.ticket.ticketId)}">
                                <span class="container2" style="position:relative">
                                    <img  src="data:image/jpeg;base64,${row.base64}" >
                                    <input style="position:absolute; top:0; left:10 ;transform: scale(1.5)" class='despues' type='checkbox' id='${row.imagenid}' name='${row.imagenid}' ${row.defa==1 ? "checked" : ""} >
                                </span>    
                            </c:forEach>
                    </table>
            </table>
        </form>
        <div id="loading" style="display:none"><center>
         &nbsp;&nbsp;<img src="../../images/enProceso.gif" height="40" width="40"  >
        </div>
    </body>
    <script type="text/javascript">
        submitFormCount= 0;        
        $(document).ready(function() {
            var a = false; // antes
            var d = false; // despues
            $("input.antes[type=checkbox]").each(function(){
              if(this.checked){
                a = true;
              }
            });
            $("input.despues[type=checkbox]").each(function(){
              if(this.checked){
                d = true;
              }
            });
            //////
            if (!a) {
                $("input.antes[type=checkbox]").first().prop('checked', true);
            }
            if (!d) {
                $("input.despues[type=checkbox]").first().prop('checked', true);
            }
            ///
            $("input.antes[type=checkbox]").change(function() {
                $('input[class=antes]:checked').not(this).prop('checked', false);
            }); 
            $("input.despues[type=checkbox]").change(function() {
                $('input[class=despues]:checked').not(this).prop('checked', false);
            }); 
        }); // end READY 

        function cancelar(){
            location.replace('listaFinalizar.jsp?titulo=<c:out value="${ticket.titulo}"/>' );
        }
        function enviarFormulario(){               
            if (submitFormCount != 0) {
                confirm('La transacción ya fue enviada espere por favor.');
            }
            var antesOn=$('.antes:checked').length;
            if (!antesOn) {
                confirm('Verifique foto ANTES');
                return false;
            }
            var despuesOn=$('.despues:checked').length;
            if (!despuesOn) {
                confirm('Verifique foto DESPUES');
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
