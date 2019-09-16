<%-- 
    Document   : menu
    Created on : 25/08/2014, 11:04:30 AM
    Author     : Mario 
        <c:forEach var="row" items="${ptovta.getCentroRooms(centro.centroId)}">
            <li><c:out value="${ptovta.getRoom(row.ptoVtaId)}"/> 
                    <li><a href="">MAC  </a></li>
            </li>    
        </c:forEach>        
                    <c:forEach var="floor" items="${ptovta.getCentroRoomFloors(room.ptoVtaId,floor.ptoVtaId )}">
                        <li><c:out value="${ptovta.getFloor(floor.ptoVtaId)}"/></li>
                    </c:forEach>                        
                <li><c:out value="${ptovta.getFloor(room.ptoVtaId)}"/>
--%>
<%@taglib prefix="c"            uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt"          uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general"      uri="/WEB-INF/tlds/general" %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles" %>
<%@taglib prefix="fn"           uri="http://java.sun.com/jsp/jstl/functions"  %>

<%@include file="/WEB-INF/jspf/sesion.jspf" %>
<%@page pageEncoding="ISO-8859-1" contentType="text/html" %>
<%@page import="java.util.*" %>
<jsp:useBean id="ptovta"  scope="request" class= "fw1war.general.PtoVta" />
<jsp:useBean id="mensaje"  scope="request" class= "java.lang.String" />


<html>
    <head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <%@ include file="/WEB-INF/jspf/js.jspf" %>
    <%@ include file="/WEB-INF/jspf/css.jspf" %>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/extras/TreeMenu.js"> </script>
    
    <style type="text/css">c
    table {border-style: solid;}        
    /* Menu container */    
    #cabecera {
            width:840px;
            text-align:center;
            margin: 0px 0px 0px 0px;
            padding: 2px 2px 8px 0px;
            font-family:Arial,Helvetica,sans-serif;
            font-size:12px;
            font-weight:normal;

             }
    .menu	{
        
            width:840px;
     
            border: 2px ;
            margin: 2px 20px 0px 20px;
            padding:2px 2px 10px 10px;
            }

    /* Menu styles */
    .menu ul /* TipCGNes */
            {
            margin:2px 40px 2px 30px;
            padding:1px;
            text-decoration: none;
            border: 2px ;

            }
    .menu li /* Modulos */
            {
            margin:0px 0px 0px 100px;
            padding:1px;
            list-style-type:none;
            text-align:left;
            font-family:Arial,Helvetica,sans-serif;
            font-size:16px;
            font-weight:normal;
            }

    /* Submenu styles */
    .menu ul ul 
            { background-color:"";
            text-decoration: none;
            }
    .menu li li
            { margin:0px 0px 0px 0px; }

    /* Symbol styles */
    .menu .symbol-item,
    .menu .symbol-open,
    .menu .symbol-close
            {
            float:left;
            width:16px;
            height:1em;
            background-position:left center;
            background-repeat:no-repeat;
            }
     /* .menu .symbol-item  { background-image:url(images/page.png); } */
    .menu .symbol-open  { background-image:url(../../images/minus.png); }
    .menu .symbol-close { background-image:url(../../images/plus.png);}

    /* Menu line styles */
    .menu li.open  { font-weight:bold; }
    .menu li.close { font-weight:normal; } 
    li.nivel1 { background-color: #e0e0e0; }
    li.nivel2 { background-color: white;}
    li.nivel3 { background-color: #e1edf7; }
    </style>
    </head>
        <center><h2> Punto de Venta</center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <center><input type="button" id="btn_nuevo"  name="btn_nuevo" value="NUEVO"  onclick='nuevo()' style="color: blue;" >
        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;"></center><br>
    
<table> 
    <div class="menu">
    <h2>&nbsp;&nbsp;&nbsp;&nbsp;Cliente: CELA Cosmeticos Peru S.A.C               
    <li><input type="checkbox"  onclick='despliegaTodo(this.checked)'>&nbsp;&nbsp;Despliega todo
    <ul id="example1">
    <c:forEach var="centro" items="${ptovta.centros}">
        <li><a href=""><c:out value="${centro.descripcion}"/>
            <ul>
            <c:forEach var="room" items="${ptovta.getCentroRooms(centro.centroId)}">
                <li><a href=""><c:out value="${ptovta.getRoom(room.ptoVtaId)}"/>
                <ul>
                    <c:forEach var="floor" items="${ptovta.getCentroRoomFloors(centro.centroId, room.roomroomId.roomId )}">
                        <li><a href=""><c:out value="${ptovta.getFloor(floor.ptoVtaId)}"/></li>
                    </c:forEach>                        
                </ul>
                </li>
            </c:forEach>        
            </ul>
        </li>      
    </c:forEach>        
    </ul>
    <script type="text/javascript">make_tree_menu('example1');</script>
    </div class="menu">
</table>
    <script type="text/javascript">
        function despliegaTodo(activa)  {
            if(activa==1) {
                TreeMenu.show_all('example1')
            } else {
                TreeMenu.hide_all('example1')
            }
        }
        function nuevo(){
            location.replace('editaPtoVta.jsp' );
        }
        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        }
    </script>
</html>
