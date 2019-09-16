<%-- 
    Documento  : listaMovAlm
    Clase      : fw1war.mantenimiento.MovAlm
    Variable   : movAlm
    Items      : movAlms
    URL        : editaMovAlm.jsp
    Id         : movAlmId
    Created on : 02/10/2013, 09:03:58 AM
    Author     : Mario 
--%> 

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%@include file="/WEB-INF/jspf/sesion.jspf" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.existencias.NotaAlmacen" %>

<jsp:useBean id="notadet"    scope="request" class= "fw1war.existencias.NotaAlmacen" />
<jsp:useBean id="mensaje" scope="request" class= "java.lang.String" />

<% notadet.cargaEditarDetalle(request, response, session) ;%>
<% notadet.procesaBorrarDetalle(request, response, session) ;%>

