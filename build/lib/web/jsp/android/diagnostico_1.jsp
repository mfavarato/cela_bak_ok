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
    <script src="<c:out value="${pageContext.request.contextPath}" />/js/image-compressor-master/dist/image-compressor.js"></script> 
    <body onload="enCarga()">
        <form id="myForm" name="myForm"  method="post" onsubmit="return enviarFormulario();" >
        <div id="registro" >
                    <table  CELLSPACING=10 cellpadding=10 border="1" width="100%">
                    <tr>  
                        <td align="center" onclick="document.getElementById('files').click();"><font style="font-size:52px; color:#FFFFFF" >Imagenes
                        <br><input  style="display:none" type="file" id="files" name="files[]" multiple accept="image/*" />
                        <output id="result"  />
                    <tr>                        
                        <td colspan="2" align="middle">
                            <table  id="actividades"  CELLSPACING=1 cellpadding=10 border="2" width="100%" >
                    <tr>  
                        <td colspan="3"  align="center"  ><font style="font-size:52px; color:#FFFFFF" >Diagnostico 
                                <tr>
                                    <td align="center" onclick ="categoriaSola(${ticket.ticket.categoriaId});" title="" ><font style="font-size:50px; color:#FFFFFF" >Grupo&nbsp;&nbsp;
                                    <td align="center" ><font style="font-size:50px; color:#FFFFFF" >Actividad
                                    <td align="center" ><font style="font-size:50px; color:#FFFFFF" >Cant.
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
                                    <input type="text" id="txt_cantidad" name="txt_cantidad" size="4" maxlength="4" value="1.0" style="font-size:36px;vertical-align: top;" >&nbsp;&nbsp;&nbsp;&nbsp;
                                    <img src="${pageContext.request.contextPath}/images/Iconos/add.png" height="50" width="50" onclick="actividad(this , <c:out value='${ticket.ticket.ticketId}'/>)" />                                    
                                    <generalFiles:TagFileAjaxAgregaActividad actividad="tipoId"/>                                
                                    <generalFiles:TagFileAjaxCategoriaClaseSola clase="cmb_clase" tipo="cmb_tipo"/>                                         
                                    <c:forEach var="row" items="${ticket.getActividades(ticket.ticket.ticketId)}"> 
                                        <tr>
                                        <td colspan="2"><a href='eliminaActividad.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.ticketactividadId}"/>&id=<c:out value="${row.ticketid.ticketId}"/> ' onclick="return confirm('¿ Desea eliminar ?');">
                                            <font style="font-size:48px; color:#000" ><c:out value="${row.tipServId.descripcion}"/>  </a>
                                        <td><font style="font-size:48px; color:#000" ><c:out value="${row.canped}"/>
                                    </c:forEach> 
                            </table>                        
                            <tr>                        
                                <td colspan="3" align="middle"><br><br>
                                <input type="button" id="btn_cancelar"  name="btn_cancelar" value="SALIR" onclick="$('#loading').show();cancelar()" style="font-size:64px; color:red" >
                    </table>                        
        </form>
        <div id="loading" style="display:none"><center>
            <img src="../../images/enProceso.gif" height="180" width="180"  >
        </div>
    </body>
<script>
var submitFormCount = 0;    
$('select').css('font-size', '52px');    
    $(document).ready(function() {
        $("#files").on("click", removeFile);
    });    
    function enCarga(){    
        //Check File API support
        var filesInput = document.getElementById("files");
        filesInput.addEventListener("change", function(event){ // upload
        var files = event.target.files; //FileList object
        var output = document.getElementById("result");        
        var myForm = document.getElementById('myForm');
        var fd = new FormData(myForm);                
            for(var i = 0; i< files.length; i++) {
                var picReader = new FileReader();
                picReader.addEventListener("load",function(event){
                var picFile = event.target;
                var div = document.createElement("td");
                div.innerHTML = "<img class='thumbnail' src='" + picFile.result + "'/>";
                output.insertBefore(div,null);            
                });
                 //Read the image
                const file = files[i];
                picReader.readAsDataURL(file);
                // compress fie
                const imageCompressor = new ImageCompressor();     
                imageCompressor.compress(file)
                .then((result) => {
                var peso=result.size;
                alert("Peso:"+peso) ; 
                fd.append('files[]', result);    
                });
            }
            // ajax summit
            $.ajax({
                url: '<c:out value="${pageContext.request.contextPath}" />/Imagenes?cod=<c:out value='${ticket.ticket.ticketId}'/>',
                data: fd,
                method: 'POST',
                type: 'POST',
                cache: false,
                contentType: false, // NEEDED, DON'T OMIT THIS (requires jQuery 1.6+)
                processData: false, // NEEDED, DON'T OMIT THIS
                success: function() {
                   alert("ok");
                },
                error: function() {
                   alert("error");
                }
            }); 
        });
        filesInput.addEventListener("click", function(event){ // borrar
        var files = event.target.files; //FileList object
        var ele = $(event.target).parent().find(".name")[0];
        var file = ele.innerText;
            for(var i=0;i<files.length;i++) {
                if(files[i].name === file) {
                    files.splice(i,1);
                    break;
                }
            }
        $(this).parent().remove();
        });
    }
</script> 
</html>
