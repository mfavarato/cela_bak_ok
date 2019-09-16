<%-- 
    Documento  : listaModulo
    Clase      : fw1war.mantenimiento.Modulo
    Variable   : modulo
    Items      : modulos
    URL        : editaModulo.jsp
    Id         : moduloId
    Created on : 19/07/2013, 11:40:46 AM
    Author     : Mario 
--%> 

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%@include file="/WEB-INF/jspf/sesion.jspf" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.mantenimiento.Modulo" %>

<jsp:useBean id="modulo"  scope="request" class= "fw1war.mantenimiento.Modulo" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />
 

<c:if test="${param.resultadoEditar=='1'}" >
    <c:set var="mensaje" value="El registro fue agregado." />
</c:if>
<c:if test="${param.resultadoEditar=='2'}" >
    <c:set var="mensaje" value="El registro fue modificado." />
</c:if>
<c:if test="${not empty param.cod}" >
    <% modulo.procesaBorrar(request, response, session);%>
</c:if>

<f:view>
    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    <body>        
        <center><h2>Modulos </h2></center>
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
        <table id="my-table-sorter" class="tablesorter" border=0 style="width: 60%" > 
         <thead> 
            <tr  class='tabla_simple_cabecera' >
                <th align="center">Módulo</th>
                <th align="center">Secuencia</th>                
                <th width="5%">Editar</th>
                <th width="5%">Borrar</th>                
            </tr>
         </thead> 
         <tbody> 
             <c:forEach var="modulo" items="${modulo.modulos}">
            <tr>
                <td><c:out value="${modulo.descripcion}"/></td> 
                <td><c:out value="${modulo.secuencia}"/></td>
                <td align="center">
                    <a class="iconEdit" href='editaModulo.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${modulo.moduloId}"/>'  >
                </td>
                <td align="center">
                    <a class="iconNull" href='listaModulo.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${modulo.moduloId}"/>' onClick="javascript:return confirm('¿Está seguro que desea borrar?');" >
                </td>                
           </tr>           
            </c:forEach>
         </tbody>            
        </table>              
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">
        function nuevo(){
            location.replace("editaModulo.jsp");
        }
        function cancelar(){
            location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        }
    </script>
    </html>
</f:view>
