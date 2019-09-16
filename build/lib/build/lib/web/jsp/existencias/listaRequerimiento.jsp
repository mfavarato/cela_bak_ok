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
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<jsp:useBean id="ticket"  scope="request" class= "ticket.action.TicketAction" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />
<jsp:useBean id="pedido"  scope="request" class= "fw1war.existencias.Pedido" />
<% ticket.cargaLista(request, response, session);%>
<c:if test="${not empty param.btn_autorizar}">
    <% pedido.generaPedido(request, response, session);%>
</c:if>

    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body class="incidente">        
    <center><h2>Requerimiento de Materiales</h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font>
        <form action=""   method="post" onsubmit="return enviarFormulario();" >
        <input  type="submit" id="btn_autorizar"  name="btn_autorizar" value="ACEPTAR" style="color:red"  onclick="$('#loading').show(); $('#mensaje').hide();  "/>
        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color:blue" >
        <div id="loading" style="display:none"><center>
         &nbsp;&nbsp;<img src="../../images/enProceso.gif" height="40" width="40"  >
        </div>
        <table class='tabla_formulario' border=1 cellspacing="10" style="width: 50%; font-size:32px;" > 
            <thead> 
                <tr  class='tabla_simple_cabecera' >
                    <th align="center" width="25%"  >Place</th>
                    <th colspan=2 align="center" width="25%"  >Room</th>
                    <input type=checkbox onclick="selydestodos(this.form,this.checked);"> &nbsp;&nbsp; TODOS
                    
              </tr>
            </thead>
            <tbody> 
                <c:forEach var="row" items="${ticket.paraComprar}">
                <tr>
                    <td ><c:out value="${row[0]}"/></td> 
                    <td ><c:out value="${row[1]}"/></td> 
                    <td align="center" > <input type=checkbox id="<c:out value="${row[2]}"/>-<c:out value="${row[3]}"/>" name="<c:out value="${row[2]}"/>-<c:out value="${row[3]}"/>" align="center" >    
                </tr>           
            </c:forEach>
            </tbody> 
        </table>              
        </form>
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
        function selydestodos(form,activa)
        {
        for(i=0;i<form.elements.length;i++)
        if(form.elements[i].type=="checkbox")
        form.elements[i].checked=activa;
        }
        
        
        </script>
</html>
