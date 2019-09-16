<%-- 
    Documento  : listaModulo
    Clase      : fw1war.mantenimiento.Modulo
    Variable   : modulo
    Items      : modulos
    Created on : 19/07/2013, 11:40:46 AM
    Author     : Mario 
--%> 


<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>

<jsp:useBean id="ticket"  scope="request" class= "ticket.action.TicketAction" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />
<% ticket.cargaLista(request, response, session);%>

    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body class="incidente">        
        <center><h2> Imprimir Orden de Trabajo</center>
        <center><h2>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font>
        <input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
        &nbsp;&nbsp;<input type="button" id="btn_excel"  name="btn_excel" value="EXCEL" onclick='generate_excel("my-table-sorter")'  style="color: green;" ><br>
        <table id="my-table-sorter" class="tablesorter" border=0 cellspacing="2" style="width: 100%; font-size:24px;" > 
            <thead> 
                <tr  class='tabla_simple_cabecera' >
                    <th align="center" width="3%"  >&nbsp;</th>
                    <th  class="filter-select" align="center" width="20%"  >Centro</th>
                    <th  class="filter-select" align="center" width="5%"  >Room</th>
                    <th  class="filter-select" align="center" width="8%"  >Floor</th>
                    <th   align="center" width="8%"  >Programado</th>
                    <th   align="center" width="8%"  >Autorizado</th>
                    <th align="center" width="5%"  >Ticket</th>
                    <th data-value="Autorizado"> Estado</th>
                    <th align="center" width="30%" >Descripción</th>
                    <th  class="filter-select" align="center" width="8%"  >Responsable</th>
                    <th width="5%">Imprimir</th>
              </tr>
            </thead> 
            <tbody> 
                <c:forEach var="row" items="${ticket.autorizados}">
                <tr>
                    <td></td> 
                    <td ><c:out value="${row.ptoVtaptoVtaId.centrocentroId.descripcion}"/></td> 
                    <td ><c:out value="${row.ptoVtaptoVtaId.roomroomId.descripcion}"/></td> 
                    <td ><c:out value="${row.ptoVtaptoVtaId.floorfloorId.descripcion}"/></td> 
                    <td><fmt:formatDate type = "date"  pattern="dd-MM-yyyy"  value="${row.fecprog}" />
                    <td><fmt:formatDate type = "date"  pattern="dd-MM-yyyy"  value="${row.fecaut}" />
                    <td >TK-<c:out value="${row.ticketId}"/></td>
                    <td ><c:out value="${row.estadoestadoId.descripcion}"/></td> 
                    <td ><c:out value="${row.descripcion}"/></td> 
                    <td ><c:out value="${ticket.getNombreUser(row.responsable)}"/></td> 
                    <td align="center">
                        <a class="iconEnd" href="${pageContext.request.contextPath}/JasperPdfOrden?fec=<fmt:formatDate type = "date"  pattern="yyyy-MM-dd"  value="${row.fecaut}" />&res=<c:out value='${row.responsable}'/>" >
                    </td>
                </tr>           
            </c:forEach>
            </tbody> 
        </table>              
    </body>
    
    <script type="text/javascript">
        function autorizados(){
                   location.replace('listaOrden.jsp?pod=1' );
        }
        function finalizados(){
                   location.replace('listaOrden.jsp?pod=2' );
        }
        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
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
