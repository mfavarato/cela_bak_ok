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

<c:if test="${param.resultadoEditar=='1'}" >
    <c:set var="mensaje" value="El registro fue agregado." />
</c:if>
<c:if test="${param.resultadoEditar=='2'}" >
    <c:set var="mensaje" value="El registro fue modificado." />
</c:if>
<c:if test="${not empty param.cod}" >
    <% pedido.procesaBorrar(request, response, session);%>
</c:if>

<f:view>
    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/jquery/jquery-2.0.3.js"></script> 
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/jquery/jquery.tablesorter.js"></script>         
    </head>
    <body>
        <%@ include file="/WEB-INF/jspf/paginaCabecera.jspf" %>
        
        <center><h2>Pedidos</h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center><br>
        <center><input type="button" id="btn_nuevo"  name="btn_nuevo" value="NUEVO"  onclick='nuevo()' style="color: blue;" >
        <input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;"></center><br>

        <center><table id="my-table-sorter" class="tablesorter" border=1 style="width: 75%" > 
         <thead> 
            <tr  class='tabla_simple_cabecera' >
                <th align="center">NºPedido</th>
                <th align="center">Fecha</th>
                <th align="center">Producto</th>
                <th align="center">Cantidad</th>
                <th align="center">Unidad</th>
                <th align="center">Usuario</th>
                <th align="center">Estado</th>
                <th align="center">&nbsp;</th>                
                <th align="center">&nbsp;</th>                
            </tr>
         </thead> 
         <tbody> 
             <c:forEach var="pedido" items="${pedido.t_VTAPEDIDOs}">
            <tr>
                <td><c:out value="${pedido.idvtaPedido}"/></td> 
                <td><fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${pedido.fecped}"  pattern="dd-MM-yyyy" /></td> 
                <td><c:out value="${pedido.idproducto.codPro}"/>-<c:out value="${pedido.idproducto.nomPro}"/></td> 
                <td><c:out value="${pedido.cantidad}"/></td> 
                <td><c:out value="${pedido.idproducto.unidmed}"/></td> 
                <td><c:out value="${pedido.ref1}"/></td> 
                <td><c:out value="${pedido.estado}"/></td> 
                <td><a href='editaPedido.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${pedido.idvtaPedido}"/>'>Editar</a></td>
                <td><a href='listaPedido.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${pedido.idvtaPedido}"/>' onClick="javascript:return confirm('¿Está seguro que desea borrar?');">Borrar</a></td>
           </tr>           
            </c:forEach>
         </tbody>            
        </table>              
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">
        function nuevo(){
            location.replace("editaPedido.jsp");
        }
        function cancelar(){
            document.location.href='<c:out value="${pageContext.request.contextPath}" />/index.jsp';
        }
    </script>
    </html>
</f:view>
