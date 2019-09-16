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
<%@include file="/WEB-INF/jspf/sesion.jspf" %>

<% ticket.cargaAndroid2(request, response, session);%>
<html>  
     <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js_1.jspf" %>
        <%@ include file="/WEB-INF/jspf/css_1.jspf" %>    
        <link type="text/css" rel="stylesheet" href="<c:out value="${pageContext.request.contextPath}" />/css/imagenes.css"/>                        
        <style type="text/css">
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
            
input[type="file"] {
  display: block;
}
.imageThumb {
  max-height:240px;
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
    <body onload="enCarga()">
    <c:set var="ptoVtaId" value="<%=session.getAttribute("ptoVtaId")%>" />
    <center  style="color:#006 ;font-size:64px;">${ticket.getCorta(ptoVtaId)}
        <form id="formId"  method="post"  enctype="multipart/form-data" >
        <div id="registro" >
        <center  style="color:whitesmoke ;font-size:42px;">Imagenes Antes            
                    <div>
                        <br><br>            
                         <center><table  CELLSPACING=10 cellpadding=10 border="0" width="100%">
                        <img class="center" src="${pageContext.request.contextPath}/images/camara_1.jpg"  onclick="document.getElementById('files').click();" >
                        <br><input  style="display:none" type="file" id="files" name="files[]" multiple accept="image/*" />
                        </table>                        
                    </div>
                    <c:forEach var="row" items="${ticket.fotosAntes}">
                        <span class="pip">
                            <img  class="imageThumb" src="data:image/jpg;base64,${row.base64}" >
                        </span>                        
                    </c:forEach>
                    <br><br>  
            <center><input type="submit" id="btn_aceptar"  name="btn_aceptar" value="SIGUIENTE"  onclick="$('#loading').show(); graba_imagenes();"  style="font-size:64px; color:blue" >
        </div>            
        </form>
        <div id="loading" style="display:none"><center>
            <img src="../../images/enProceso.gif" height="180" width="180"  >
        </div>
    </body>
<script>
    $('select').css('font-size', '52px'); 
    var fd = new FormData('#formId');
        var filesToUpload = [];
        $(document).ready(function() {
        var fileIdCounter = 0;
            $("#files").on("change", function(e) {
            var files = e.target.files,
            filesLength = files.length;
                for (var i = 0; i < filesLength; i++) {
                    var f = files[i];
                    var fileId = f.name;
                    filesToUpload.push({
                        id: fileId,
                        file: f
                    });
                    //alert(f.name);
                    var fileReader = new FileReader();
                    fileReader.onload = (function(theFile) {
                    return function(e) {
                        var file = e.target;
                        $("<span class=\"pip\">" +
                            "<img class=\"imageThumb\" src=\"" + e.target.result + "\" title=\"" + theFile.name + "\"/>" +
                            "<br/><span class=\"remove\">Borrar</span>" +
                            "</span>").insertAfter("#files");
                        $(".remove").click(function(){
                            // loop through the files array and check if the name of that file matches FileName
                            // and get the index of the match
                                for (var i = 0; i < filesToUpload.length; ++i) {
                                    if (filesToUpload[i].id === theFile.name)
                                        alert("Borrar: "+filesToUpload[i].id);
                                        filesToUpload.splice(i, 1);
                                }
                            $(this).parent(".pip").remove();
                            }
                        );
                    };
                    })(f);
                    fileReader.readAsDataURL(f);
                } // end for
            }); // end onchange
        }); // end ready function        
        $( '#formId' ).submit( function( e ) {
            e.preventDefault();
            alert(filesToUpload.length);
            for (var i = 0, len = filesToUpload.length; i < len; i++) {
                    // compress file
                    const imageCompressor = new ImageCompressor();     
                    imageCompressor.compress(filesToUpload[i].file)
                    .then((result) => {
                    fd.append("files[]",result);
                    });                                
            }
            $.ajax( {
                url: '<c:out value="${pageContext.request.contextPath}" />/Imagenes?cod=<c:out value='${ticket.ticket.ticketId}'/>',
                type: 'POST',
                data: fd,
                processData: false,
                contentType: false,
                success: function() {
                    location.replace('diagnostico.jsp?cod=<c:out value='${ticket.ticket.ticketId}'/>');
                },
                error: function() {
                   alert("error");
                }
            });
        });        
</script> 
</html>
