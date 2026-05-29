<%-- 
    Documento  : listaModulo
    Clase      : fw1war.mantenimiento.Modulo
    Variable   : modulo
    Items      : modulos
    URL        : editaModulo.jsp
    Id         : moduloId
    Created on : 19/07/2013, 11:40:46 AM
    Author     : Mario 
<% ticket.cargaLista(request, response, session);%>
--%> 

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="/WEB-INF/jspf/sesion.jspf" %>
<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>

<jsp:useBean id="alias"  scope="request" class= "fw1war.general.TabDet" />
<jsp:useBean id="ticket"  scope="request" class= "ticket.action.TicketAction" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />
<jsp:useBean id="titulo"  scope="request" class= "fw1war.seguridad.Titulo" />
<% titulo.cargaTitulo(request, response, session);%>
<% ticket.cargaLista(request, response, session);%>

<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
        <center><h2>${titulo.titulo}</center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font>
        <input type="button" id="btn_cancelar"  name="btn_cancelar" value="SALIR" onclick='cancelar()' style="color: red;">
        &nbsp;&nbsp;<input type="button" id="btn_excel"  name="btn_excel" value="EXCEL" onclick='generate_excel("my-table-sorter")'  style="color: green;" >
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
             <button type="button" class="reset">Reset</button> <!-- targeted by the "filter_reset" option -->
          </form>
        </div>
        <div class="wrapper loading">
            <table id="my-table-sorter" class="tablesorter" style="width: 100%" > 
              <thead>
                <tr  class='tabla_simple_cabecera' >
                    <th  class="filter-select" align="center" width="15%"  >${alias.getCodespe('place')}</th>
                    <th  class="filter-select" align="center" width="10%"  >${alias.getCodespe('room')}</th>
                    <th  class="filter-select" align="center" width="15%"  >${alias.getCodespe('floor')}</th>
                    <th align="center" width="5%"  >Ticket</th>
                    <th  data-sorter="shortDate" data-date-format="ddmmyyyy" align="center" width="5%"  >Registro</th>
                    <th class="filter-select" align="center" width="20%" >Incidencia</th>
                    <th align="center" width="20%" >Observacion</th>
                    <th class="filter-select" align="center" width="10%" >Estado</th>
              </tr>
                </thead> 
                <tbody> 
                    <c:forEach var="row" items="${ticket.anular}">
                    <tr>
                    <td ><c:out value="${row[0]}"/></td> 
                    <td ><c:out value="${row[1]}"/></td> 
                    <td ><c:out value="${row[2]}"/></td> 
                    <td ><a href='editaAnular.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row[3]}" />' > ${row[3]}  </td>
                    <td><fmt:formatDate type = "date"  pattern="dd-MM-yyyy"  value="${row[6]}" /></td>
                    <td ><c:out value="${row[4]}"/></td> 
                    <td ><c:out value="${row[5]}"/></td> 
                    <td ><c:out value="${row[9]}"/></td> 
                    </tr>           
                    </c:forEach>
                </tbody> 
            </table>
        </div>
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
        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        }
        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        }
    </script>
</html>
