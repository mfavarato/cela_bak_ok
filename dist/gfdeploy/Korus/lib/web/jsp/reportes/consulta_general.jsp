<%-- 
    Document   : edita Nota de almacen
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

<jsp:useBean id="mensaje" scope="request" class= "java.lang.String" />
<jsp:useBean id="procesaGrafico"  scope="request" class= "fw1war.graficos.ConteoCasos" />
            
<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body>
    <br><center><h2>Cruce de Variables<c:out value="${periodo.modo}"/></h2></center>
        <div ><center>
        <form action="cruceVariables.jsp"  onsubmit="return enviarFormulario();">
            <center>
                <table border="1" width="500px" class="tabla_detalle">
                    <tr align="center">
                        <td class='td_columna_derecha' >
                        <label for="FromDate"> Desde:</label>
                        <input required type="date" id="desde" name="desde" onChange="estado(); centro(); room();  floor(); categoria(); clase(); tipo(); "  />    

                        <label for="FromDate"> Hasta:</label>
                        <input type="date" id="hasta" name="hasta"/>
                </table>
                <generalFiles:TagFileAjaxDistinctEstado estado="cmb_estado" />
                <generalFiles:TagFileAjaxDistinctCentro centro="cmb_centro" />
                <generalFiles:TagFileAjaxDistinctRoom   room="cmb_room"  />
                <generalFiles:TagFileAjaxDistinctFloor  floor="cmb_floor"  />
                <generalFiles:TagFileAjaxDistinctCategoria categoria="cmb_categoria"  />
                <generalFiles:TagFileAjaxDistinctClase clase="cmb_clase"  />
                <generalFiles:TagFileAjaxDistinctTipo tipo="cmb_tipo"  />
                
                <br>
                <table border="0" width="500px" class="tabla_detalle">
                    <tr><td><br>
                    <tr>
                        <%-- estado--%> 
                        <td width="20%" align="center">
                        <input type="radio" id="radio" name="radio" value="Estado" checked >
                        <td>
                        Estado
                        <td>
                        <select  id="cmb_estado" name="cmb_estado"  >
                            <option selected value="0" > Todos   </option>
                            <option value="<c:out value="${estadoId}"/>">
                                <c:out value="${descripcion}"/>                               
                            </option>
                        </select>
                        </select><br><br>                              
                    <tr>
                        <%-- Centro--%> 
                        <td align="center">
                        <input type="radio" id="radio" name="radio" value="Centro" >
                        <td>
                        Place
                        <td>
                        <select  id="cmb_centro" name="cmb_centro"  >
                            <option selected value="0" > Todos   </option>
                            <option value="<c:out value="${centroId}"/>">
                                <c:out value="${descripcion}"/>
                            </option>
                        </select>
                        </select><br><br>                              
                    <tr>
                        <%-- Room--%> 
                        <td align="center">
                        <input type="radio" id="radio" name="radio"  value="Room" >
                        <td>
                        Room
                        <td>
                        <select  id="cmb_room" name="cmb_room"  >
                            <option selected value="0" > Todos   </option>
                            <option value="<c:out value="${roomId}"/>">
                                <c:out value="${descripcion}"/>
                            </option>
                        </select>
                        </select><br><br>                              
                    <tr>
                        <%-- Floor--%> 
                        <td align="center">
                        <input type="radio" id="radio" name="radio"  value="Floor" >
                        <td>
                        Brand
                        <td>
                        <select  id="cmb_floor" name="cmb_floor"  >
                            <option selected value="0" > Todos   </option>
                            <option value="<c:out value="${floorId}"/>">
                                <c:out value="${descripcion}"/>
                            </option>
                        </select>
                        </select><br><br>                              
                    <tr>
                        <%-- Categoria--%> 
                        <td align="center">
                        <input type="radio" id="radio" name="radio"  value="Categoria" >
                        <td>
                        Categoría
                        <td>
                        <select  id="cmb_categoria" name="cmb_categoria"  >
                            <option selected value="0" > Todos   </option>
                            <option value="<c:out value="${categoriaId}"/>">
                                <c:out value="${descripcion}"/>
                            </option>
                        </select>
                        </select><br><br>                              
                    <tr>
                        <%-- Clase--%> 
                        <td align="center">
                        <input type="radio" id="radio" name="radio"  value="Clase" >
                        <td>
                            Clase
                        <td>
                        <select  id="cmb_clase" name="cmb_clase"  >
                            <option selected value="0" > Todos   </option>
                            <option value="<c:out value="${claseId}"/>">
                                <c:out value="${descripcion}"/>
                            </option>
                        </select>
                        </select><br><br>                              
                    <tr>
                        <%-- Tipo--%> 
                        <td align="center">
                        <input type="radio" id="radio" name="radio"  value="Tipserv" >
                        <td>
                            Tipo
                        <td>
                        <select  id="cmb_tipo" name="cmb_tipo"  >
                            <option selected value="0" > Todos   </option>
                            <option value="<c:out value="${tipoId}"/>">
                                <c:out value="${descripcion}"/>
                            </option>
                        </select>
                        </select><br><br>                              
                    <tr><tr>
                        <td align="middle" colspan="3" >
                        <br><input  type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="font-size:18px; color:red"  onclick="$('#loading').show(); $('#mensaje').hide();  "/>
                        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="font-size:18px; color:blue" >

                    </tr>
                </table>
            </center>
        </form>
        </div>
    
        <div id="loading" style="display:none"><center>
         &nbsp;&nbsp;<img src="../../images/enProceso.gif" height="40" width="40"  >
        </div>
    <script type="text/javascript">
        document.getElementById("hasta").valueAsDate = new Date()
        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        }
        function enviarFormulario(){            
            var fecha1= document.getElementById("desde").value;
            var fecha2= document.getElementById("hasta").value;
            var date1 = new Date(fecha1);
            var date2 = new Date(fecha2);
            if(date2 < date1) {
               alert('Fecha Final debe ser mayor o igual que fecha inicial');
                return false;
            }            
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            submitFormCount=submitFormCount+1;
            return true;
        }
    </script>    
</html>


