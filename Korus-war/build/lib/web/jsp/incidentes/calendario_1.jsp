
<%-- 
    Created on : 19/07/2013, 11:40:46 AM
    Author     : Mario 
<c:if test="${not empty param.cmb_periodo}">
    <% calendario.cargaEditar(request, response, session);%>
</c:if>
--%> 

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>


<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="ticket.action.Calendario" %>


<jsp:useBean id="calendario"  scope="request" class= "ticket.action.Calendario" />
<jsp:useBean id="ticket"  scope="request" class= "ticket.action.TicketAction" />
<jsp:useBean id="ptovta"   scope="request" class= "fw1war.general.PtoVta" />
<jsp:useBean id="rol"   scope="request" class= "fw1war.mantenimiento.Rol" />

<% calendario.cargaEditar(request, response, session);%>


    <html>
    <head>    
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/prototype/prototype.js" ></script>
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/table/tableH.js" ></script>
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/lightbox/lightbox.js" ></script>
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/spry/SpryValidationTextField.js" ></script>
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/inactiva.js" ></script>
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/utiles.js"  charset="UTF-8" ></script>
    </head>    
    <body  onload="celdasColor()">
        <center><h2>Cronograma de Atencion de Incidentes</h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <center><input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;"></center><br>
        <div>    
        <table border="1"  align="center" width="120"  >
            <tr>                        
                <td nowrap align="center"  class="tabla_detalle_columna_izquierda">
                Mes    <select size="1" id="cmb_periodo"  name="cmb_periodo" onchange="seleccionar()" >
                        <option ${calendario.mes == 6  ? "selected" : ""}  value="6">Junio      </option>                                    
                        <option ${calendario.mes == 7  ? "selected" : ""}  value="7">Julio      </option>                                    
                        <option ${calendario.mes == 8  ? "selected" : ""}  value="8">Agosto     </option>                                    
                        <option ${calendario.mes == 9  ? "selected" : ""}  value="9">Setiembre  </option>                                    
                        <option ${calendario.mes == 10 ? "selected" : ""}  value="10">Octubre   </option>                                    
                        <option ${calendario.mes == 11 ? "selected" : ""}  value="11">Noviembre </option>                                    
                        <option ${calendario.mes == 12 ? "selected" : ""}  value="12">Diciembre </option>                                    
                        </select>
                Centro  <select  id="cmb_centro" name="cmb_centro" >
                        <option> </option>
                        <c:forEach var="row" items="${ptovta.centros}">
                            <option ${ptovta.ptoVta.centrocentroId.centroId== row.centroId ? "selected" : ""}  value="<c:out value="${row.centroId}"/>">
                                 <c:out value="${row.descripcion}"/>
                            </option>
                        </c:forEach>                                
                        </select>
                 Room   <select  id="cmb_room" name="cmb_room" >
                                <option> </option>
                                <c:forEach var="row" items="${ptovta.rooms}">
                                    <option ${ptovta.ptoVta.roomroomId.roomId== row.roomId ? "selected" : ""}  value="<c:out value="${row.roomId}"/>">
                                         <c:out value="${row.descripcion}"/>
                                    </option>
                                </c:forEach>                                
                        </select>
                Floor   <select  id="cmb_floor" name="cmb_floor" >
                                <option> </option>
                                <c:forEach var="row" items="${ptovta.floors}">
                                    <option ${ptovta.ptoVta.floorfloorId.floorId== row.floorId ? "selected" : ""}  value="<c:out value="${row.floorId}"/>">
                                         <c:out value="${row.descripcion}"/>
                                    </option>
                                </c:forEach>                                
                        </select>            
                Responsabe   <select  id="cmb_floor" name="cmb_floor" >
                                <option> </option>
                                <c:forEach var="row" items="${ptovta.floors}">
                                    <option ${ptovta.ptoVta.floorfloorId.floorId== row.floorId ? "selected" : ""}  value="<c:out value="${row.floorId}"/>">
                                         <c:out value="${row.descripcion}"/>
                                    </option>
                                </c:forEach>                                
                        </select>            
        </div>  

        <table border="1"  align="center" width="120"  >
            <tr>                        
                <td nowrap align="center"  class="tabla_detalle_columna_izquierda">Seleccione mes
                    <select size="1" id="cmb_periodo"  name="cmb_periodo" onchange="seleccionar()" >
                        <option ${calendario.mes == 6  ? "selected" : ""}  value="6">Junio      </option>                                    
                        <option ${calendario.mes == 7  ? "selected" : ""}  value="7">Julio      </option>                                    
                        <option ${calendario.mes == 8  ? "selected" : ""}  value="8">Agosto     </option>                                    
                        <option ${calendario.mes == 9  ? "selected" : ""}  value="9">Setiembre  </option>                                    
                        <option ${calendario.mes == 10 ? "selected" : ""}  value="10">Octubre   </option>                                    
                        <option ${calendario.mes == 11 ? "selected" : ""}  value="11">Noviembre </option>                                    
                        <option ${calendario.mes == 12 ? "selected" : ""}  value="12">Diciembre </option>                                    
                    </select>
                <td nowrap align="center"  class="tabla_detalle_columna_izquierda">Punto de venta
                    <select id="cmb_ptovta" name="cmb_ptovta" onchange="celdasColor()"  >
                            <option value="0"> Todos </option>
                            <c:forEach var="row" items="${ticket.ptovtas}">
                                <option value="<c:out value="${row.ptoVtaId}"/>">
                                     <c:out value="${row.corta}"/>
                                </option>
                            </c:forEach>                                
                    </select>
                <td nowrap align="center"  class="tabla_detalle_columna_izquierda">Responsabe
                <select id="cmb_rol" name="cmb_rol" onchange="celdasColor()"  >
                        <option value="0"> Todos </option>
                        <c:forEach var="row" items="${ticket.roles}">
                            <option  value="<c:out value="${row.rolId}"/>">
                                 <c:out value="${row.descripcion}"/>
                            </option>
                        </c:forEach>                                
                </select>
           </tr>
            <tr>
                <td bgcolor="#C2C2C2" colspan="6">
                    <%=calendario.getCalendario()%>
                </td>
            </tr>
        </table>
    </body>
    
    <script type="text/javascript">
        function seleccionar(){
            var e = document.getElementById("cmb_periodo").value;   
            location.replace("calendario.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod="+e);
        }
        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        } 
        function celdasColor(){
            var celdas= document.getElementsByClassName("borde");
            var ptovta= document.getElementById("cmb_ptovta");

            <c:forEach var="row" items="${calendario.ticketMes}">
                 if( ptovta.value==<c:out value="${row.ptoVtaptoVtaId.ptoVtaId}"/> || ptovta.value==0 ) {                       
                     document.getElementById(<c:out value="${row.calendario}"/>).innerHTML = '<c:out value="${calendario.getTicketsTurno(row.calendario)}"/> ';
                     document.getElementById(<c:out value="${row.calendario}"/>).addEventListener('click', function() {window.open('moverFecha.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.ticketId}"/>','_newtab', ' top=250, left=600 height=240, width=360');  });                        
                 } else {
                     document.getElementById(<c:out value="${row.calendario}"/>).innerHTML = '';
                 }    
            </c:forEach>
     }    
    </script>
    </html>
