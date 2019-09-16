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

<%@include file="/WEB-INF/jspf/sesion.jspf" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>

<jsp:useBean id="ptovta"  scope="request" class= "fw1war.general.PtoVta" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />
<jsp:useBean id="alias"  scope="request" class= "fw1war.general.TabDet" />
<% ptovta.cargaEditar(request, response, session);%>


<c:if test="${param.resultadoEditar=='1'}" >
    <c:set var="mensaje" value="El registro fue agregado." />
</c:if>
<c:if test="${param.resultadoEditar=='2'}" >
    <c:set var="mensaje" value="El registro fue modificado." />
</c:if>
<c:if test="${not empty param.cod}" >
    <% ptovta.procesaBorrar(request, response, session);%>
</c:if>

<f:view>
    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <center><h2> Punto de Atención</center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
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
          </form>
        </div>
        <table id="my-table-sorter" class="tablesorter" border=0 cellspacing="2" style="font-size:24px;" > 
            <thead> 
                <tr  class='tabla_simple_cabecera' >
                    <th align="center"  width="15%"  >Descripción Corta</th>
                    <th  class="filter-select" align="center" width="25%"  >${alias.getCodespe('place')}</th>
                    <th  class="filter-select" align="center" width="10%"  >${alias.getCodespe('room')}</th>
                    <th  class="filter-select" align="center" width="10%"  >${alias.getCodespe('floor')}</th>
                    <th  class="filter-select" align="center" width="8%"  >Categoria</th>
                    <th  class="filter-select" align="center" width="8%"  >Contrato</th>
                    <th  class="filter-select" align="center" width="25%"  >Contacto</th>
                    <th width="5%">Editar</th>
                    <th width="5%">QR</th>
                    <th width="5%">Borrar</th>                
              </tr>
            </thead> 
            <tbody> 
                <c:forEach var="row" items="${ptovta.puntos}">
                <tr>
                    <td ><c:out value="${row.corta}"/></td> 
                    <td ><c:out value="${row.centrocentroId.descripcion}"/></td> 
                    <td ><c:out value="${row.roomroomId.descripcion}"/></td> 
                    <td ><c:out value="${row.floorfloorId.descripcion}"/></td> 
                    <td align="center" ><c:out value="${row.prioridad}"/></td> 
                    <td align="center" ><c:out value="${row.contrato}"/></td> 
                    <td ><c:out value="${row.contacto}"/></td> 
                    <td align="center">
                        <a class="iconEdit" href='editaPtoVta.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.ptoVtaId}"/>'  >
                    </td>
                    <td align="center">
                         <a  href='<c:out value="${menu_item.url}"/>'  target='body' >
                             <a class="iconQR" href='<c:out value="${ptovta.qr}"/><c:out value="${row.ptoVtaId}"/> ' >
                    </td>
                    <td align="center">
                        <a class="iconNull" href='listaPtoVta.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.ptoVtaId}"/>' onClick="javascript:return confirm('¿Está seguro que desea borrar?');" >
                    </td>                
                </tr>           
            </c:forEach>
            </tbody> 
        </table>              
    </body>
        <script type="text/javascript">
        function nuevo(){
            location.replace('editaPtoVta.jsp' );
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
</f:view>
