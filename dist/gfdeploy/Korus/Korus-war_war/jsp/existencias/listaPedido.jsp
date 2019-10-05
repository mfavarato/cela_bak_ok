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
<%@page import="fw1war.existencias.Pedido" %>

<jsp:useBean id="pedido"  scope="request" class= "fw1war.existencias.Pedido" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />
<jsp:useBean id="tabdet"     scope="request" class= "fw1war.general.TabDet" />


<c:if test="${param.resultadoEditar=='1'}" >
    <c:set var="mensaje" value="El registro fue agregado." />
</c:if>
<c:if test="${param.resultadoEditar=='2'}" >
    <c:set var="mensaje" value="El registro fue modificado." />
</c:if>
    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    <body>
        <center><h2>Pedidos </h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font><br>
        <input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
        <!-- pager -->
        <div id="pager" class="pager">
          <form>
            <img src="<c:out value="${pageContext.request.contextPath}" />/js/tablesorter-master/addons/pager/icons/first.png" class="first"/>
            <img src="<c:out value="${pageContext.request.contextPath}" />/js/tablesorter-master/addons/pager/icons/prev.png" class="prev"/>
            <!-- the "pagedisplay" can be any element, including an input -->
            <span class="pagedisplay" data-pager-output-filtered="del&nbsp;{startRow} al&nbsp; {endRow} &nbsp; Total:&nbsp;{filteredRows}"></span>
            <img src="<c:out value="${pageContext.request.contextPath}" />/js/tablesorter-master/addons/pager/icons/next.png" class="next"/>
            <img src="<c:out value="${pageContext.request.contextPath}" />/js/tablesorter-master/addons/pager/icons/last.png" class="last"/>
            <select class="pagesize">
              <option value="10">10</option>
              <option value="50">50</option>
              <option value="100">100</option>
              <option value="all">Todo</option>
            </select>
          </form>
        </div>
        <center><table id="my-table-sorter" class="tablesorter" border=0 style="width: 75%" > 
        <thead> 
            <tr  class='tabla_simple_cabecera' >
                <th  align="center">Pedido</th>
                <th  align="center">Fecha</th>
                <th  width="35%" align="center">Observacion</th>
                <th class="filter-select"  width="15%" align="center">Estado</th>
                
                <th width="5%">Editar</th>
            </tr>
         </thead>         
        <tbody> 
            <c:forEach var="row" items="${pedido.t_pedcabs}">
            <tr>
                <td><c:out value="${row.numped}"/></td> 
                <td><fmt:formatDate type = "date"  pattern="dd-MM-yyyy"  value="${row.fecemi}" /></td>
                <td><c:out value="${row.obsped}"/></td> 
                <td><c:out value="${tabdet.getCodespe(row.estado)}"/></td> 
                <td align="center">
                    <a class="iconEdit" href='editaPedido.jsp?numped=<c:out value="${row.numped}"/>' >
                </td>
            </tr>           
            </c:forEach>
         </tbody>            
        </table>              
    </body>
    <script type="text/javascript">
        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        }
    </script>
   </html>
