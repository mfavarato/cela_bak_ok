<%-- 
    Documento  : listaGrupo
    Clase      : fw1war.mantenimiento.Grupo
    Variable   : grupo
    Items      : grupos
    URL        : editaGrupo.jsp
    Id         : grupoId
    Created on : 19/07/2013, 11:40:46 AM
    Author     : Mario 
--%> 

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>


<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.ventas.Pedido" %>

<jsp:useBean id="pedido"  scope="request" class= "fw1war.ventas.Pedido" />
<jsp:useBean id="producto"  scope="request" class= "fw1war.existencias.Producto" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />
<% pedido.cargaEditar(request, response, session);%>

<c:if test="${param.resultadoEditar=='1'}" >
    <c:set var="mensaje" value="El registro fue agregado." />
</c:if>
<c:if test="${param.resultadoEditar=='2'}" >
    <c:set var="mensaje" value="El registro fue modificado." />
</c:if>

<f:view>
    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    <body>        
        <center><h2>Pedidos</h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center><br>
        <center><input type="button" id="btn_nuevo"  name="btn_nuevo" value="NUEVO"  onclick='nuevo()' style="color: blue;" >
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
        <table id="my-table-sorter" class="tablesorter" border=0 style="width: 64%" > 
         <thead> 
            <tr  class='tabla_simple_cabecera' >
                <th align="center" width="5%" >&nbsp;</th>                                
                <th align="center">NºPedido</th>
                <th align="center">Pedido</th>
                <th align="center">Entrega</th>
                <th align="center" class="filter-select" >Usuario</th>
                <th align="center"  width="15%" class="filter-select" >Marca</th>
                <th align="center" class="filter-select" >Estado</th>
                <th align="center">&nbsp;</th>                
            </tr>
         </thead> 
         <tbody> 
             <c:forEach var="pedido" items="${pedido.todos}">
            <tr>
                <td></td>
                <td><c:out value="${pedido.idvtaPedido}"/></td> 
                <td><fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${pedido.fecped}"  pattern="dd-MM-yyyy" /></td> 
                <td><fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${pedido.fecent}"  pattern="dd-MM-yyyy" /></td> 
                <td><c:out value="${pedido.ref1}"/></td> 
                <td><c:out value="${pedido.idmarca.descripcion}"/></td> 
                <td><c:out value="${pedido.ref3}"/></td> 
                <td><a href='editaPedido.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${pedido.idvtaPedido}"/>&usuarioID=${param.usuarioID}'>Editar</a></td>
           </tr>           
            </c:forEach>
         </tbody>            
        </table>              
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">
        function nuevo(){
            location.replace('editaPedido.jsp?usuarioID=<c:out value="${param.usuarioID}" />');
        }
        function cancelar(){
            document.location.href='<c:out value="${pageContext.request.contextPath}" />/turn.jsp';
        }
    </script>
    </html>
</f:view>
