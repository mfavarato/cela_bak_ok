
<%-- 
    Created on : 19/07/2013, 11:40:46 AM
    Author     : Mario 
--%> 

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="/WEB-INF/jspf/sesion.jspf" %>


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
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/prototype/prototype.js" ></script>
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/table/tableH.js" ></script>
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/lightbox/lightbox.js" ></script>
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/lib/spry/SpryValidationTextField.js" ></script>
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/inactiva.js" ></script>
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/utiles.js"  charset="UTF-8" ></script>
        <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/turn/moment.js" ></script>
        <title>jQuery UI Tooltip - Default functionality</title>
        <link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
        <link rel="stylesheet" href="/resources/demos/style.css">
        <script src="https://code.jquery.com/jquery-1.12.4.js"></script>
        <script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
        <script>
        $( function() {
          $( document ).tooltip();
        } );
        </script>
        <style type="text/css">
        label {
          display: inline-block;
          width: 6em;
        }
        .rojo {color:#FF0000;font-size: 8px;}
        .azul {color:#0066FF;font-size: 8px;}
        .verde {color:#009900;font-size: 8px;}
        .naranja {color:#E47211;font-size: 8px;}
        .negro  {color:#000;font-size: 8px;}
        .blink_text {
            animation:1s blinker linear infinite;
            -webkit-animation:1s blinker linear infinite;
            -moz-animation:1s blinker linear infinite;
             color: #0066FF;font-size: 8px;
            }
        span .title { font-size: 6px; }
            @-moz-keyframes blinker {  
             0% { opacity: 1.0; }
             50% { opacity: 0.0; }
             100% { opacity: 1.0; }
             }

            @-webkit-keyframes blinker {  
             0% { opacity: 1.0; }
             50% { opacity: 0.0; }
             100% { opacity: 1.0; }
             }

            @keyframes blinker {  
             0% { opacity: 1.0; }
             50% { opacity: 0.0; }
             100% { opacity: 1.0; }
         }        
        </style>
    </head>    
    <body  onload="celdasColor();">
        <center><h2>Agenda</h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <center><input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;"></center><br>
            
        <table border="0"  align="center" width="90%"  >
            <tr>                        
                <td  align="center" >Mes
                <td  align="center" >Place
                <td align="center" >Room
                <td align="center" >Brand
                <td align="center" >Responsabe
                <td align="center" >Estado
            <tr>                        
                <td nowrap align="center">
                    <%-- mes--%> 
                        <select size="1" id="cmb_periodo"  name="cmb_periodo" onchange="seleccionar()" >
                        <option ${calendario.mes == 1  ? "selected" : ""}  value="1">Enero 2018      </option>                                    
                        <option ${calendario.mes == 2  ? "selected" : ""}  value="2">Febrero 2018  </option>                                    
                        <option ${calendario.mes == 3  ? "selected" : ""}  value="3">Marzo 2018     </option>                                    
                        <option ${calendario.mes == 4  ? "selected" : ""}  value="4">Abri 2018  </option>                                    
                        <option ${calendario.mes == 5  ? "selected" : ""}  value="5">Mayo 2018 </option>                                    
                        <option ${calendario.mes == 6  ? "selected" : ""}  value="6">Junio 2018 </option>                                    
                        <option ${calendario.mes == 7  ? "selected" : ""}  value="7">Julio 2018 </option>                                    
                        <option ${calendario.mes == 8  ? "selected" : ""}  value="8">Agosto 2018 </option>                                    
                        <option ${calendario.mes == 9  ? "selected" : ""}  value="9">Setiembre 2018 </option>                                    
                        <option ${calendario.mes == 10 ? "selected" : ""}  value="10">Octubre 2018  </option>                                    
                        <option ${calendario.mes == 11 ? "selected" : ""}  value="11">Noviembre 2018 </option>                                    
                        <option ${calendario.mes == 12 ? "selected" : ""}  value="12">Diciembre 2018</option>                                    
                        </select>&nbsp;&nbsp;
                <td nowrap align="center" >
                    <%-- Centro--%> 
                      <select  id="cmb_centro" name="cmb_centro"  onchange="celdasColor()"  >
                        <option value="0"> Todos   </option>
                        <c:forEach var="row" items="${ptovta.centros}">
                            <option ${ptovta.ptoVta.centrocentroId.centroId== row.centroId ? "selected" : ""}  value="<c:out value="${row.centroId}"/>">
                                 <c:out value="${row.descripcion}"/>
                            </option>
                        </c:forEach>                                
                        </select>&nbsp;&nbsp;
                <td nowrap align="center" >
                    <%-- Room--%> 
                        <select  id="cmb_room" name="cmb_room"  onchange="celdasColor()" >
                                <option value="0"> Todos  </option>
                                <c:forEach var="row" items="${ptovta.rooms}">
                                    <option ${ptovta.ptoVta.roomroomId.roomId== row.roomId ? "selected" : ""}  value="<c:out value="${row.roomId}"/>">
                                         <c:out value="${row.descripcion}"/>
                                    </option>
                                </c:forEach>                                
                        </select>&nbsp;&nbsp;
                <td nowrap align="center">
                    <%-- Floor--%> 
                       <select  id="cmb_floor" name="cmb_floor"  onchange="celdasColor()" >
                                <option value="0"> Todos  </option>
                                <c:forEach var="row" items="${ptovta.floors}">
                                    <option ${ptovta.ptoVta.floorfloorId.floorId== row.floorId ? "selected" : ""}  value="<c:out value="${row.floorId}"/>">
                                         <c:out value="${row.descripcion}"/>
                                    </option>
                                </c:forEach>                                
                        </select>&nbsp;&nbsp;            
                <td nowrap align="center">
                    <%-- Responsabe--%> 
                        <select  id="cmb_responsabe" name="cmb_responsabe"  onchange="celdasColor()" >
                                <option value="0"> Todos  </option>
                                <c:forEach var="row" items="${ticket.usuarios}">
                                    <option ${ticket.ticket.responsable == row.usuario.usuarioId ? "selected" : ""}  value="<c:out value="${row.usuario.usuarioId}"/>">
                                         <c:out value="${row.usuario.usuario}"/>
                                    </option>
                                </c:forEach>                                
                        </select>            
                <td nowrap align="center" >
                    <%-- Estado--%> 
                        <select  id="cmb_estado" name="cmb_estado"  onchange="celdasColor()" >
                                <option value="0"> Todos  </option>
                                <option value="200"  class="negro">Programado</option>
                                <option value="400"  class="blink_text">Por Aprobar</option>
                                <option value="500"  class="naranja">Aprobado</option>                                
                                <option value="900"  class="verde">Finalizado</option>                                
                        </select>            
            <tr><tr><tr>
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
            //////
            var centro= document.getElementById("cmb_centro");
            var room  = document.getElementById("cmb_room");
            var floor = document.getElementById("cmb_floor");
            var responsabe = document.getElementById("cmb_responsabe");
            var estado = document.getElementById("cmb_estado");
            var hoy = moment();
            // inicializa
            var i;
            var j;
            var k;
            for ( i = 1; i < 43; i++) { 
                for ( j = 1; j < 4; j++) {
                    for ( k = 1; k < 13; k++) { //  del  1.1.1 al 42.3.12
                    document.getElementById(i.toString()+"."+j.toString()+"."+k.toString()).innerHTML = '';
                    }
                }
            }
            <c:forEach var="row" items="${calendario.ticketMes}">
            var estadoId=${row.estadoestadoId.estadoId} ;
            var descripcion='${row.descripcion}';
            descripcion=getCleanString(descripcion);
           // determina la secuencia dentro de turno 
                    if        ( document.getElementById('<c:out value="${row.calendario}"/>'+'.1').innerHTML ==='') {
                        var seq='<c:out value="${row.calendario}"/>'+'.1';
                    } else if ( document.getElementById('<c:out value="${row.calendario}"/>'+'.2').innerHTML ==='') {
                        var seq='<c:out value="${row.calendario}"/>'+'.2';
                    } else if ( document.getElementById('<c:out value="${row.calendario}"/>'+'.3').innerHTML ==='') {
                        var seq='<c:out value="${row.calendario}"/>'+'.3';
                    } else if ( document.getElementById('<c:out value="${row.calendario}"/>'+'.4').innerHTML ==='') {
                        var seq='<c:out value="${row.calendario}"/>'+'.4';
                    } else if ( document.getElementById('<c:out value="${row.calendario}"/>'+'.5').innerHTML ==='') {
                        var seq='<c:out value="${row.calendario}"/>'+'.5';
                    } else if ( document.getElementById('<c:out value="${row.calendario}"/>'+'.6').innerHTML ==='') {
                        var seq='<c:out value="${row.calendario}"/>'+'.6';
                    } else if ( document.getElementById('<c:out value="${row.calendario}"/>'+'.7').innerHTML ==='') {
                        var seq='<c:out value="${row.calendario}"/>'+'.7';
                    } else if ( document.getElementById('<c:out value="${row.calendario}"/>'+'.8').innerHTML ==='') {
                        var seq='<c:out value="${row.calendario}"/>'+'.8';
                    } else if ( document.getElementById('<c:out value="${row.calendario}"/>'+'.9').innerHTML ==='') {
                        var seq='<c:out value="${row.calendario}"/>'+'.9';
                    } else if ( document.getElementById('<c:out value="${row.calendario}"/>'+'.10').innerHTML ==='') {
                        var seq='<c:out value="${row.calendario}"/>'+'.10';
                    } else if ( document.getElementById('<c:out value="${row.calendario}"/>'+'.11').innerHTML ==='') {
                        var seq='<c:out value="${row.calendario}"/>'+'.11';
                    } else if ( document.getElementById('<c:out value="${row.calendario}"/>'+'.12').innerHTML ==='') {
                        var seq='<c:out value="${row.calendario}"/>'+'.12';
                    }    
            if(estadoId==200) { // programado negro
                var color ="<span title= '"+descripcion+"' class='negro'>";
            }                        
            else if(estadoId==400) {// pendiente de autorizacion azul            
                var dia = '${row.fecprog.getDate()}/'; 
                var mes = '${row.fecprog.getMonth()+1}/';  
                var ano = '2018';
                var fecprog = moment(mes+dia+ano);
                var diff = hoy.diff(fecprog,'days');
                if (diff>2) {
                   var color ="<span title= '"+descripcion+"'  class='blink_text'>";
                
                }else{
                   var color ="<span title= '"+descripcion+"'  class='azul'>";
                }
            }
            else if(estadoId==500) { // autorizado naranja
                var color ="<span title= '"+descripcion+"'  class='naranja'>";
            }
            else if(estadoId==900) { // finalizado verde
                var color ="<span title= '"+descripcion+"'  class='verde'>";
            }
            if( estado.value==${row.estadoestadoId.estadoId} || estado.value==0 ) {                                          
                if( responsabe.value==${row.responsable} || responsabe.value==0 ) {                      
                    if( centro.value==${row.ptoVtaptoVtaId.centrocentroId.centroId} || centro.value==0 ) {                      
                        if( room.value==${row.ptoVtaptoVtaId.roomroomId.roomId} || room.value==0 ) {                      
                             if( floor.value==${row.ptoVtaptoVtaId.floorfloorId.floorId} || floor.value==0 ) {
                                var pdv = '<c:out value="${row.ticketId}"/>.<c:out value="${row.ptoVtaptoVtaId.corta}"/>';    
                                var innermyspan = document.getElementById(seq).innerHTML;  
                                document.getElementById(seq).innerHTML = color+innermyspan+pdv+" </span>";
                                document.getElementById(seq).addEventListener('click', function() {window.open('moverFecha.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${row.ticketId}"/>','_newtab', ' top=250, left=600 height=420, width=640');  });
                             } else {
                                document.getElementById(seq).innerHTML = '';
                             }    
                        } else {
                           document.getElementById(seq).innerHTML = '';
                        }                     
                    } else {
                       document.getElementById(seq).innerHTML = '';
                    }                     
                } else {
                   document.getElementById(seq).innerHTML = '';
                }    
            } else {
               document.getElementById(seq).innerHTML = '';
            }
            </c:forEach>
        } 
    function blinkFont()
    {
      document.getElementById("blink1").style.color="red";
      setTimeout("setblinkFont()",1000);
    }
    function setblinkFont()
    {
      document.getElementById("blink1").style.color="";
      setTimeout("blinkFont()",1000);
    }  
    function getCleanString(cadena){
       // Definimos los caracteres que queremos eliminar
       var specialChars = "!@#$^&%*()+=-[]\/{}|:<>?,.";
       // Los eliminamos todos
       for (var i = 0; i < specialChars.length; i++) {
           cadena= cadena.replace(new RegExp("\\" + specialChars[i], 'gi'), '');
       }   
       // Quitamos espacios y los sustituimos por _ porque nos gusta mas asi
       cadena = cadena.replace(/ /g,"_");
       // Quitamos acentos y "ñ". Fijate en que va sin comillas el primer parametro
       cadena = cadena.replace(/á/gi,"a");
       cadena = cadena.replace(/é/gi,"e");
       cadena = cadena.replace(/í/gi,"i");
       cadena = cadena.replace(/ó/gi,"o");
       cadena = cadena.replace(/ú/gi,"u");
       cadena = cadena.replace(/ñ/gi,"n");
       return cadena;
    }
    </script>
    </html>
