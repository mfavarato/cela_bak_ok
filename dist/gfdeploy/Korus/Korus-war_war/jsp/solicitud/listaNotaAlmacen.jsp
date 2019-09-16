<%-- 
    Documento  : listaMovAlm
    Clase      : fw1war.mantenimiento.MovAlm
    Variable   : movAlm
    Items      : movAlms
    URL        : editaMovAlm.jsp
    Id         : movAlmId
    Created on : 02/10/2013, 09:03:58 AM
    Author     : Mario 
--%> 

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%@include file="/WEB-INF/jspf/sesion.jspf" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.existencias.NotaAlmacen" %>

<jsp:useBean id="nota"    scope="request" class= "fw1war.existencias.NotaAlmacen" />
<jsp:useBean id="mensaje" scope="request" class= "java.lang.String" />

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
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/jquery/jquery-2.0.3.js"></script> 
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/jquery/jquery.tablesorter.js"></script>         
        <script type="text/javascript">
        $(document).ready(function() { 
          $("#my-table-sorter").tablesorter({ sortList:[[0,0],[1,0]]}); 
        }); 
        </script>
    </head>
    <body>  
        <%@ include file="/WEB-INF/jspf/paginaCabecera.jspf" %>
        <%@ include file="/WEB-INF/jspf/paginaBarraMenu.jspf" %>
        
        <center><h2>Movimiento de Almacén </h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center><br>
        <center><input type="button" id="btn_nuevo"  name="btn_nuevo" value="NUEVO"  onclick='nuevo()' style="color: blue;" >
        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;"></center><br>
        <center><table id="my-table-sorter" class="tablesorter" border=1 style="width: 80%" > 
         <thead> 
            <tr  class='tabla_simple_cabecera' >
                <th align="center">Clase </th>
                <th align="center">Numero</th>
                <th align="center">Almacen</th>
                <th align="center">Tipo </th>
                <th align="center">Fecha</th>
            </tr>
         </thead> 
         <tbody> 
            <c:forEach var="row" items="${nota.notas}">
            <tr>
                <td><c:out value="${nota.getNombreClase(row.t_NOTCABPK.claMov)}"/></td> 
                <td><c:out value="${row.t_NOTCABPK.numMov}"/></td> 
                <td><c:out value="${nota.getNombreAlmacen(row.t_NOTCABPK.codAlm)}"/></td>                 
                <td><c:out value="${row.tipMov.nomTipMov}"/></td> 
                <td><fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${row.fecDoc}" pattern="dd-MM-yyyy"/></td>
                <td><a href='editaNotaAlmacen.jsp?num=<c:out value="${row.t_NOTCABPK.numMov}"/>&alm=<c:out value="${row.t_NOTCABPK.codAlm }"/>&cla=<c:out value="${row.t_NOTCABPK.claMov}"/> '>Editar</a></td>           
            </tr>
            </c:forEach>
        </tbody>                        
        </table>              
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">
        function nuevo(){
            location.replace("editaNotaAlmacen.jsp");
        }
        function cancelar(){
            location.replace('<c:out value="${pageContext.request.contextPath}" />/index.jsp');
        }            
    </script>
    </html>
</f:view>
