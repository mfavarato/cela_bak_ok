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


<% ticket.cargaAndroid(request, response, session);%>
<html>  
     <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>        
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
        </style>
     </head>
    <c:set var="cod" value="<%=request.getParameter("cod")%>" />     
    <c:set var="cmb_categoria" value="${ticket.ticket.categoriaId}" />     
    <body onload="categoria(${cmb_categoria} )" >
        <form id="miform" action="<% ticket.procesaEditarAndroid2(request, response, session);%>"  method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
        <center><font color=red><font style="font-size:32px" ><c:out value="${mensaje}"/>
                <table  CELLSPACING=40 cellpadding=20 border="0" width="100%">
                    <tr>  
                        <td colspan="2"  align="center"  ><font style="font-size:52px" >Incidencia 
                        <br><select>                                                                             
                                <option selected >
                                        <c:out value="${ticket.getNombreIncidencia(ticket.ticket.incidenteId)}"/>
                                </option>
                        </select>
                    <tr>  
                        <generalFiles:TagFileAjaxCategoria categoria="cmb_categoria" clase="cmb_clase" tipo="cmb_tipo"/>
                        <td colspan="2"  align="center"  ><font style="font-size:52px" >Clasificación 
                        <br><select  onchange="clase(this);" id="cmb_clase" name="cmb_clase" >
                            <option> Clasificacion....</option>
                            <option selected value="<c:out value="${claseId}"/>">
                                <c:out value="${ticket.getNombreClase(ticket.ticket.clase)}"/>
                            </option>
                        </select>
                        <generalFiles:TagFileAjaxCategoriaClase clase="cmb_clase" tipo="cmb_tipo"/>                            
                    <tr>  
                        <td colspan="2"  align="center"  ><font style="font-size:52px" >Actividad 
                        <br><select id="cmb_tipo" name="cmb_tipo" >
                            <option> Seleccione actividad ....</option>
                            <option selected value="<c:out value="${tipServId}"/>">
                                <c:out value="${ticket.ticket.tipServtipServId.descripcion}"/>
                            </option>
                        </select>
                    <tr>                        
                        <td colspan="2" align="middle"><br><br>
                            <input  type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="font-size:52px; color:red"  onclick="$('#loading').show(); $('#mensaje').hide();  "/>
                            &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="SALIR" onclick='cancelar()' style="font-size:52px; color:blue" >
               </table>
            </center>
        </form>
        <div id="loading" style="display:none"><center>
            <img src="../../images/enProceso.gif" height="240" width="240"  >
        </div>
        <script language="JavaScript">
            //document.miform.submit()
        </script>                            
    </body>
    <script type="text/javascript">
        var rotation = 0;
        $('select').css('font-size', '52px');
        //document.getElementById("fil_imagen1").onchange = function() {
        //    document.getElementById("miform").submit();
        //}                
        function rotar(elemento){
            
            rotation += 90;
            $(elemento).rotate(rotation);
            //$('#image-original').attr('src', rotatedImageSrc);                        
        }
        function cancelar(){
            location.replace('listaTicket.jsp' );
        }
        function enviarFormulario(){            
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            submitFormCount=submitFormCount+1;
            return true;
        }
function resetOrientation(srcBase64, srcOrientation, callback) {
	var img = new Image();	

	img.onload = function() {
  	var width = img.width,
    		height = img.height,
        canvas = document.createElement('canvas'),
	  		ctx = canvas.getContext("2d");
		
    // set proper canvas dimensions before transform & export
		if (4 < srcOrientation && srcOrientation < 9) {
    	canvas.width = height;
      canvas.height = width;
    } else {
    	canvas.width = width;
      canvas.height = height;
    }
	
  	// transform context before drawing image
		switch (srcOrientation) {
      case 2: ctx.transform(-1, 0, 0, 1, width, 0); break;
      case 3: ctx.transform(-1, 0, 0, -1, width, height ); break;
      case 4: ctx.transform(1, 0, 0, -1, 0, height ); break;
      case 5: ctx.transform(0, 1, 1, 0, 0, 0); break;
      case 6: ctx.transform(0, 1, -1, 0, height , 0); break;
      case 7: ctx.transform(0, -1, -1, 0, height , width); break;
      case 8: ctx.transform(0, -1, 1, 0, 0, width); break;
      default: break;
    }

		// draw image
    ctx.drawImage(img, 0, 0);

		// export base64
		callback(canvas.toDataURL());
  };

	img.src = srcBase64;
}

var originalImage = document.getElementById("image-original"),
		resetImage = document.getElementById("image-reset");

resetOrientation(originalImage.src, 5, function(resetBase64Image) {
	resetImage.src = resetBase64Image;
});


    </script>    
</html>
<%-- 
                                <td onclick="document.getElementById('img_antes2').click();"  style=" width:12%;font-size:42px">FOTO-3
                                <td align="center"> <img  class="zoom" src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto2") %> " /> 
                                <td onclick="document.getElementById('img_antes3').click();"  style=" width:12%;font-size:42px">FOTO-4
                                <td align="center"> <img  class="zoom" src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto3") %> " /> 
                                <input style="display:none" type="file" id="img_antes2" name="img_antes2"  accept="image/*"  class="hidden" capture/>
                                <input style="display:none" type="file" id="img_antes3" name="img_antes3"  accept="image/*"  class="hidden" capture/>                            
                            <c:out value="${ticket.ticket.descripcion}"/>
               <tr>
                        <td colspan="2" >
                        <center><input type="radio" id="btn_estado"  name="btn_estado"  value="800" style="height:60px; width:60px; vertical-align: middle;"><font style="font-size:42px" > Atendido
                        &nbsp;&nbsp;<input type="radio" id="btn_estado"  name="btn_estado" value="700"  style="height:60px; width:60px; vertical-align: middle;" ><font style="font-size:42px" >Atendido Parcial
                        &nbsp;&nbsp;<input type="radio" id="btn_estado"  name="btn_estado" value="100"  style="height:60px; width:60px; vertical-align: middle;" ><font style="font-size:42px" >Reportado
     --%>
