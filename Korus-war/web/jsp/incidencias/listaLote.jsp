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
<%@ include file="/WEB-INF/jspf/sesion.jspf" %>

<jsp:useBean id="lote"  scope="request" class= "fw1war.general.Lote" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />
<jsp:useBean id="titulo"  scope="request" class= "fw1war.seguridad.Titulo" />
<% titulo.cargaTitulo(request, response, session);%>

    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
        <center><h2> ${titulo.titulo}</center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <center><input type="button" id="btn_nuevo"  name="btn_nuevo" value="NUEVO"  onclick='nuevo()' style="color: blue;" >
        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="SALIR" onclick='cancelar()' style="color: red;"><br>
        <table id="my-table-sorter" class="tablesorter" border=0 cellspacing="2" style="width: 50%; font-size:24px;" > 
            <thead> 
                <tr  class='tabla_simple_cabecera' >
                    <th align="center" width="3%"  >Lote</th>
                    <th align="center" width="15%"  >Descripcion</th>
                    <th  data-sorter="shortDate" data-date-format="ddmmyyyy" align="center" width="8%"  >Registro</th>
                    <th  align="center" width="15%">Estado</th>
                    <th  align="center" width="5%">Editar</th>
              </tr>
            </thead> 
            <tbody> 
                <c:forEach var="row" items="${lote.lotecabs}">
                <tr>
                    <td></td> 
                    <td ><c:out value="${row.descripcion}"/></td> 
                    <td ><c:out value="${row.estado}"/></td> 
                    <td align="center">
                        <a class="iconEdit" href='editaCategoria.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.categoriaId}"/>'  >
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
            location.replace('editaLote.jsp' );
        }
        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        }
    </script>
</html>
