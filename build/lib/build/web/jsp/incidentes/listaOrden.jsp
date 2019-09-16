<%-- 
    Documento  : listaModulo
    Tipserv      : fw1war.mantenimiento.Modulo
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

<jsp:useBean id="tipserv"  scope="request" class= "fw1war.general.TipServ" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />

    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body class="incidente">        
        <center><h2> Tipserv</center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <center><input type="button" id="btn_nuevo"  name="btn_nuevo" value="NUEVO"  onclick='nuevo()' style="color: blue;" >
        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;"><br>
        <table id="my-table-sorter" class="tablesorter" border=0 cellspacing="2" style="width: 60%; font-size:24px;" > 
            <thead> 
                <tr  class='tabla_simple_cabecera' >
                    <th align="center" width="3%"  >&nbsp;</th>
                    <th  class="filter-select" align="center" width="25%"  >Servicio</th>
                    <th  class="filter-select" align="center" width="15%"  >Clase de servicio</th>
                    <th  align="center" width="5%">Editar</th>
              </tr>
            </thead> 
            <tbody> 
                <c:forEach var="row" items="${tipserv.tipservs}">
                <tr>
                    <td></td> 
                    <td ><c:out value="${row.descripcion}"/></td> 
                    <td ><c:out value="${row.claseId.descripcion}"/></td> 
                    <td align="center">
                        <a class="iconEdit" href='editaTipserv.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.tipServId}"/>'  >
                    </td>
                </tr>           
            </c:forEach>
            </tbody> 
        </table>              
    </body>
    <script type="text/javascript">
        function nuevo(){
            location.replace('editaTipserv.jsp' );
        }
        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        }
    </script>
</html>
