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
    <center><h2>${titulo.titulo}</h2>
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
          </form>
        </div>
            <table id="my-table-sorter" class="tablesorter" style="width: 100%" > 
              <thead>
                <tr  class='tabla_simple_cabecera' >
                    <th  class="filter-select" align="center"  >${alias.getCodespe('place')}</th>
                    <th  class="filter-select" align="center" >${alias.getCodespe('room')}</th>
                    <th  class="filter-select" align="center"  >${alias.getCodespe('floor')}</th>
                    <th  align="center" >Ticket</th>
                    <th  align="center"  >Registro</th>
                    <th  align="center"  >Atencion</th>
                    <th  align="center"  >Fin</th>
                    <th  class="filter-select" align="center" >Incidencia</th>
                    <th  class="filter-select" align="center"  >Tipo</th>
                    <th  class="filter-select" align="center"  >Comentario</th>
                    <th  class="filter-select" align="center"  >Actividad</th>
                    <th  class="filter-select" align="center"  >Usuario</th>
                    <th  class="filter-select" align="center"  >Estado</th>
                    <th  class="filter-select" align="center"  >Atendido</th>
                    <th  class="filter-select" align="center"  >Prioridad</th>
              </tr>
                </thead> 
                <tbody> 
                    <c:forEach var="row" items="${ticket.exportaXLS}">
                <tr>
                    <td ><c:out value="${row[0]}"/></td> 
                    <td ><c:out value="${row[1]}"/></td> 
                    <td ><c:out value="${row[2]}"/></td> 
                    <td ><c:out value="${row[3]}" /></td>
                    <td><fmt:formatDate type = "date"  pattern="dd-MM-yyyy"  value="${row[4]}" /></td>
                    <td><fmt:formatDate type = "date"  pattern="dd-MM-yyyy"  value="${row[5]}" /></td>
                    <td><fmt:formatDate type = "date"  pattern="dd-MM-yyyy"  value="${row[6]}" /></td>
                    <td ><c:out value="${row[7]}"/></td> 
                    <td ><c:out value="${row[8]}"/></td> 
                    <td ><c:out value="${row[9]}"/></td> 
                    <td ><c:out value="${row[10]}"/></td> 
                    <td ><c:out value="${row[11]}"/></td> 
                    <td ><c:out value="${row[12]}"/></td> 
                    <td ><c:out value="${row[13]}"/></td> 
                    <td ><c:out value="${row[14]}"/></td> 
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
            location.replace('editaIncidente.jsp' );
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
        //  window.open('data:application/vnd.ms-excel;base64,' + base64_encode(html));
        bytesBase64=base64_encode(html);
        mimeType='application/vnd.ms-excel';
        filename='incidentes.xls';
        window.saveFile(bytesBase64,mimeType,filename);           
        }
        ////
        window.saveFile = function (bytesBase64, mimeType, fileName) {            
        var fileUrl = "data:" + mimeType + ";base64," + bytesBase64;
        fetch(fileUrl)
            .then(response => response.blob())
            .then(blob => {
                var link = window.document.createElement("a");
                link.href = window.URL.createObjectURL(blob, { type: mimeType });
                link.download = fileName;
                document.body.appendChild(link);
                link.click();
                document.body.removeChild(link);
            });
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
