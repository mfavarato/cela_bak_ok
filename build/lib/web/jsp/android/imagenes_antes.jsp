<%-- 
    Document   : edita Nota de almacen
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario todook
--%>
<%@ page contentType="text/html; charset=UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 

<jsp:useBean id="producto" scope="request" class= "fw1war.existencias.Producto" />
<jsp:useBean id="ticket"   scope="request" class= "ticket.action.TicketAction" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />
<%@include file="/WEB-INF/jspf/sesion.jspf" %>

<% ticket.cargaAndroid2(request, response, session);%>
<html>  
     <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js_1.jspf" %>
        <%@ include file="/WEB-INF/jspf/css_1.jspf" %>    
        <link type="text/css" rel="stylesheet" href="<c:out value="${pageContext.request.contextPath}" />/css/imagenes.css"/>                        
        <style type="text/css">
            input[type=checkbox] {
                transform: scale(6);
            }
            textarea {
                display: block;
                font-size:32px;
                cursor: pointer;
            }
            select {
                height:60px;
                background-size:52px;                
            }             
            .zoom {
                padding: 1px;
                /*transition: transform .5s;  Animation */
                transition-timing-function: cubic-bezier(0.2, 0.4, 0.7, 0.8);
                width: 360px;
                height: 360px;
                margin: 0 auto;
            }

            .zoom:hover {
                transform: scale(5); /* (150% zoom - Note: if the zoom is too large, it will go outside of the viewport) */
            }
            
        input[type="file"] {
          display: block;
        }
        .imageThumb {
          max-height:320px;
          border: 2px solid;
          padding: 1px;
          cursor: pointer;
        }
        .pip {
          display: inline-block;
          margin: 10px 10px 0 0;
        }
        .remove {
          display: block;
          font-size:36px;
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
    <c:set var="ptoVtaId" value="<%=session.getAttribute("ptoVtaId")%>" />
    <center  style="color:#006 ;font-size:64px;">${ticket.getCorta(ptoVtaId)}
        <form  id="formId" method="POST" >
        <div id="registro" >
        <center  style="color:whitesmoke ;font-size:42px;">Imagenes Antes            
                    <div>
                        <br><br>            
                         <center><table  CELLSPACING=10 cellpadding=10 border="0" width="100%">
                        <img class="center" src="${pageContext.request.contextPath}/images/camara_1.jpg"  onclick="document.getElementById('files').click();" >
                        <br><input  style="display:none" type="file" id="files" name="files[]" multiple accept="image/jpg,image/bmp,image/jpeg" />
                        </table>                        
                    </div>
                    <c:forEach var="row" items="${ticket.fotos}">
                            <span class="pip">
                            <img  class="imageThumb" src="data:image/jpeg;base64,${row.base64}" title='${row.descripcion}' >
                            <br/><span><input type="checkbox" id="borrar" name="borrar"  value="${row.imagenid}"  ></span>
                            </span>
                    </c:forEach><br/><br/>
        <center><input type="button" id="btn_aceptar"  name="btn_aceptar" value="SIGUIENTE"  onclick="$('#loading').show(); siguiente();"  style="font-size:64px; color:blue" >
        </div>            
        </form>
        <div id="loading" style="display:none"><center>
            <img src="../../images/enProceso.gif" height="180" width="180"  >
        </div>
    </body>
<script>
    $('select').css('font-size', '52px'); 
    var filesToUpload = [];
        $(document).ready(function() {
            $("#btn_aceptar").click(function (e) {
            //$( '#formId' ).submit( function( e ) {
            // stop the form from submitting the normal way
            //e.preventDefault(); 
            var form = $('form')[0]; // You need to use standard javascript object here
            var fd = new FormData(form);
            var len=filesToUpload.length;
                for (var i = 0; i < filesToUpload.length; ++i) {
                    var id = filesToUpload[i].id;
                    //alert("id="+id);
                    fd.append('newFiles[]', filesToUpload[i].file);            
                    fd.append('newDescripcion', document.getElementById(id).value);            
                }
                $.ajax( {
                url: '<c:out value="${pageContext.request.contextPath}" />/Imagenes?cod=<c:out value="${ticket.ticket.ticketId}"/>&tipo=1',
                type: 'POST',                
                data: fd,
                processData: false,
                contentType: false,
                success: function() {
                    location.replace('diagnostico.jsp?cod=<c:out value='${ticket.ticket.ticketId}'/>');
                },
                error: function() {
                   alert("Intente nuevamente");
                }
                });
                return false;
            });
            $("#files").on("change", function(e) {
            var files = e.target.files,
            filesLength = files.length;
                for (var i = 0; i < filesLength; i++) {
                    var f = files[i];
                    var fileId = f.name;
                    var fileReader = new FileReader();
                    fileReader.onload = (function(theFile) {
                    return function(e) {
                        var file = e.target;
                        $("<span class=\"pip\">" +
                            "<img class=\"imageThumb\" src=\"" + e.target.result + "\" title=\"" + theFile.name + "\"/>" +
                            "<br/><span><textarea rows='2' cols='22' name='descripcion' id='"+theFile.name+"' /></span>" +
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
                } // end for
            }); // end onchange
        }); // end ready function  
        
        function siguiente(){
            var id  = document.getElementById("files").value;
            if(!$('img.imageThumb', this).attr('src')=="" && id==""  ) {
                    alert('Debe ingresar una foto ...');
            }            
        }
</script> 
</html>
