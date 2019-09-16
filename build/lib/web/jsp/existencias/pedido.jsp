<%-- 
    Document   : pedido
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
<c:if test="${not empty param.btn_aceptar}" >
    <% pedido.generaNota(request, response, session);%>
</c:if>    
--%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %> 
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 
<%@ include file="/WEB-INF/jspf/sesion.jspf" %>
<%@page pageEncoding="ISO-8859-1" contentType="text/html" %>
<%@page import="java.util.*" %>

<jsp:useBean id="pedido"  scope="request" class= "fw1war.existencias.Pedido" />
<jsp:useBean id="formula" scope="request" class= "fw1war.cosest.Formula" />
<jsp:useBean id="nota"    scope="request" class= "fw1war.existencias.NotaAlmacen" />
<jsp:useBean id="almacen" scope="request" class= "fw1war.existencias.Almacen" />
<jsp:useBean id="tipo"    scope="request" class= "fw1war.general.TipMov" />
<jsp:useBean id="clase"   scope="request" class= "fw1war.general.ClaMov" />
<jsp:useBean id="mensaje" scope="request" class= "java.lang.String" />
<% pedido.generaNota(request, response, session);%>

<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/jquery/jquery-2.0.3.js"></script> 
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/jquery/jquery.tablesorter.js"></script>         
        <script type="text/javascript">
        $(document).ready(function() { 
          $("#my-table-sorter").tablesorter({ sortList:[[0,0],[1,0]]}); 
        }); 
        </script>
	<script>
		function habilitar(value)
			if(value=="1")
			{
				// desabiltamos destino
				document.getElementById("cmb_almacen_destino").disabled=true;
			}else if(value=="2"){
				// habilitamos destino
				document.getElementById("cmb_almacen_destino").disabled=false;
			}
		}
	</script>        
    </head>
    <%@ include file="/WEB-INF/jspf/paginaCabecera.jspf" %>             
    <body  onload="" >
        <center><h2>Pedido de Materiales para Produccion </h2></center>
        <form action=""  id="form_pedido" name="form_pedido" method="post" onsubmit="return enviarFormulario();" >
            <center><table border="1"  style='width: 80%' class="tabla_detalle">
                    <tr>                        
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Almacen Origen</td>
                        <td><select required id="cmb_almacen_origen" name="cmb_almacen_origen"  >
                                <option> </option>
                                <c:forEach var="row" items="${almacen.t_maealms}">
                                    <option ${nota.notaCab.t_NOTCABPK.codAlm == row.codAlm ? "selected" : ""}  value="<c:out value="${row.codAlm}"/>">
                                         <c:out value="${row.nomAlm}"/>
                                    </option>
                                </c:forEach>                                
                        </select></td>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Tipo de Movimiento </td>
                        <td>
                            <select required id="cmb_tipo" name="cmb_tipo" onclick ="mostesc10(this.value);">                                
                                <c:forEach var="row" items="${tipo.t_tipmovs}">
                                    <option ${nota.notaCab.tipMov.tipMov == row.tipMov ? "selected" : ""}  value="<c:out value="${row.tipMov}"/>">
                                         <c:out value="${row.nomTipMov}"/>
                                    </option>
                                </c:forEach>                                
                                <option selected  value="<c:out value="${nota.tipMov.tipMov}"/>">
                                    <c:out value="${nota.getNombreTipo(nota.notaCab.tipMov.tipMov)}"/>
                                </option>
                            </select>
                        </td>
                    </tr>
                    <tr>  
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Fecha</td>
                        <td><input required type="date" id="dat_fecha" name="dat_fecha" size="10" maxlength="10"  value="<fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${nota.notaCab.fecDoc}" pattern="yyyy-MM-dd"/>" ></td>
                    
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda"> Almacen Destino</td>
                        <td><select required id="cmb_almacen_destino" name="cmb_almacen_destino" >
                                <option> </option>
                                <c:forEach var="row" items="${almacen.t_maealms}">
                                    <option ${nota.notaCab.t_NOTCABPK.codAlm == row.codAlm ? "selected" : ""}  value="<c:out value="${row.codAlm}"/>">
                                         <c:out value="${row.nomAlm}"/>
                                    </option>
                                </c:forEach>                                
                        </select></td>
                    </tr>
                </table>
                    <%= pedido.procesaDetalle(request, response, session)%>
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
            function mostesc10(v) 
            { 
            var d1="none"; 
            var d2="block"; 
            switch(v) 
            { 
            case "T10": // transferencia
            { 
            d1="block"; 
            d2="block"; 
            } 
            break; 
            } 
            document.getElementById('cmb_almacen_destino').style.display=d1; 
            document.getElementById('cmb_almacen_origen').style.display=d2; 
            } 
            
            function enCarga(){
                masOpciones=false;
                $('tr_mostrar_columnas').hide();
                $('tr_ordenar_por').hide();
                if( $('cmb_equipo_zonal').value!='0'){
                    equipoZonal($('cmb_equipo_zonal'));
                }
            }
            function enviarFormulario(){
                if (submitFormCount != 0) {
                    alert('La transacción ya fue enviada espere por favor.');
                    return false;
                }

                submitFormCount=submitFormCount+1;
                return true;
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




