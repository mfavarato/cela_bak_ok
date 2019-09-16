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
<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>

<jsp:useBean id="clase"  scope="request" class= "fw1war.general.Clase" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />

    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
        <center><h2> Clasificacion de Incidencias</center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <center><input type="button" id="btn_nuevo"  name="btn_nuevo" value="NUEVO"  onclick='nuevo()' style="color: blue;" >
        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;"><br>
        <table id="my-table-sorter" class="tablesorter" border=0 cellspacing="2" style="width: 50%; font-size:24px;" > 
            <thead> 
                <tr  class='tabla_simple_cabecera' >
                    <th align="center" width="3%"  >&nbsp;</th>
                    <th  class="filter-select" align="center" width="25%"  >Clasificación</th>
                    <th  class="filter-select" align="center" width="5%"  >Tipo de Incidencia</th>
                    <th  align="center" width="5%">Editar</th>
              </tr>
            </thead> 
            <tbody> 
                <c:forEach var="row" items="${clase.clases}">
                <tr>
                    <td></td> 
                    <td ><c:out value="${row.descripcion}"/></td> 
                    <td ><c:out value="${row.categoriaID.descripcion}"/></td> 
                    <td align="center">
                        <a class="iconEdit" href='editaClase.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.claseId}"/>'  >
                    </td>
                </tr>           
            </c:forEach>
            </tbody> 
        </table>              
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
    <script type="text/javascript">
        function nuevo(){
            location.replace('editaClase.jsp' );
        }
        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        }
    </script>
</html>
