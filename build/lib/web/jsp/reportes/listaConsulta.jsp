<%-- 
    Documento  : listaModulo
    Clase      : fw1war.mantenimiento.Modulo
    Variable   : modulo
    Items      : modulos
    URL        : editaModulo.jsp
    Id         : moduloId
    Created on : 19/07/2013, 11:40:46 AM
    Author     : Mario 
<jsp:useBean id="ticket"    scope="request" class= "ticket.action.TicketAction" />
--%> 

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>

<jsp:useBean id="consulta"  scope="request" class= "fw1war.graficos.ConteoCasos" />

<% consulta.cargaConsulta(request, response, session);%>

    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body class="incidente">        
        <center><h2> Incidentes 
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
        <table id="my-table-sorter" class="tablesorter" border=0 cellspacing="2" style="width: 90%; font-size:24px;" > 
            <thead> 
                <tr  class='tabla_simple_cabecera' >
                    <th align="center" width="3%"  >&nbsp;</th>
                    <th  class="filter-select" align="center" width="15%"  >Centro</th>
                    <th  class="filter-select" align="center" width="5%"  >Room</th>
                    <th  class="filter-select" align="center" width="10%"  >Floor</th>
                    <th  class="filter-select" align="center" width="5%"  >Ticket</th>
                    <th  class="filter-select" align="center" width="15%"  >Categoria</th>
                    <th  class="filter-select" align="center" width="10%"  >Clase</th>
                    <th  class="filter-select" align="center" width="10%"  >Tipo</th>
                    <th  class="filter-select" align="center" width="10%"  >Estado</th>
                    <th align="center" width="15%"  >Fecha</th>
              </tr>
            </thead>
            <tbody> 
                <c:forEach var="row" items="${consulta.consulta}">
                <tr>
                    <td></td> 
                    <td ><c:out value="${row.ptoVtaptoVtaId.centrocentroId.descripcion}"/></td> 
                    <td ><c:out value="${row.ptoVtaptoVtaId.roomroomId.descripcion}"/></td> 
                    <td ><c:out value="${row.ptoVtaptoVtaId.floorfloorId.descripcion}"/></td> 
                    <td ><a href='consultaIncidente.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.getTicketId()}"/>' target='body'> K-<c:out value="${row.ticketId}"/></td> 
                    <td ><c:out value="${row.tipServtipServId.claseId.categoriaID.descripcion}"/></td> 
                    <td ><c:out value="${row.tipServtipServId.claseId.descripcion}"/></td> 
                    <td ><c:out value="${row.tipServtipServId.descripcion}"/></td> 
                    <td ><c:out value="${row.estadoestadoId.descripcion}"/></td> 
                    <td><fmt:formatDate type = "date"  pattern="E dd-MM-yyyy"  value="${row.fecreg}" />
                </tr>           
            </c:forEach>
            </tbody> 
        </table>  
            <br><center><input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color:red" /> 
                
    </body>
        <script type="text/javascript">
        function nuevo(){
            location.replace('editaIncidente.jsp' );
        }
        function cancelar(){
            window.history.go(-1);
        }
        function todos(){
            
            if(document.getElementById('reportados').checked) {
                   location.replace('listaPrograma.jsp?pod=1' );
            }else{
                   location.replace('listaPrograma.jsp?pod=2' );
            }
        }
        </script>
</html>
