<%-- 
    Document   : editaLote
    Created on : 19/07/2013, 03:10:17 PM
    Author     : Mario 
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%@include file="/WEB-INF/jspf/sesion.jspf" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.general.Lote" %>

<jsp:useBean id="ticket"  scope="request" class="ticket.action.TicketAction" />
<jsp:useBean id="modulo" scope="request" class="fw1war.mantenimiento.Modulo" />
<jsp:useBean id="lote" scope="request" class="fw1war.general.Lote" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />
<jsp:useBean id="tabdet"   scope="request" class= "fw1war.general.TabDet" />

<% lote.cargaEditar(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% lote.procesaEditar(request, response, session);%>
</c:if>
<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/js/multi-select/css/multi-select.css"/> 
        <link rel="stylesheet" href="https://ajax.googleapis.com/ajax/libs/jqueryui/1.11.4/themes/smoothness/jquery-ui.css">
        <script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.11.4/jquery-ui.min.js"></script>
    </head>
    <body topmargin="0" bottommargin="0" leftmargin="0" rightmargin="0" onload="enCarga()" >
        <center><h2>Ingrese Lote </h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <form action=""  id="form_lote" name="form_lote" method="post" onsubmit="return enviarFormulario();" >
            <center>
                <table border="1" width="90%" class="tabla_detalle">
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Fecha de Registro</td>
                        <td>                            
                            <input readonly type="date" id="dat_fecha_lote" name="dat_fecha_lote" size="10" maxlength="10"  value="<fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${lote.t_lotecab.fecreg}" pattern="yyyy-MM-dd" />" >
                        </td>
                    </tr>

                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Descripcion del lote</td>
                        <td>
                            <input  type="text" id="txt_descripcion" name="txt_descripcion" size="50" maxlength="150"  value="<c:out value="${lote.t_lotecab.descripcion}"/>" >
                        </td>
                    </tr>
                    <tr>
                        <td nowrap valign="top"  class="tabla_detalle_columna_izquierda">Estado</td>
                        <td>
                            <input  type="text" id="txt_estado" name="txt_estado" size="15"  value="<c:out value="${lote.t_lotecab.estado}"/>" >
                        </td>
                    </tr>
<%-- 
                    <tr>
                        <td nowrap valign="top" colspan="2" class="tabla_detalle_columna_derecha" >
                            <select id='cmb_incidencia' name="cmb_incidencia"   style="width:720px;"   multiple="multiple">
                                <c:forEach var="row" items="${ticket.reportados}"> 
                                    <option value="<c:out value="${row.ticketId}"/>"  >
                                         <c:out value="${row.ptoVtaptoVtaId.corta}"/>-<c:out value="${row.tipServtipServId.descripcion}"/>
                                    </option>
                                </c:forEach>                                
                            </select>
                            <script type="text/javascript">
                            // run pre selected options
                            $('#cmb_incidencia').multiSelect({
                                keepOrder: true,
                                selectableHeader: "<div class='custom-header'><center><font color=red>SELECCIONAR INCIDENCIAS</div>",
                                selectionHeader:  "<div class='custom-header'><center><font color=red>SELECCIONADOS</div>"
                            });
                            </script>
--%>                    
                </table>
                <table border="1" width="90%" class="tabla_detalle">
                    <tr>
                    <td nowrap valign="top"  width="50%"   class="tabla_detalle_columna_derecha" >Buscar:   
                        <input id="buscar" type="text" class="form-control" />                    
                    <tr>
                        <td nowrap valign="top"  width="50%"   class="tabla_detalle_columna_derecha" >
                        <table class="mytable" id='table1'>                             
                            <tbody class="connectedSortable">  
                                <tr id="table1">
                                    <th>Punto de Atencion</th>
                                    <th>Actividad</th>  
                                </tr>
                                <c:forEach var="row" items="${ticket.reportados}"> 
                                <tr id="table1">   
                                    <td><c:out value="${row.ptoVtaptoVtaId.corta}"/></td>
                                    <td><c:out value="${row.tipServtipServId.descripcion}"/></td>
                                </tr>
                                </c:forEach>                                
                            </tbody> 
                        </table>
                        <td nowrap valign="top"   width="50%"   class="tabla_detalle_columna_derecha" >
                        <table class="mytable" id='table2'>  
                            <tbody class="connectedSortable">  
                                <tr id="table2">
                                    <th>Punto de Atencion</th>
                                    <th>Actividad</th>  
                                </tr>
                            </tbody> 
                        </table> 
                    </tr>
                       <td colspan=2 align="center"> 
                            <input  type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="color: blue;" >
                            &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="SALIR" onclick='cancelar()' style="color: red;">
                        </td>
                    </tr>

                </table>
            </center>
        </form>
    </body>
    <script type="text/javascript">
        document.querySelector("#buscar").onkeyup = function(){
            $TableFilter("#table1", this.value);
        }
        $TableFilter = function(id, value){
            var rows = document.querySelectorAll(id + ' tbody tr');
            for(var i = 0; i < rows.length; i++){
                var showRow = false;
                var row = rows[i];
                row.style.display = 'none';
                for(var x = 0; x < row.childElementCount; x++){
                    if(row.children[x].textContent.toLowerCase().indexOf(value.toLowerCase().trim()) > -1){
                        showRow = true;
                        break;
                    }
                }
                if(showRow){
                    row.style.display = null;
                }
            }
        }        
        ////        
        $(document).ready(function(){
            var startTable = "table1";
            var $tabs=$("#" + startTable);
            $( "tbody.connectedSortable")
            .sortable({
                connectWith: ".connectedSortable",
                items: "> tr:not(:first)",
                appendTo: $tabs,
                helper:"clone",
                cursor:"move",
                zIndex: 999990
            })
            .disableSelection()
            ;
            $($tabs).droppable({
                accept: ".connectedSortable tr",
                hoverClass: "ui-state-hover",
                drop:function(event, ui){
                    var start= ui.draggable.attr("id");
                    var desTable = $(this).attr("id");
                    //alert("start: " + start + "   desTable: " + desTable);
                    return false;
                }
            });

            var startTable2 = "table2";
            var $tabs2=$("#" + startTable2);
            $( "tbody.connectedSortable")
            .sortable({
                connectWith: ".connectedSortable",
                items: "> tr:not(:first)",
                appendTo: $tabs2,
                helper:"clone",
                cursor:"move",
                zIndex: 999990
            })
            .disableSelection()
            ;
            $($tabs2).droppable({
                accept: ".connectedSortable tr",
                hoverClass: "ui-state-hover",
                drop:function(event, ui){
                    var start= ui.draggable.attr("id");
                    var desTable = $(this).attr("id");
                    //alert("start: " + start + "   desTable: " + desTable);      
                    return false;
                }
            });
        });        
        var submitFormCount = 0;
        
        function enCarga(){
        }
        function cancelar(){
            location.replace('listaLote.jsp');
        }
        function enviarFormulario(){
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
        }
    </script>    
</html>
