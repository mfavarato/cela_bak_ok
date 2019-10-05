<%@page contentType="text/html" import="fw1war.utiles.*" %><%@page pageEncoding="ISO-8859-1"%>
<jsp:useBean id="tablas" scope="request" class="fw1war.utiles.Tablas" />
<%
            response.setHeader("Cache-Control", "no-cache, post-check=0, pre-check=0");
            response.setHeader("Pragma", "no-cache");
            response.setHeader("Expires", "Thu, 01 Dec 1994 16:00:00 GMT");
%>
<%=tablas.getJsonContactos(Integer.parseInt(request.getParameter("centroId")), Integer.parseInt(request.getParameter("roomId")), Integer.parseInt(request.getParameter("floorId")))%>
