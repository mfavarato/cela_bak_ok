<%-- 
    Documento  : listaClaMov
    Clase      : fw1war.mantenimiento.ClaMov
    Variable   : claMov
    Items      : claMovs
    URL        : editaClaMov.jsp
    Id         : claMovId
    Created on : 21/10/2013, 08:34:01 PM
    Author     : Mario 
--%> 

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%@include file="/WEB-INF/jspf/sesion.jspf" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.general.ClaMov" %>

<jsp:useBean id="claMov"  scope="request" class= "fw1war.general.ClaMov" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />


<c:if test="${param.resultadoEditar=='1'}" >
    <c:set var="mensaje" value="El registro fue agregado." />
</c:if>
<c:if test="${param.resultadoEditar=='2'}" >
    <c:set var="mensaje" value="El registro fue modificado." />
</c:if>
<% claMov.cargaEditar(request, response, session);%>
<c:if test="${not empty param.cod}" >
    <% claMov.procesaBorrar(request, response, session);%>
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
        
        
        <center><h2>Tipo de Documento</h2></center>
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
        <table id="my-table-sorter" class="tablesorter" border=1 style="width: 60%" > 
         <thead> 
            <tr  class='tabla_simple_cabecera' >
                <th align="center">CODIGO</th>
                <th align="center">CLASE</th>
                <th align="center">TIPO</th>
                <th align="center">&nbsp;</th>
                <th align="center">&nbsp;</th>
            </tr>
         </thead> 
         <tbody>             
            <c:forEach var="row" items="${claMov.t_clamovs}">
            <tr>
                <td><c:out value="${row.claMov}"/></td>                 
                <td><c:out value="${row.nomClaMov}"/></td>                 
                <td><c:out value="${row.tipClaMov}"/></td>                 
                <td><a href='editaClaMov.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.claMov}"/>'>Editar</a></td>
                <td><a href='listaClaMov.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.claMov}"/>' onClick="javascript:return confirm('¿Está seguro que desea borrar?');">Borrar</a></td>                
            </tr>
            </c:forEach>
         </tbody>            
        </table>              
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">
        function nuevo(){
            location.replace("editaClaMov.jsp");
        }
        function cancelar(){
            location.replace('<c:out value="${pageContext.request.contextPath}" />/index.jsp');
        }
            
    </script>
    </html>
</f:view>
