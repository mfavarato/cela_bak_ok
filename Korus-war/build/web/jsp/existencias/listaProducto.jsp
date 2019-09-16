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

<jsp:useBean id="producto"  scope="request" class= "fw1war.existencias.Producto" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />


<c:if test="${param.resultadoEditar=='1'}" >
    <c:set var="mensaje" value="El registro fue agregado." />
</c:if>
<c:if test="${param.resultadoEditar=='2'}" >
    <c:set var="mensaje" value="El registro fue modificado." />
</c:if>
<c:if test="${not empty param.cod}" >
    <% producto.procesaBorrar(request, response, session);%>
</c:if>
<f:view>
    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    <body>
        <center><h2>Materiales </h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center><br>
        <center><input type="button" id="btn_nuevo"  name="btn_nuevo" value="NUEVO"  onclick='nuevo()' style="color: blue;" >
        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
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
        <center><table id="my-table-sorter" class="tablesorter" border=0 style="width: 80%" > 
            <thead> 
                <tr  class='tabla_simple_cabecera' >
                <th  class="filter-select" align="center">Tipo</th>
                <th align="center">Codigo</th>
                <th  width="55%" align="center">Descripción</th>
                <th  width="8%"  align="center">Precio</th>                
                    <th width="5%">Editar</th>
                    <th width="5%">Borrar</th>                
            </tr>
         </thead>         
         <tbody> 
             <c:forEach var="row" items="${producto.t_maepros}">
            <tr>
                <td><c:out value="${row.tipPro.nomTipPro}"/></td> 
                <td><c:out value="${row.codPro}"/></td> 
                <td><c:out value="${row.nomPro}"/></td> 
                <td align="right" ><fmt:formatNumber type="number"  pattern="#,##0.00"  maxIntegerDigits="4" value="${row.cosuni}" /></td>
                <td align="center">
                   <a class="iconEdit" href='editaProducto.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.codPro}"/>'  >
                </td>
                <td align="center">
                   <a class="iconNull" href='listaProducto.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.codPro}"/>' onClick="javascript:return confirm('¿Está seguro que desea borrar?');" >
                </td>                
          </tr>           
            </c:forEach>
         </tbody>            
        </table>              
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">
        function nuevo(){
            location.replace("editaProducto.jsp");
        }
        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        }
    </script>
    </html>
</f:view>
