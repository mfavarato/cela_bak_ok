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

<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />
<jsp:useBean id="guia"  scope="request" class= "fw1war.existencias.NotaDetalle" />

<f:view>
    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    <body>
        <center><h2>Guias de Remision </h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center><br>
        <center><input type="button" id="btn_nuevo"  name="btn_nuevo" value="EXCEL" onclick='generate_excel("my-table-sorter")'  style="color: green;" >
        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;"></center><br>
        <center><table   class='tabla_formulario' border=1 cellspacing="2" style="width: 90%" > 
            <thead> 
                <tr  class='tabla_simple_cabecera' >
                <th align="center" width="3%"  >&nbsp;</th>
                <th  class="filter-select" align="center" width="15%" >PoS</th>
                <th  class="filter-select" align="center" width="3%"  >N° Pedido</th>
                <th align="center" width="3%"  >N° Guia</th>
                <th align="center" width="10%" >Fecha</th>
                <th  class="filter-select" align="center">Producto</th>
                <th align="center" width="5%" >Cant. Pedida</th>                
                <th align="center" width="5%" >Cant. Atend.</th>
                <th align="center" width="5%" >Costo</th>
            </tr>
         </thead>         
         <tbody> 
             <c:forEach var="row" items="${guia.movimientos}">
            <tr>
                <td></td> 
                <td><c:out value="${row.tNotcab.ptovtaId.corta}"/></td> 
                <td><c:out value="${row.tNotcab.numPed}"/></td> 
                <td><c:out value="${row.t_NOTDETPK.numMov}"/></td>
                <td><fmt:formatDate type = "date"  pattern="dd-MM-yyyy"  value="${row.tNotcab.fecDoc}" />
                <td><c:out value="${row.tMaepro.nomPro}"/></td>
                <td align="right" ><c:out value="${row.canEnt}"/></td>
                <td align="right" ><c:out value="${row.canEntCons}"/></td>
                <td align="right" ><c:out value="${row.cosUni}"/></td>
                
                
           </tr>           
            </c:forEach>
         </tbody>            
        </table>              
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">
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
        function nuevo(){
            location.replace("editaProducto.jsp");
        }
        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        }
    </script>
    </html>
</f:view>
