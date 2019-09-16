
<%-- 
    Created on : 19/07/2013, 11:40:46 AM
    Author     : Mario 
    <% calendario.generaGuias(request.getParameter("pedido"),request.getParameter("marca"));%>
    <table border="0"  align="center" >

--%> 

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>


<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.general.Calendario" %>
<jsp:useBean id="calendario"  scope="request" class= "fw1war.general.Calendario" />
<jsp:useBean id="periodo"  scope="request" class= "fw1war.general.Periodo" />
<jsp:useBean id="tabdet" scope="request" class= "fw1war.general.TabDet" />

<% calendario.cargaEditar(request, response, session);%>
<c:if test="${not empty param.btn_aceptar}">
    <% calendario.procesaEditar(request, response, session);%>
</c:if>
<c:if test="${not empty param.btn_excel}">
    <% calendario.procesaExcel(request, response, session);%>
</c:if>
    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <style type="text/css">
        div {
          margin-left:25em;
          overflow-x:scroll;  
          margin-right:5em;
         
            }
        .headcol {
          position:absolute;
                width:21em;
                left:2;
            color: #ffffff;
            font-family:Arial,Helvetica,sans-serif;
            font-size:14px;
            font-weight:normal;
            }
        table {
          width: 100%;  
          border-collapse: collapse;
          border: 1px solid black;
            margin: auto           
        }

        table td {
          border: 0px solid black;
          padding: 2px;
        }
        </style>
        
    </head>
    <body >
        <center><h2>Cuadro de Necesidades </h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>  
        <form action=""  id="calendario" name="calendario" method="post" onsubmit="return startLoading();" >
        <div>
        <table border="1" >            
            <tr>
<%-- 
                <td bgcolor="#C2C2C2" >
                    <%=calendario.getCalendario()%>
                </td>
--%> 
                    <%=calendario.getCalendario()%>
            </tr>
        </table>
    </div>
    <center><input type="submit" id="btn_aceptar"  name="btn_aceptar" value="ACEPTAR" style="color: blue;" >
    &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
        <script type="text/javascript" src="http://code.jquery.com/jquery-1.7.1.min.js"></script>
          <script type="text/javascript">
            $(document).ready(function () {
              $('input').keyup(function (e) {
                if (e.which == 39) { // right arrow
                  $(this).closest('td').next().find('input').focus();

                } else if (e.which == 37) { // left arrow
                  $(this).closest('td').prev().find('input').focus();

                } else if (e.which == 40) { // down arrow
                  $(this).closest('tr').next().find('td:eq(' + $(this).closest('td').index() + ')').find('input').focus();

                } else if (e.which == 38) { // up arrow
                  $(this).closest('tr').prev().find('td:eq(' + $(this).closest('td').index() + ')').find('input').focus();
                }
              });

            // un-comment to display key code
            // $("input").keydown(function (e) {
            //   console.log(e.which);
            // });
            });
          </script>    
    </body>
    
    <script type="text/javascript">
        var submitFormCount = 0;
        var start = document.getElementById('start');
        start.focus();
        start.style.backgroundColor = 'green';
        start.style.color = 'white';

        function dotheneedful(sibling) {
          if (sibling != null) {
            start.focus();
            start.style.backgroundColor = '';
            start.style.color = '';
            sibling.focus();
            sibling.style.backgroundColor = 'green';
            sibling.style.color = 'white';
            start = sibling;
          }
        }

        document.onkeydown = checkKey;

        function checkKey(e) {
          e = e || window.event;
          if (e.keyCode == '38') {
            // up arrow
            var idx = start.cellIndex;
            var nextrow = start.parentElement.previousElementSibling;
            if (nextrow != null) {
              var sibling = nextrow.cells[idx];
              dotheneedful(sibling);
            }
          } else if (e.keyCode == '40') {
            // down arrow
            var idx = start.cellIndex;
            var nextrow = start.parentElement.nextElementSibling;
            if (nextrow != null) {
              var sibling = nextrow.cells[idx];
              dotheneedful(sibling);
            }
          } else if (e.keyCode == '37') {
            // left arrow
            var sibling = start.previousElementSibling;
            dotheneedful(sibling);
          } else if (e.keyCode == '39') {
            // right arrow
            var sibling = start.nextElementSibling;
            dotheneedful(sibling);
          }
        }
        
        function enCarga(){
        }
        function cancelar(){
            location.replace("listaPedido.jsp");
        }
        function enviarFormulario(){
            if (submitFormCount != 0) {
                alert('La transacción ya fue enviada espere por favor.');
                return false;
            }
            submitFormCount=submitFormCount+1;
            return true;
        }
        function startLoading() {
          //Show the spinner
          document.getElementById('loading').style.display = "";
        }

        function stopLoading() {
          document.getElementById('loading').style.display = "none";
        }                
    </script>    

    </html>
