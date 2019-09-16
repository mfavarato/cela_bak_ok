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

<% ticket.cargaEditar(request, response, session);%>
<% ticket.procesaAtender(request, response, session);%>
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
    <center><h2>ATENDER INCIDENCIA </h2>&nbsp;&nbsp;<c:out value="${ticket.modo}"/> 
    <font  size="10" color=blue><strong><c:out value="${ticket.ticket.ticketId}"/></strong></font>
        <form action="" id="formId"  method="post"  enctype="multipart/form-data">
                <div class="new_img">Seleccione Imagen</div><br>
                <table CELLSPACING=1 cellpadding=10 border="2" width="700px">
                        <td colspan="2"  class='td_columna_derecha'  >
                        <input  style="display:none" type="file" id="files" name="files[]" multiple accept="image/*" />
                        <c:forEach var="row" items="${ticket.getFotos_despues(ticket.ticket.ticketId)}">
                                <span class="pip">
                                <img id='img2' class='zoom' src="data:image/jpeg;base64,${row.base64}"  title='${row.descripcion}' ><br/>
                                <br/><span><input type="checkbox" id="borrar" name="borrar"  value="${row.imagenid}"  >Borrar</span>
                                </span>
                        </c:forEach>
                </table>
                <table  CELLSPACING=1 cellpadding=10 border="2" width="700px" >
                    <tr> 
                        <td class='td_columna_derecha' >Fecha de Atencion 
                        <td class='td_columna_derecha' >
                            <input type="date" id="dat_atencion" name="dat_atencion" value="<fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${empty ticket.ticket.fecprog ? now : ticket.ticket.fecprog}" pattern="yyyy-MM-dd" />" >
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
                        &nbsp;<input  type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="font-size:18px; color:red" />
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
        $('.new_img').bind("click" , function () {
            $('#files').click();
        });
        $(document).ready(function() {
            $("#files").on("change", function(e) {
            var files = e.target.files,
            filesLength = files.length;
                for (var i = 0; i < filesLength; i++) {
                    var f = files[i];
                    var fileId = f.name;
                    //alert(f.name);
                    //var allowedExtensions = /(\.jpg|\.jpeg|\.bmp)$/i;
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
        
        $('#formId').submit( function( e ) {
            //stop submit the form, we will post it manually.            
            //e.preventDefault();
            //var fd = new FormData('#formId');  
            var form = $('form')[0]; // You need to use standard javascript object here
            var fd = new FormData(form);            
            for (var i = 0; i < filesToUpload.length; ++i) {
                var id = filesToUpload[i].id;
                fd.append('newFiles[]', filesToUpload[i].file);            
                fd.append('newDescripcion', document.getElementById(id).value);            
            }
            $.ajax( {
                url: '<c:out value="${pageContext.request.contextPath}" />/Imagenes?cod=<c:out value="${ticket.ticket.ticketId}"/>&tipo=2',
                type: 'POST', // importante post                
                data: fd,
                processData: false,
                contentType: false,
                success: function() {
                },
                error: function() {
                   alert("error");
                }
            });
        });        
        
        function cancelar(){
            location.replace('listaAtender.jsp?titulo=Atender Incidencias' );
        }
        
    </script>    
</html>
