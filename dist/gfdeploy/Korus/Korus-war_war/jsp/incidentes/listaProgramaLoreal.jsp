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
<%@include file="/WEB-INF/jspf/sesion.jspf" %>

<jsp:useBean id="ticket"  scope="request" class= "ticket.action.TicketAction" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />

<% ticket.cargaLista(request, response, session);%>

    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
   
        <center><h2>
        <font style="font-size:12px; font-weight: bold"  color=#5D92B1 >Programar Atención de Incidentes</center>
        <center><h2>
        Todos <input type="radio"  id="chk2"  name="chk" onclick='todos()'  ${param.pod=='4'? 'checked':''}   style="width: 10%;height: 1em;"  />
        Finalizados <input type="radio" id="chk1"  name="chk" onclick='finalizados()'  style="width: 10%;height: 1em;" /> 
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <center><input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
        &nbsp;&nbsp;<input type="button" id="btn_excel"  name="btn_excel" value="EXCEL" onclick='generate_excel("my-table-sorter")'  style="color: green;" ><br>
    <div id='tableWrap' style='height:100%;overflow-y:scroll;position:relative;'>
        <table id="my-table-sorter" class="tablesorter" border=0 cellspacing="1" style="width: 100%; font-size:24px;" > 
            <thead> 
                <tr class="sticky">
                    <th align="center" width="3%"  >&nbsp;</th>
                    <th  class="filter-select" align="center" width="10%"  >Place</th>
                    <th  class="filter-select" align="center" width="5%"  >Room</th>
                    <th  class="filter-select" align="center" width="10%"  >Brand</th>
                    <th  data-sorter="shortDate" data-date-format="ddmmyyyy" align="center" width="10%"  >Registrado</th>
                    <th  data-sorter="shortDate" data-date-format="ddmmyyyy" align="center" width="10%"  >Finalizado</th>
                    <th  align="center" width="8%"  >Ticket</th>
                    <th  class="filter-select" align="center" width="12%"  >Categoría</th>
                    <th  class="filter-select" align="center" width="12%" >Clase</th>
                    <th  align="center" width="20%"  >Descripción</th>
                    <th  class="filter-select" align="center" width="8%"  >Estado</th>
                    <th  class="filter-select" align="center" width="10%"  >User</th>
              </tr>
            </thead>
            <tbody> 
                <%=ticket.getListaProgramarLoreal(request, response, session)%>
                <%-- 
                <c:forEach var="row" items="${ticket.todos}">
                <tr>
                    <td></td> 
                    <td ><c:out value="${row.ptoVtaptoVtaId.centrocentroId.descripcion}"/></td> 
                    <td ><c:out value="${row.ptoVtaptoVtaId.roomroomId.descripcion}"/></td> 
                    <td ><c:out value="${row.ptoVtaptoVtaId.floorfloorId.descripcion}"/></td> 
                    <td><fmt:formatDate type = "date"  pattern="dd-MM-yyyy"  value="${row.fecreg}" /></td>
                    <td ><a  href='editaPrograma.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.ticketId}" />'> TK-<c:out value="${row.ticketId}" /></td>                    
                    <td ><c:out value="${ticket.getNombreCategoria(row.categoriaId)}"/></td> 
                    <td ><c:out value="${ticket.getNombreClase(row.clase)}"/></td> 
                    <td ><c:out value="${row.descripcion}"/></td> programar
                    <td ><c:out value="${row.estadoestadoId.descripcion}"/></td> 
                    <td ><c:out value="${row.userId}"/></td>
                </tr>           
                </c:forEach>
                --%> 
            </tbody> 
        </table>
    </div>
        <script type="text/javascript">
        function nuevo(){
            location.replace('editaIncidente.jsp' );
        }
        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        }
        function reportados(){
                   location.replace('listaProgramaLoreal.jsp?pod=1' ); // reportados
        }
        function todos(){
                   location.replace('listaProgramaLoreal.jsp?pod=4' ); // todos
        }
        function finalizados(){
                   location.replace('listaProgramaLoreal.jsp?pod=6' ); //finalizasdos
        }
        function vip(){
                   location.replace('listaPrograma.jsp?pod=3' ); // solo vip
        }
        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        }
        function generate_excel(tableid) {
          var table= document.getElementById(tableid);
          var html = table.outerHTML;
          window.open('data:application/vnd.ms-excel;base64,' + base64_encode(html));
        }

        function base64_encode (data) {
          var b64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/=";
          var o1, o2, o3, h1, h2, h3, h4, bits, i = 0,
            ac = 0,
            enc = "",
            tmp_arr = [];

          if (!data) {
            return data;
          }

          do { // pack three octets into four hexets
            o1 = data.charCodeAt(i++);
            o2 = data.charCodeAt(i++);
            o3 = data.charCodeAt(i++);

            bits = o1 << 16 | o2 << 8 | o3;

            h1 = bits >> 18 & 0x3f;
            h2 = bits >> 12 & 0x3f;
            h3 = bits >> 6 & 0x3f;
            h4 = bits & 0x3f;

            // use hexets to index into b64, and append result to encoded string
            tmp_arr[ac++] = b64.charAt(h1) + b64.charAt(h2) + b64.charAt(h3) + b64.charAt(h4);
          } while (i < data.length);

          enc = tmp_arr.join('');

          var r = data.length % 3;

          return (r ? enc.slice(0, r - 3) : enc) + '==='.slice(r || 3);
        }        
        
        </script>
</html>
