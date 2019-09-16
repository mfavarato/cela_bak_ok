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
            input[type=checkbox] {
              transform: scale(1.5);
            }
            .zoom {
                padding: 0px;
                /*transition: transform .5s;  Animation */
                transition-timing-function: cubic-bezier(0.2, 0.4, 0.7, 0.8);
                width: 240px;
                height: 240px;
                margin: 0 auto;
            }

            .zoom:hover {
                transform: scale(5); /* (150% zoom - Note: if the zoom is too large, it will go outside of the viewport) */
            }
            
        </style>
     </head>
    <c:set var="cod" value="<%=request.getParameter("cod")%>" />     
    <body>
        <form id="miform" action="<% ticket.procesaEditarAndroid(request, response, session);%>"  method="post" onsubmit="return enviarFormulario();" enctype="multipart/form-data">
        <center><font color=red><font style="font-size:32px" ><c:out value="${mensaje}"/>
                <table  CELLSPACING=50 cellpadding=20 border="1" width="100%">
                        <td colspan="2" >
                            <table width="100%"  border="0">
                            <td align="center" onclick="document.getElementById('img_antes').click();">
                            <img id="img" class="zoom" src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto") %>" />                             
                            <input required style="display:none" type="file" id="img_antes" name="img_antes"   accept="image/*"  class="hidden" capture/>
                            
                            <td  align="center" onclick="document.getElementById('img_antes1').click();">
                            <img id="img1" class="zoom" src="data:image/jpeg;charset=utf-8;base64,<%= request.getAttribute("foto1") %>" />                             
                            <input  required style="display:none" type="file" id="img_antes1" name="img_antes1"   accept="image/*"  class="hidden" capture/>
                            </table>
                            
                    <tr>  
                        <td colspan="2" ><font style="font-size:52px" >Tipo de Incidencia 
                        <br><select id="cmb_categoria" name="cmb_categoria" style="background-size:52px;
                                                                                -moz-appearance:none;
                                                                                -webkit-appearance:none;
                                                                                -ms-appearance:none;
                                                                                -o-appearance:none;
                                                                                appearance:none;
                                                                                cursor:pointer"  onblur ="categoria(this);" >                                                                                
                            <option></option>
                            <c:forEach var="row" items="${ticket.categorias}">
                                <option ${ticket.ticket.categoriaId == row.categoriaId ? "selected" : ""}  value="<c:out value="${row.categoriaId}"/>">
                                     <c:out value="${row.descripcion}"/>
                                </option>
                            </c:forEach>                                
                        </select>
                        <generalFiles:TagFileAjaxCategoria categoria="cmb_categoria" clase="cmb_clase" />
                    <tr>
                        <td colspan="2" ><font style="font-size:52px" >Incidencia 
                        <br><select  onchange="clase(this);" id="cmb_clase" name="cmb_clase" >
                            <option> Seleccione Tipo de Incidencia....</option>
                            <option selected value="<c:out value="${claseId}"/>">
                                <c:out value="${ticket.getNombreClase(ticket.ticket.clase)}"/>
                            </option>
                        </select>
                        <generalFiles:TagFileAjaxCategoriaClase clase="cmb_clase" tipo="cmb_tipo"/>                            
                    <tr><br>
                        <td><font style="font-size:52px" >Actividad:&nbsp;
                        <select id="cmb_tipo" name="cmb_tipo" >
                            <option> Seleccione Incidencia ....</option>
                            <option selected value="<c:out value="${tipServId}"/>">
                                <c:out value="${ticket.ticket.tipServtipServId.descripcion}"/>
                            </option>
                        </select><font style="font-size:52px" >
                        Cantidad:&nbsp;<input style="font-size:52px; width:80" type="text" id="txt_cantidad" name="txt_cantidad" onchange="actividad(this ,<c:out value="${ticket.ticket.ticketId}"/> );" ><br>
                        <generalFiles:TagFileAjaxAgregaActividad actividad="cmb_tipo"/>
                        <table  id="demo">
                            <c:forEach var="row" items="${ticket.getActividades(ticket.ticket.ticketId)}">
                                    <font style="font-size:52px" ><c:out value="${row.canped}"/>&nbsp;&nbsp;<c:out value="${row.tipServId.descripcion}"/><br>
                            </c:forEach> 
                        </table>
                    <tr>  
                        <td><font style="font-size:52px" >Observaciones
                         <br><textarea  style="font-size: 42pt; "  rows="2" cols="30"  id="txt_descripcion" name="txt_descripcion"  >${ticket.ticket.descripcion.trim()}</textarea>
                    <tr>                        
                        <td colspan="2" align="middle"><br>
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
        $('select').css('font-size', '52px');
        //document.getElementById("fil_imagen1").onchange = function() {
        //    document.getElementById("miform").submit();
        //}                
        function cancelar(){
            location.replace('listaTicket.jsp' );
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
