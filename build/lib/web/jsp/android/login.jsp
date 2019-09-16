<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %> 

<%@page language="java" session="true" %>
<%@page pageEncoding="ISO-8859-1" contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.seguridad.Login" %>

<jsp:useBean id="login" scope="session" class="fw1war.seguridad.Login" />
<jsp:useBean id="centro"  scope="request" class="fw1war.general.Centro" />
<jsp:useBean id="ptovta"  scope="request" class="fw1war.general.PtoVta" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />

<c:choose>
    <c:when test="${not empty param.btn_aceptar}">
        <% login.loginAndroid(request, response, session);%>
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
    <body> 
        <form id="" action="<%=request.getContextPath() + "/jsp/android/login.jsp"%>" method="post" >
                <div  align="center">
                    <img src="../../images/korus.jpg"  height="360" width="400">
                    <table CELLSPACING=20 cellpadding=20  height="60" border="0">
                        <tr>
                                <td colspan="1" valign="center"  align="right"><FONT FACE="arial" SIZE="10">Usuario</td>
                                <td><input type="text"  id="txt_usuario" name="txt_usuario" size="10"  style="font-size: 52pt"   ></td>
                        <tr>
                                <td colspan="1"  valign="center" align="right"><FONT FACE="arial" SIZE="10">Contrase&ntilde;a</td>
                                <td><input type="password" id="txt_clave" name="txt_clave" size="10"  style="font-size: 52pt"  ></td>                                  
                    </table>
                                <div id="boton" >
                                <input type="submit" id="btn_aceptar" name="btn_aceptar" value="Aceptar"  onclick="$('#loading').show();"  style="font-family: 'Verdana','Arial','Helvetica',sans-serif; font-size: 52px">
                                </div>
                <div   valign="bottom" colspan="2" align="center">  <font color=red size="10"><strong><c:out value="${mensaje}"/></strong></font></div>
            </center>
        </form>
        <div id="loading" style="display:none"><center>
            <img src="../../images/enProceso.gif" height="180" width="180"  >
        </div>
    </body>
    <script type="text/javascript">
        function enCarga(){
            $('txt_usuario').focus();
        }
    </script>
</html>
