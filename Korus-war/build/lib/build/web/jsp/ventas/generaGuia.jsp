<%-- 
    Document   : generaGuia
    Created on : 17/10/2016, 06:46:09 PM
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<jsp:useBean id="calendario"  scope="request" class= "fw1war.general.Calendario" />
<% calendario.generaGuias(calendario.getPedido());%>
