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

<jsp:useBean id="ticket"  scope="request" class= "ticket.action.TicketAction" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />
<% ticket.cargaLista(request, response, session);%>

    <html>
    <head>
        <!-- choose a theme file -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/js/tablesorter-master/css/theme.blue.css">
        <!-- load jQuery and tablesorter scripts -->
        <script type="text/javascript" src="${pageContext.request.contextPath}/js/jquery/jquery-2.0.3.js"></script>
        <script type="text/javascript" src="${pageContext.request.contextPath}/js/tablesorter-master/js/jquery.tablesorter.js"></script>
        <!-- tablesorter widgets (optional) -->
        <script type="text/javascript" src="${pageContext.request.contextPath}/js/tablesorter-master/js/jquery.tablesorter.widgets.js"></script>
    </head>
    
    <body class="incidente">        
        <center><h2> Consultar Incidentes
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font>
        <input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
        &nbsp;&nbsp;<input type="button" id="btn_excel"  name="btn_excel" value="EXCEL" onclick='generate_excel("my-table-sorter")'  style="color: green;" ><br>
    <div id='tableWrap' style='height:100%;overflow-y:scroll;position:relative;'>
        <table id="my-table-sorter" class="tablesorter" border=0 cellspacing="2" style="width: 100%; font-size:24px;" > 
            <thead> 
                <tr class="GridviewScrollHeader">
                    <th align="center" width="3%"  >&nbsp;</th>
                    <th  class="filter-select" align="center" width="20%"  >Centro</th>
                    <th  class="filter-select" align="center" width="5%"  >Room</th>
                    <th  class="filter-select" align="center" width="8%"  >Floor</th>
                    <th data-sorter="shortDate" data-date-format="ddmmyyyy" align="center" width="8%"  >Registrado</th>
                    <th  data-sorter="shortDate" data-date-format="ddmmyyyy" align="center" width="8%"  >Autorizado</th>
                    <th  data-sorter="shortDate" data-date-format="ddmmyyyy" align="center" width="8%"  >Finalizado</th>
                    <th  data-sorter="shortDate" data-date-format="ddmmyyyy" align="center" width="8%"  >Ticket</th>
                    <th align="center" width="30%" >Descripción</th>
                    <th  class="filter-select" align="center" width="8%"  >Estado</th>
              </tr>
            </thead> 
            <tbody> 
                <c:forEach var="row" items="${ticket.todos}">
                <tr class="GridviewScrollItem"  >
                    <td></td> 
                    <td ><c:out value="${row.ptoVtaptoVtaId.centrocentroId.descripcion}"/></td> 
                    <td ><c:out value="${row.ptoVtaptoVtaId.roomroomId.descripcion}"/></td> 
                    <td ><c:out value="${row.ptoVtaptoVtaId.floorfloorId.descripcion}"/></td> 
                    <td><fmt:formatDate type = "date"  pattern="dd-MM-yyyy"  value="${row.fecreg}" />
                    <td><fmt:formatDate type = "date"  pattern="dd-MM-yyyy"  value="${row.fecaut}" />
                    <td><fmt:formatDate type = "date"  pattern="dd-MM-yyyy"  value="${row.fecFin}" />
                    <td ><a  href='editaConsultar.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.ticketId}" />'> TK-<c:out value="${row.ticketId}" /></td>                    
                    <td ><c:out value="${row.descripcion}"/></td> 
                    <td ><c:out value="${row.estadoestadoId.descripcion}"/></td> 
                </tr>           
            </c:forEach>
            </tbody> 
        </table>
    </div>    
    </body>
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
    $(document).ready(function() { 
        // Initialize tablesorter
        // ***********************         
        $("#my-table-sorter").tablesorter({
        theme: 'blue',   
        // hidden filter input/selects will resize the columns, so try to minimize the change
        widthFixed : true,
        // initialize zebra striping and filter widgets
        widgets: ["zebra", "numbering", "filter", "stickyHeaders"],
        ignoreCase: false,        
        widgetOptions: {
            stickyHeaders_attachTo: "#tableWrap",
            stickyHeaders_offset: 0,
            stickyHeaders_addResizeEvent: true,           
            filter_childRows : false,
            filter_childByColumn : false,
            filter_childWithSibs : true,
            filter_columnFilters : true,
            filter_columnAnyMatch: true,
            filter_cellFilter : '',
            filter_cssFilter : '', // or []
            filter_defaultFilter : {},
            filter_excludeFilter : {},
            filter_external : '',
            filter_filteredRow : 'filtered',
            filter_formatter : {},                  
            filter_functions : null,
            filter_hideEmpty : true,
            filter_hideFilters : false,
            filter_ignoreCase : true,
            filter_liveSearch : true,
            filter_onlyAvail : 'filter-onlyAvail',
            filter_placeholder : { search : '', select : '' },
            filter_reset : 'button.reset',
            filter_saveFilters : true,
            filter_searchDelay : 300,
            filter_searchFiltered: true,
            filter_selectSource  : null,
            filter_serversideFiltering : false,
            filter_startsWith : false,
            filter_useParsedData : false,
            filter_defaultAttrib : 'data-value',
            filter_selectSourceSeparator : '|'
        }
        })
        // assign the sortEnd event
        .bind('sortEnd', function() {            
                        $("#my-table-sorter tbody tr:visible").each(function(index){
                           $("td:first-child", $(this)).html(index+1);
                        });                    
        })
        .bind('filterEnd', function() {            
                        $("#my-table-sorter tbody tr:visible").each(function(index){
                           $("td:first-child", $(this)).html(index+1);
                        });                    
        });
        
    }); 
        
    </script>
</html>
