<%-- 
    Id         : clienteId
    Created on : 21/10/2013, 08:34:01 PM
    Author     : Mario 
                <td><c:out value="${row.moneda == 0 ? Soles : Dolares}"/></td>                 
<% proceso.procesoFiltro(request, response, session);%>         
--%> 

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<%@include file="/WEB-INF/jspf/sesion.jspf" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>


<f:view>
    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/jquery/jquery-2.0.3.js"></script> 
        <!-- tablesorter plugin -->
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/jquery2_4_8/jquery.tablesorter.js"></script>         
        <!-- tablesorter widget file - loaded after the plugin -->
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/jquery2_4_8/jquery.tablesorter.widgets.js"></script>                 
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/jquery2_4_8/myplugin.js"></script>                 
        <style> 
            .verde{background-color: white;} 
            .rojo{background-color: red;}           
            .tablesorter .tablesorter-filter {
                width: 100%;
            }          
        </style>                
        <script type="text/javascript" src="https://www.google.com/jsapi"></script>
        <script type="text/javascript">
          google.load("visualization", "1", {packages:["map"]});
          google.setOnLoadCallback(drawMap);
          function drawMap() {
                var data = google.visualization.arrayToDataTable([
                  ['Lat', 'Lon', 'Name'],
                  [-12.118608, -77.031443, 'RUNA Gestion especializada de RRHH']
                  //[-12.104218, -77.061670, 'Maria Luisa']
                ]);
                var map = new google.visualization.Map(document.getElementById('map_div'));
                map.draw(data, {
                    showTip: true,
                    zoomLevel: 17,
                    mapType: "normal"
                });
                setTimeout(function () {
                    map.draw(data, {
                        showTip: true,
                        zoomLevel: 17,
                        mapType: "normal"
                    });
                }, 500);
            }
        </script>
    </head>
    <body>
        <%@ include file="/WEB-INF/jspf/paginaCabecera.jspf" %>
        <%@ include file="/WEB-INF/jspf/paginaBarraMenu.jspf" %>
        <center><h2>Contactenos</h2>
        <table border="0"> 
            <tr><br>
            <td>
                <div id="map_div" style="width: 720px; height: 480px"></div>                
            <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;;&nbsp;&nbsp;
            <td align=CENTER ><br><br><br><br><br><br><br><br><br><br>
                <div>
                    <img src="./images/logoRuna1.png" width = "120" height="54">
                </div>
                 Gestion Especializada de Recursos Humanos <br><br>
                 Calle Coronel Inclan 135 Of. 702 <br><br>
                 Miraflores, Lima - Peru <br><br>
                 Tel : + (511) 415 1551
            </td>
         
  </body>
</html>