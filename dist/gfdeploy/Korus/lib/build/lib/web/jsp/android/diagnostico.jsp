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
            
        </style>
     </head>
    <script src="<c:out value="${pageContext.request.contextPath}" />/js/image-compressor-master/dist/image-compressor.js"></script> 
    <center  style="color:#006 ;font-size:64px;">${ticket.getCorta(ptoVtaId)}
    <body>
    <c:set var="ptoVtaId" value="<%=session.getAttribute("ptoVtaId")%>" />
        <form method="post" onsubmit="return enviarFormulario();" >            
            <table  CELLSPACING=10 cellpadding=10 border="1" width="100%">
                <tr>                        
                <td colspan="2" align="middle">
                    <table  id="actividades"  CELLSPACING=1 cellpadding=10 border="2" width="100%" >
                        <tr>  
                            <td colspan="4"  align="center"  ><font style="font-size:54px; color:#FFFFFF" >Diagnostico 
                        <tr>
                            <td align="center" onclick ="categoriaSola(${ticket.ticket.categoriaId});" title="" ><font style="font-size:50px; color:#FFFFFF" >Grupo&nbsp;&nbsp;
                            <td align="center" ><font style="font-size:50px; color:#FFFFFF" >Actividad
                            <td align="center" ><font style="font-size:50px; color:#FFFFFF" >Cant.
                            <td align="center" >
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
                              <input type="text" id="txt_cantidad" name="txt_cantidad" size="5" maxlength="5" value="1" style="font-size:36px;vertical-align: top;" >&nbsp;&nbsp;&nbsp;&nbsp;
                              <td>
                              <img src="${pageContext.request.contextPath}/images/descarga.png"  onclick="actividad(this , <c:out value='${ticket.ticket.ticketId}'/>)" />                                    
                              <generalFiles:TagFileAjaxAgregaActividad actividad="tipoId"/>                                
                              <generalFiles:TagFileAjaxCategoriaClaseSola clase="cmb_clase" tipo="cmb_tipo"/>                                         
                              <c:forEach var="row" items="${ticket.getActividades(ticket.ticket.ticketId)}"> 
                                <tr>
                                    <td colspan="2"><a href='eliminaActividad.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.ticketactividadId}"/>&id=<c:out value="${row.ticketid.ticketId}"/> ' onclick="return confirm('¿ Desea eliminar ?');">
                                      <font style="font-size:42px; color:#000" ><c:out value="${row.tipServId.descripcion}"/>  </a>
                                    <td colspan="2"  align="center"><font style="font-size:36px; color:#000" ><c:out value="${row.canped}"/>
                              </c:forEach> 
                      </table>                        
                      <tr>                        
                          <td colspan="3" align="middle"><br><br>
                          <input type="button" id="btn_cancelar"  name="btn_cancelar" value="SALIR" onclick="cancela();" style="font-size:64px; color:red" >
              </table>                        
        </form>
        <div id="loading" style="display:none"><center>
            <img src="../../images/enProceso.gif" height="180" width="180"  >
        </div>
    </body>
<script>
    $('select').css('font-size', '62px');    
    function cancela(){
        location.replace('listaTicket.jsp?ptoVtaId=<c:out value="${sessionScope.ptoVtaId}"/>' );
    };
</script> 
</html>
