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
<jsp:useBean id="alias"  scope="request" class= "fw1war.general.TabDet" />
<jsp:useBean id="titulo"  scope="request" class= "fw1war.seguridad.Titulo" />
<% titulo.cargaTitulo(request, response, session);%>

<c:if test="${not empty param.btn_validar}">
    <% ticket.procesaValidar(request, response, session);%>
</c:if>

    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body class="incidente">        
    <center><h2>${titulo.titulo}</h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font>
        <form action=""   method="post" onsubmit="return enviarFormulario();" >
        <input  type="submit" id="btn_validar"  name="btn_validar" value="VALIDAR" style="color:red"  onclick="$('#loading').show(); $('#mensaje').hide();  "/>
        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="SALIR" onclick='cancelar()' style="color:blue" >
        &nbsp;&nbsp;<input type="button" id="btn_excel"  name="btn_excel" value="EXCEL" onclick='generate_excel("tabla_formulario")'  style="color: green;" >
        <table class='tabla_formulario' border=1 cellspacing="2" style="width: 90%; font-size:24px;" > 
            <thead> 
                <tr  class='tabla_simple_cabecera' >
                    <th  class="filter-select" align="center" width="10%"  >${alias.getCodespe('place')}</th>
                    <th  class="filter-select" align="center" width="5%"  >${alias.getCodespe('room')}</th>
                    <th  class="filter-select" align="center" width="10%"  >${alias.getCodespe('floor')}</th>
                    <th  data-sorter="shortDate" data-date-format="ddmmyyyy" align="center" width="8%"  >Registro</th>
                    <th align="center" width="6%"  >Ticket</th>
                    <th class="filter-select" align="center" width="12%" >${alias.getCodespe('categoria')}</th>
                    <th class="filter-select" align="center" width="12%" >${alias.getCodespe('incidencia')}</th>                    
                    <th align="center" width="6%"  >Validar</th>
              </tr>
            </thead>
            <tbody> 
                <c:forEach var="row" items="${ticket.lista}">
                <tr>
                    <td ><c:out value="${row[0]}"/></td> 
                    <td ><c:out value="${row[1]}"/></td> 
                    <td ><c:out value="${row[2]}"/></td> 
                    <td><fmt:formatDate type = "date"  pattern="dd-MM-yyyy"  value="${row[3]}" /></td>
                    <td ><a href='editaIncidente.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row[4]}" />' > ${row[4]}  </td>
                    <td ><c:out value="${row[5]}"/></td> 
                    <td ><c:out value="${row[6]}"/></td> 
                    <td align="center" > <input type=checkbox id="<c:out value="${row[4]}"/>" name="<c:out value="${row[4]}"/>" align="center" >    
                </tr>           
            </c:forEach>
            </tbody> 
        </table>              
        </form>
        <div id="loading" style="display:none"><center>
         &nbsp;&nbsp;<img src="../../images/enProceso.gif" height="40" width="40"  >
        </div>
    </body>
        <script type="text/javascript">
        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        }
        function todos(){
            if(document.getElementById('reportados').checked) {
                   location.replace('listaPrograma.jsp?pod=1' );
            }else{
                   location.replace('listaPrograma.jsp?pod=2' );
            }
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
