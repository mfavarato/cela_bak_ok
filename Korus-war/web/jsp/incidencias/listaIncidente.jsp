<%-- 
    Documento  : listaModulo
    Clase      : fw1war.mantenimiento.Modulo
    Variable   : modulo
    Items      : modulos
    URL        : editaModulo.jsp
    Id         : moduloId
    Created on : 19/07/2013, 11:40:46 AM
    Author     : Mario 
                    <%=ticket.getListaRegistrar()%>
--%> 

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@ include file="/WEB-INF/jspf/sesion.jspf" %>

<jsp:useBean id="ticket"  scope="request" class= "ticket.action.TicketAction" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />
<jsp:useBean id="alias"  scope="request" class= "fw1war.general.TabDet" />
<jsp:useBean id="titulo"  scope="request" class= "fw1war.seguridad.Titulo" />
<% titulo.cargaTitulo(request, response, session);%>
<% ticket.cargaLista(request, response, session);%>

    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <style type="text/css">
            .rojo {color:#FF0000}
            .azul {color:#0066FF}
            .verde {color:#009900}
            .negro {color:#000}
        </style>
    </head>

        <center><h2>${titulo.titulo}</center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font>
        <center><input type="button" id="btn_nuevo"  name="btn_nuevo" value="NUEVO"  onclick='nuevo()' style="color: blue;" >
        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="SALIR" onclick='cancelar()' style="color: red;">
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
<%-- 
            <input class="search" type="search" data-column="all"> (Match any column)<br>
--%> 
            <select id="filtro" class="search" data-column="7">
                <option class="negro">Reportado</option>
                <option class="verde">Diagnosticado</option>
                <option class="azul">Atendido</option>
            </select>

          </form>
        </div>
        <div class="wrapper loading">
        <table id="my-table-sorter" class="tablesorter" border=0 cellspacing="1" style="width: 100%; font-size:24px;" > 
            <thead> 
                <tr  class='tabla_simple_cabecera' >
                    <th  class="filter-select" align="center" width="20%"  >${alias.getCodespe('place')}</th>
                    <th  class="filter-select" align="center" width="10%"  >${alias.getCodespe('room')}</th>
                    <th  class="filter-select" align="center" width="15%"  >${alias.getCodespe('floor')}</th>
                    <th  data-sorter="shortDate" data-date-format="ddmmyyyy" align="center" width="10%"  >Registro</th>
                    <th align="center" width="5%"  >Ticket</th>
                    <th align="center" width="20%" >Incidencia</th>
                    <th align="center" width="20%" >Observacion</th>
                    <th>filtro</th>

              </tr>
            </thead> 
            <tbody>
            <c:forEach var="row" items="${ticket.lista}">
                <tr class=${fn:length(ticket.getActividades(row[4]))>0?(row[7]==null ? 'diagnosticado':'atendido'):'reportado'}>
                    <td ><c:out value="${row[0]}"/></td> 
                    <td ><c:out value="${row[1]}"/></td> 
                    <td ><c:out value="${row[2]}"/></td> 
                    <td><fmt:formatDate type = "date"  pattern="dd-MM-yyyy"  value="${row[3]}" /></td>
                    <td ><a href='editaIncidente.jsp?titulo=<c:out value="${ticket.titulo}"/>&cod=<c:out value="${row[4]}" />' > ${row[4]}  </td>
                    <td style="${fn:length(ticket.getActividades(row[4]))>0?(row[7]==null ? 'color:#009900':'color:#0066FF'):''}" ><c:out value="${row[5]}"/></td> 
                    <td ><c:out value="${row[6]}"/></td> 
                    <td ><c:out value="${fn:length(ticket.getActividades(row[4]))>0?(row[7]==null ? 'Diagnosticado':'Atendido'):'Reportado'}"/></td> 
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
    $(document).ready(function() {
        $('td:nth-child(8),th:nth-child(8)').hide(); // oculta columna de filto x color
    });        
    // make demo search buttons work
    $('#filtro').on('change', function() {
        var $this = $(this),
          totalColumns = $table[0].config.columns,
          col = $this.data('column'), // zero-based index or "all"
          filter = [];

        // text to add to filter
        filter[ col === 'all' ? totalColumns : col ] = $this.text();
        $table.trigger('search', [ filter ]);
        return false;
    });

    function nuevo(){
            location.replace('editaIncidente.jsp?titulo=<c:out value="${ticket.titulo}"/>' );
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
