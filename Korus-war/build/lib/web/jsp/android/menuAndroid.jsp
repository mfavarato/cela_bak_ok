<%-- 
--%> 

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    
    <body class="incidente"><br><br>
        <div>
            <center><img src="../../images/korus.jpg"  height="240" width="260">
        </div><br><br>
        <center  style="color:whitesmoke ;font-size:52px;" >
        Puedes reportar y finalizar en forma rápida y sencilla cualquier incidente.
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center>
        <br><br><center><input type="button" id="btn_nuevo"  name="btn_nuevo" value="REPORTAR"  onclick="$('#loading').show(); reporta(); "  style="color:blue ;font-size:64px;"  >
        &nbsp;&nbsp;<input type="button" id="btn_finaliza"  name="btn_finaliza" value="FINALIZAR"  onclick="$('#loading').show(); finaliza(); "  style="color:red ;font-size:64px;" >
        <br><br><input type="button" id="btn_salir"  name="btn_salir" value="SALIR"  onclick="salir();"  style="color:#009900 ;font-size:64px;"  >
        <center><br><br>
    </body>
        <script type="text/javascript">
        function reporta(){
            location.replace('listaTicket.jsp?ptoVtaId=${param.ptoVtaId}' );
        }
        function finaliza(){
            location.replace('listaFinalizar.jsp?ptoVtaId=${param.ptoVtaId}' );
        }
        
        function salir(){
            confirm ("Desea terminar la aplicacion ?");            
            var win = window.open("","_self"); /* url = "" or "about:blank"; target="_self" */
            win.close();           
        }
    </script>
</html>
