<%-- 
    Documento  : listaProducto
    Clase      : fw1war.existencias.Producto
    Variable   : producto
    Items      : productos
    URL        : editaProducto.jsp
    Id         : productoId
    Created on : 17/12/2013, 11:02:21 PM
    Author     : Administrador
--%> 

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%@include file="/WEB-INF/jspf/sesion.jspf" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.existencias.Producto" %>

<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />
<jsp:useBean id="guia"  scope="request" class= "fw1war.existencias.NotaDetalle" />

<f:view>
    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    <body>
        <center><h2>Guias de Remision </h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center><br>
        <center><input type="button"  value="EXCEL"  onclick="tableToExcel('tablesorter', 'Movimientos')" style="color: green;" >
        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;"></center><br>
        <center><table id="tablesorter" class="tablesorter" border=1 style="width: 80%" > 
            <thead> 
                <tr  class='tabla_simple_cabecera' >
                <th align="center" width="3%"  >&nbsp;</th>
                <th  class="filter-select" align="center">PoS</th>
                <th  class="filter-select" align="center" width="3%"  >N°Pedido</th>
                <th align="center" width="3%"  >N°Guia</th>
                <th align="center">Fecha</th>
                <th  class="filter-select" align="center">Producto</th>
                <th align="center">C.Pedida</th>                
                <th align="center">C.Atendida</th>
                <th align="center">Costo</th>
            </tr>
         </thead>         
         <tbody> 
             <c:forEach var="row" items="${guia.movimientos}">
            <tr>
                <td></td> 
                <td><c:out value="${row.tNotcab.ptovtaId.corta}"/></td> 
                <td><c:out value="${row.tNotcab.numPed}"/></td> 
                <td><c:out value="${row.t_NOTDETPK.numMov}"/></td>
                <td><fmt:formatDate type = "date"  pattern="E dd-MM-yyyy"  value="${row.tNotcab.fecDoc}" />
                <td><c:out value="${row.tMaepro.nomPro}"/></td>
                <td><c:out value="${row.canEnt}"/></td>
                <td><c:out value="${row.canEntCons}"/></td>
                <td><c:out value="${row.cosUni}"/></td>
                
                
           </tr>           
            </c:forEach>
         </tbody>            
        </table>              
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">
        var tableToExcel = (function() {
          var uri = 'data:application/vnd.ms-excel;base64,'
            , template = '<html xmlns:o="urn:schemas-microsoft-com:office:office" xmlns:x="urn:schemas-microsoft-com:office:excel" xmlns="http://www.w3.org/TR/REC-html40"><head><!--[if gte mso 9]><xml><x:ExcelWorkbook><x:ExcelWorksheets><x:ExcelWorksheet><x:Name>{worksheet}</x:Name><x:WorksheetOptions><x:DisplayGridlines/></x:WorksheetOptions></x:ExcelWorksheet></x:ExcelWorksheets></x:ExcelWorkbook></xml><![endif]--></head><body><table>{table}</table></body></html>'
            , base64 = function(s) { return window.btoa(unescape(encodeURIComponent(s))) }
            , format = function(s, c) { return s.replace(/{(\w+)}/g, function(m, p) { return c[p]; }) }
          return function(table, name) {
            if (!table.nodeType) table = document.getElementById(table)
            var ctx = {worksheet: name || 'Worksheet', table: table.innerHTML}
            window.location.href = uri + base64(format(template, ctx))
          }
        })()
        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        }
    </script>
    </html>
</f:view>
