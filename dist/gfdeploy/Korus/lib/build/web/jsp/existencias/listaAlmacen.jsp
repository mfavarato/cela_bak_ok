<%-- 
    Documento  : listaAlmacen
    Created on : 19/07/2013, 11:40:46 AM
    Author     : Mario 
--%> 

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%@include file="/WEB-INF/jspf/sesion.jspf" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.existencias.Almacen" %>

<jsp:useBean id="almacen"  scope="request" class= "fw1war.existencias.Almacen" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />
<jsp:useBean id="tabdet"   scope="request" class= "fw1war.general.TabDet" />

<c:if test="${param.resultadoEditar=='1'}" >
    <c:set var="mensaje" value="El registro fue agregado." />
</c:if>
<c:if test="${param.resultadoEditar=='2'}" >
    <c:set var="mensaje" value="El registro fue modificado." />
</c:if>
<c:if test="${not empty param.cod}" >
    <% almacen.procesaBorrar(request, response, session);%>
</c:if>

<f:view>
    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    <body> 
        <center><h2>Almacén</h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center><br>
        <center><input type="button" id="btn_nuevo"  name="btn_nuevo" value="NUEVO"  onclick='nuevo()' style="color: blue;" >
        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;"></center><br>
        <center><table id="my-table-sorter" class="tablesorter" border=0 style="width: 60%" > 
         <thead> 
            <tr  class='tabla_simple_cabecera' >
                <th  align="center" width="5%" >&nbsp;</th>                
                <th align="center"  width="15%" >Codigo</th>
                <th align="center"  width="40%" >Descripción</th>                
                <th align="center" width="25%" >Dirección</th>
                <th align="center">&nbsp;</th>
            </tr>
         </thead>         
         <tbody> 
             <c:forEach var="row" items="${almacen.t_maealms}">
            <tr>
                <td></td>
                <td><c:out value="${row.abrAlm}"/></td> 
                <td><c:out value="${row.nomAlm}"/></td> 
                <td><c:out value="${row.direccion}"/></td> 
                <td><a href='editaAlmacen.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.codAlm}"/>'>Editar</a></td>
           </tr>           
            </c:forEach>
         </tbody>            
        </table>              
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">
        $(document).ready(function() { 
          $("#my-table-sorter").tablesorter({ sortList:[[0,0],[1,0]]}); 
        });         
        function nuevo(){
            location.replace("editaAlmacen.jsp");
        }
        function cancelar(){
            document.location.href='<c:out value="${pageContext.request.contextPath}" />/turn.jsp';
        }
    </script>
    </html>
</f:view>
