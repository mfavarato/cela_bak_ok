<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 

<%@page language="java" session="true" %>
<%@page pageEncoding="ISO-8859-1" contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.seguridad.Login" %>
<%@include file="/WEB-INF/jspf/sesion_android.jspf" %>

<jsp:useBean id="login" scope="session" class="fw1war.seguridad.Login" />
<jsp:useBean id="centro"  scope="request" class="fw1war.general.Centro" />
<jsp:useBean id="ptovta"  scope="request" class="fw1war.general.PtoVta" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />

<c:choose>
    <c:when test="${not empty param.cmb_floor}">
        <% login.ubicacion(request, response, session);%>
    </c:when>
    <c:otherwise>
        <c:if test="${param.msg=='1'}" >
            <c:set var="mensaje" value="Su sesión ha caducado." />
        </c:if>
    </c:otherwise>
</c:choose>
<html>
     <head>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <style type="text/css">
        select  {
            font-size: 42pt;
            outline: 0;
            overflow: hidden;
            height: 80px;
            background: #0000aa;
            color: #FFFFFF;
            border: #fcf8e3;
            padding: 5px 3px 5px 10px;
            -moz-border-radius: 6px;
            -webkit-border-radius: 6px;
            border-radius: 10px;
            -webkit-appearance:none;            
        }
        select option {border: 1px solid #000; background: #0000aa;}
        </style>
     </head>
    <body onload="enCarga()"> 
        <form id="" action="<%=request.getContextPath() + "/jsp/android/ubicacion.jsp"%>" method="post" >
                <div  align="center">
                    <table CELLSPACING=20 cellpadding|=20 align="center" border="0">
                        <tr><tr><tr>
                        <h1 style="font-size:10vw; color:#0000aa ">Seleccione ubicación</h1>                            
                        <input type="button" id="btn_cancelar"  name="btn_cancelar" value="SALIR" onclick="cancela(); "  style="color:red ;font-size:64px;"  >
                        <%-- Centro--%>  
                        <td  class='td_columna_derecha' >
                        <FONT FACE="arial" SIZE="12">Centro
                        <select onchange="centro(this);"  id="cmb_centro" name="cmb_centro" >
                        <option></option>                 
                        <c:forEach var="row" items="${centro.centros}">
                            <option  value="${row.centroId}" ${sessionScope.centroId == row.centroId ? "selected" : ""}   >
                                 <c:out value="${row.descripcion}"/>
                            </option>
                        </c:forEach>                                
                        </select>
                        <generalFiles:TagFileAjaxCentro room="cmb_room" />                            
                    </table>
                    <div id="room" ><center>
                    <table CELLSPACING=20 cellpadding=20 align="center" border="0">
                        <tr>
                        <%-- Room--%> 
                        <td  class='td_columna_derecha' > 
                        <FONT FACE="arial" SIZE="12">Room
                        <select  onchange="room(this);" id="cmb_room" name="cmb_room" >
                            <option selected value="<c:out value="${roomId}"/>">
                                <c:out value="${room}"/>
                            </option>
                        </select>
                        <generalFiles:TagFileAjaxRoom centro="cmb_centro" floor="cmb_floor" />                            
                    </table>
                    </div>
                    <div id="floor" ><center>
                    <table CELLSPACING=20 cellpadding=20 align="center" border="0">
                        <tr>
                        <%-- Floor --%> 
                        <td  class='td_columna_derecha' > 
                        <FONT FACE="arial" SIZE="12" >Floor
                            <select  id="cmb_floor" name="cmb_floor"  onchange="$('#loading').show();this.form.submit();">
                            <option selected value="<c:out value="${floorId}"/>">
                                <c:out value="${floor}"/>
                            </option>
                        </select>
                    </table>
                    </div>
                    <div   valign="bottom" colspan="2" align="center">  <font color=red size="10"><strong><c:out value="${mensaje}"/></strong></font></div>
                </div>
            </center>
        </form>
        <div id="loading" style="display:none"><center>
            <img src="../../images/enProceso.gif" height="180" width="180"  >
        </div>
    </body>
    <script type="text/javascript">
        function enCarga(){
            centro(document.getElementById("cmb_centro"));
        }
        function cancela(){
            location.replace('login.jsp' );
        }
        
    </script>
</html>
