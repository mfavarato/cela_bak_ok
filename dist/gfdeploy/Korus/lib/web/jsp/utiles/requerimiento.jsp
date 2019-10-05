<%@page contentType="text/html" import="fw1war.utiles.*" %><%@page pageEncoding="ISO-8859-1"%>
<jsp:useBean id="req" scope="request" class="fw1war.mantenimiento.JasperPdfRequerimiento" />
<%
            response.setHeader("Cache-Control", "no-cache, post-check=0, pre-check=0");
            response.setHeader("Pragma", "no-cache");
            response.setHeader("Expires", "Thu, 01 Dec 1994 16:00:00 GMT");
%>
<%req.getJsonClases(Integer.parseInt(request.getParameter("categoriaId")))%>
