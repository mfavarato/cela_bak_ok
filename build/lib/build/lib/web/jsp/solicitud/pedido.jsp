<%-- 
    Document   : pedido
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
--%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %> 
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 
<%@ include file="/WEB-INF/jspf/sesion.jspf" %>
<%@page pageEncoding="ISO-8859-1" contentType="text/html" %>
<%@page import="java.util.*" %>

<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />
<jsp:useBean id="pedido"  scope="request" class= "fw1war.existencias.Pedido" />
<html>
<c:if test="${not empty param.btn_aceptar}" >
    <% pedido.procesaEditar(request, response, session);%>
</c:if>    
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/windows/window.js"> </script>
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/tiny_mce/tiny_mce.js"></script>
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/jquery/jquery-2.0.3.js"></script> 
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/jquery/jquery.tablesorter.js"></script>         
        <script type="text/javascript"> $(document).ready(function() {$("#my-table-sorter").tablesorter(); }); </script>
        
    </head>
    <body  onload="" >

        <!--<img src='<c:out value="${pageContext.request.contextPath}" />/images/pronablanco.gif' border='' vspace="0" hspace="0">-->
        <center><font style="font-size:20px"> Pedido de Materiales </font></center>
        <form action=""  id="form_pedido" name="form_pedido" method="post" onsubmit="return enviarFormulario();" >
                <center>
                    <table border=1  class="tabla_detalle">
                        <tr>
                            <td>Almacen:</td>
                            <td>
                                <select id="cmb_almacen" name="cmb_almacen"  style="width:150px">
                                    <option value="10">Molino </option>
                                    <option value="20">Fideos </option>
                                    <option value="30">Materia Prima</option>
                                    <option value="90">Produccion</option>
                                </select>
                            </td>

                            <td>Situación:</td>
                            <td>
                                <select id="cmb_situacion" name="cmb_situacion"  style="width:150px">
                                    <option value="1">Pendiente</option>
                                    <option value="2">Transito</option>                                    
                                    <option value="3">Cerrado</option>
                                </select>
                            </td>
                            <td>Fecha Pedido Desde:</td>
                            <td><input type="date" id="dat_desde" name="dat_desde" size="20" maxlength="25" pattern="dd/MM/yyyy" ></td>
                            <script>
                                dhtmlx.image_path = "../timepicker/codebase/imgs/"
                                mCal = new dhtmlxCalendarObject("dat_desde");
                                mCal.setDateFormat("%d/%m/%Y");
                                mCal.enableTime(false);
                                mCal.draw();
                            </script>
                            
                            <td>Fecha Pedido Hasta:</td>
                            <td><input type="date" id="dat_hasta" name="dat_hasta" size="20" maxlength="25" pattern="dd/MM/yyyy HH:mm:ss"  ></td>
                            <script>
                                dhtmlx.image_path = "../timepicker/codebase/imgs/"
                                mCal = new dhtmlxCalendarObject("dat_hasta");
                                mCal.setDateFormat("%d/%m/%Y");
                                mCal.enableTime(false);
                                mCal.draw();
                            </script>
                        </tr>
                </table> 
                <table> 
                        <tr>
                            <td><input type="radio" name="detalle" value="D"  onclick="this.form.submit();" /> Detalle     </td>
                            <td><input type="radio" name="detalle" value="C"  onclick="this.form.submit();" /> &nbsp;&nbsp;Consolidado </td>
                        </tr>
                </table> 
                    
                    <c:if test="${not empty param.detalle}" >
                        <%= pedido.procesaDetalle(request, response, session)%>
                    </c:if>
                <table> 
                    <tr>
                        <td colspan=2 align="center"> 
                            <input type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="color: blue;" >
                            &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
                        </td>
                    </tr>
                </table> 
                    
        </form>
                  
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>

        <script type="text/javascript">
            
            function enCarga(){
                masOpciones=false;
                $('tr_mostrar_columnas').hide();
                $('tr_ordenar_por').hide();
                if( $('cmb_equipo_zonal').value!='0'){
                    equipoZonal($('cmb_equipo_zonal'));
                }
            }
            function enviarFormulario(){
            confirm ("Se van a generar los vales de salida de almacen, desea contnuar ?");
                if (submitFormCount != 0) {
                    alert('La transacción ya fue enviada espere por favor.');
                    return false;
                }
            }            
            function cancelar(){
            location.replace('<c:out value="${pageContext.request.contextPath}" />/index.jsp');
            }
            function validaFormulario(){
                document.getElementById('txt_texto').value=trim(document.getElementById('txt_texto').value);
                document.getElementById('txt_fecha_desde').value=trim(document.getElementById('txt_fecha_desde').value);
                document.getElementById('txt_fecha_hasta').value=trim(document.getElementById('txt_fecha_hasta').value);
                //valida fechas
                if( $('txt_fecha_desde').value!=''){
                    var mensaje=esFecha($('txt_fecha_desde'));
                    if(mensaje!=''){
                        alert(mensaje);
                        $('txt_fecha_desde').focus();
                        $('txt_fecha_desde').select();
                        return false;
                    }
                }

                if( $('txt_fecha_hasta').value!=''){
                    mensaje=esFecha($('txt_fecha_hasta'));
                    if(mensaje!=''){
                        alert(mensaje);
                        $('txt_fecha_hasta').focus();
                        $('txt_fecha_hasta').select();
                        return false;
                    }
                }
                if( $('txt_texto').value!=''){
                    if($('txt_texto').value.length<=3){
                        alert('El texto debe ser de al menos 3 letras.');
                        $('txt_texto').focus();
                        $('txt_texto').select();
                    }
                }
                return true;
            }
            function imprimir(){
                $('cabecera').hide();
                $('filtro').hide();
                $('barra_menu').hide();
                $('barra_informacion').hide();
                $('controles_impresion').hide();
                window.print();
                $('controles_impresion').show();
                $('barra_informacion').show();
                $('barra_menu').show();
                $('filtro').show();
                $('cabecera').show();
            }
            function mostrarMasOpciones(){
                if(masOpciones){
                    $('tr_mostrar_columnas').hide();
                    $('tr_ordenar_por').hide();
                    masOpciones=false;
                }else{
                    $('tr_mostrar_columnas').show();
                    $('tr_ordenar_por').show();
                    masOpciones=true;
                }

            }
        function selydestodos(form,activa) {
        for(i=0;i<form.elements.length;i++) {
            if(form.elements[i].type=="checkbox") {
                form.elements[i].checked=activa;
             }
         }
        var inputs = document.getElementsByTagName("input");
        for (i=0; i < inputs.length; i++) {            
            if (inputs[i].type == "text") {
             if (inputs[i].name.substring(0, 14) === "can_pendiente_") {
                var secuencia = trim(inputs[i].name.substring(14));
                if (activa) {
                     document.getElementById(inputs[i].name).value =  document.getElementById("cantidad"+secuencia).value ;
                }else{
                     document.getElementById(inputs[i].name).value = 0;                    
                }
             }
            }
         }
        }
        
        function handleClick(secuencia,cantidad,activa) {
            if (activa)  {
            document.getElementById("can_pendiente_"+secuencia).value = cantidad;
            }else{
            document.getElementById("can_pendiente_"+secuencia).value = 0;
            }            
        }            
        </script>
    </body>
</html>




