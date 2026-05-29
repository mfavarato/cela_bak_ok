<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%@page language="java" session="true" %>
<%@page pageEncoding="ISO-8859-1" contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.seguridad.Login" %>

<jsp:useBean id="login" scope="session" class="fw1war.seguridad.Login" />
<jsp:useBean id="empresa"  scope="request" class="fw1war.general.Empresa" />
<jsp:useBean id="mensaje" scope="request" class="java.lang.String" />

<c:choose>
    <c:when test="${not empty param.btn_aceptar}">
        <% login.procesaLogin(request, response, session);%>
    </c:when>
    <c:otherwise>
        <c:if test="${param.msg=='1'}" >
            <c:set var="mensaje" value="Su sesión ha caducado." />
        </c:if>
    </c:otherwise>
</c:choose>

<html>
    <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <style type="text/css">
    #login {
            width:250px;
            text-align:left;
            margin: 4px 0px 0px 8px;
            padding: 8px 2px 8px 0px;
            font-family:Arial,Helvetica,sans-serif;
            font-size:12px;
            font-weight:normal;
            text-decoration: none;
            
             }
    #boton {
            text-align:center;
            margin: 4px 0px 0px 8px;
            padding: 8px 2px 8px 0px;
            font-family:Arial,Helvetica,sans-serif;
            text-decoration: none;
             }
    #linearBg2 {
 
              /* Safari 4-5, Chrome 1-9 */
              background: -webkit-gradient(linear, 0% 0%, 0% 100%, from(#A9A9F5), to(#2F2727));

              /* Safari 5.1, Chrome 10+ */
              background: -webkit-linear-gradient(top, #A9A9F5, white);

              /* Firefox 3.6+ */
              background: -moz-linear-gradient(top, #A9A9F5, white);

              /* IE 10 */
              background: -ms-linear-gradient(top, #A9A9F5, white);

              /* Opera 11.10+ */
              background: -o-linear-gradient(top, #A9A9F5, white);
            }             
    </style>
    </head>
    
    <body  style="text-align:center;" id="" topmargin="100" bottommargin="0"  onload= "enCarga()" > 
        
        <form id="" action="<%=request.getContextPath() + "/login.jsp?cia=param.cia"%>" method="post" >
            <center><br><br><br><br><br>
                                <div>
                                    <img src="./images/korus.jpg"  height="180" width="200">
                                </div>
        <th><br></th>
            <div  valign="bottom" colspan="2" align="center">  <font color=red><strong>
                    
                        <select id="cmb_pu" name="cmb_pu">
                            <option value="${param.cia == 'puma' ? 'puma-ejbPU' : 'cela-ejbPU'}">
                                ${param.cia == 'puma' ? 'Puma' : 'Cosméticos Estee Lauder Perú'}
                            </option>
                        </select>                    
            </strong></font></div>
      
      
                <font  color="#573d5c" style="font-size:36px" > Task Manager
      <th><br></th>
                <div id="login" >
                    <table CELLSPACING=2 cellpadding=4  height="60" border="0">
                        <tr>
                                <td colspan="1" valign="center"  align="right"><FONT FACE="arial" SIZE="2">Usuario</td>
                                <td><input type="text"  id="txt_usuario" name="txt_usuario" size="12"  alt="" ></FONT</td>
                        <tr>
                                <td colspan="1"  valign="center" align="right"><FONT FACE="arial" SIZE="2">Contrase&ntilde;a</td>
                                <td><input type="password" id="txt_clave" name="txt_clave" size="12"  alt="" ></td>
                    </table>
                                <div id="boton" >
                                <input type="submit" id="btn_aceptar" name="btn_aceptar" value="Aceptar" alt="" style="font-family: 'Verdana','Arial','Helvetica',sans-serif; font-size: 11px">
                                </div>
                    <div   valign="bottom" colspan="2" align="center">  <font color=red><strong><c:out value="${mensaje}"/></strong></font></div>
                </div>
      <th><br></th>
                
            </center>
        </form>
<table width="50%"  style="margin: 0 auto; ">
  <tr bgcolor="#07366C">
      <th><font  color="white" style="font-size:14px" >
          Copyright © 2008, 2026, DivoNet and/or its affiliates. All rights reserved. </th>
  </tr>
</table>
    </body>
    <script type="text/javascript">
        function enCarga(){
            $('txt_usuario').focus();
        }
        function breakout(){  
            if (window.top != window.self)   
             {  
             window.top.location="/login.jsp"  
             }  
        }          
    </script>

</html>
