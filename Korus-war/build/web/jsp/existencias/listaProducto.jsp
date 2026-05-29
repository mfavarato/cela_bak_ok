<%-- 
    Documento  : listaProducto
    Clase      : fw1war.existencias.Producto
    Variable   : producto
    Items      : productos
    URL        : editaProducto.jsp
    Id         : productoId
    Created on : 17/12/2013, 11:02:21 PM
    Author     : Administrador
--%> 

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%@include file="/WEB-INF/jspf/sesion.jspf" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.existencias.Producto" %>

<jsp:useBean id="producto"  scope="request" class= "fw1war.existencias.Producto" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />


<c:if test="${param.resultadoEditar=='1'}" >
    <c:set var="mensaje" value="El registro fue agregado." />
</c:if>
<c:if test="${param.resultadoEditar=='2'}" >
    <c:set var="mensaje" value="El registro fue modificado." />
</c:if>
<c:if test="${not empty param.cod}" >
    <% producto.procesaBorrar(request, response, session);%>
</c:if>
<f:view>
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
        <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/1.3.2/jspdf.min.js"></script>
        <script>
           function demoFromHTML() {
               var pdf = new jsPDF('p', 'pt', 'a4');
               source = $('#content')[0];
               specialElementHandlers = {
                   // element with id of "bypass" - jQuery style selector
                   '#bypassme': function (element, renderer) {
                       // true = "handled elsewhere, bypass text extraction"
                       return true
                   }
               };
               margins = {
                   top: 80,
                   bottom: 60,
                   left: 5,
                   width: 600
               };
               // all coords and widths are in jsPDF instance's declared units
               // 'inches' in this case
               pdf.fromHTML(
                   source, // HTML string or DOM elem ref.
                   margins.left, // x coord
                   margins.top, { // y coord
                       'width': margins.width, // max width of content on PDF
                       'elementHandlers': specialElementHandlers
                   },

                   function (dispose) {
                       pdf.save('descarga.pdf');
                   }, margins
               );
           }
        </script>        
    </head>
    <body>
        <center><h2>Materiales </h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center><br>
        <center><input type="button" id="btn_nuevo"  name="btn_nuevo" value="NUEVO"  onclick='nuevo()' style="color: blue;" >
        &nbsp;&nbsp;<input type="button" id="btn_excel"  name="btn_excel" value="EXCEL" onclick='generate_excel("my-table-sorter")'  style="color: green;" >
        &nbsp;&nbsp;<input type="button" id="btn_pdf"  name="btn_pdf" value="PDF" onclick='javascript:demoFromHTML();'  style="color: green;" >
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
        <center>
        <div id="content">
            <table id="my-table-sorter" class="tablesorter" border=0 style="width: 80%" > 
            <thead> 
                <tr  class='tabla_simple_cabecera' >
                <th align="center">Codigo</th>
                <th  width="40%" align="center">Descripción</th>
                <th  width="10%"  align="center">Precio Mercado Inc.IGV</th>                
                <th  width="10%"  align="center">Precio Lista</th>                
                <th  width="5%"  align="center">Afecto IGV</th>                
                    <th width="5%">Editar</th>
                    <th width="5%">Borrar</th>                
            </tr>
            </thead>         
            <tbody> 
             <c:forEach var="row" items="${producto.t_maepros}">
            <tr>
                <td><c:out value="${row.codPro}"/></td> 
                <td><c:out value="${row.nomPro}"/></td> 
                <td align="right" ><fmt:formatNumber type="number"  pattern="#,##0.00"  maxIntegerDigits="4" value="${row.cosuni}" /></td>
                <td align="right" ><fmt:formatNumber type="number"  pattern="#,##0.00"  maxIntegerDigits="4" value="${row.preciario}" /></td>
                <td align="center">${row.afectoIGV}</td> 
                <td align="center">
                   <a class="iconEdit" href='editaProducto.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.codPro}"/>'  >
                </td>
                <td align="center">
                   <a class="iconNull" href='listaProducto.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.codPro}"/>' onClick="javascript:return confirm('¿Está seguro que desea borrar?');" >
                </td>                
            </tr>           
            </c:forEach>
            </tbody>            
            </table>
        </div>

        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">
        function nuevo(){
            location.replace("editaProducto.jsp");
        }
        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        }
        function generate_excel(tableid) {
          var table= document.getElementById(tableid);
          var html = table.outerHTML;
          
          data:application/pdf;base64,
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
</f:view>
