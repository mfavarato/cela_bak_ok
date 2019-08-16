<%-- 
    Documento  : listaModulo
    Clase      : fw1war.mantenimiento.Modulo
    Variable   : modulo
    Items      : modulos
    URL        : editaModulo.jsp
    Id         : moduloId
    Created on : 19/07/2013, 11:40:46 AM
    Author     : Mario 
--%> 
<%@ page contentType="text/html; charset=UTF-8"%>

<%@taglib prefix="s" uri="/struts-tags"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

    <html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    <body>        
        <center><h2>Periodo </h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center><br>
        <center><input type="button" id="btn_nuevo"  name="btn_nuevo" value="NUEVO"  onclick='nuevo()' style="color: blue;" >
        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;"></center><br>
        <center>
        <table id="my-table-sorter" class="tablesorter" border=0 style="width: 50%" > 
            <thead> 
                <tr  class='tabla_simple_cabecera' >
                    <th align="center" width="5%"  >&nbsp;</th>
                    <th align="center">Periodo</th>
                    <th align="center">Desde</th>
                    <th align="center">Hasta</th>
                    <th align="center">Estado</th>
                    <th width="5%">Editar</th>
                    <th width="5%">Borrar</th>                
                </tr>
            </thead> 
            <tbody> 
            <s:iterator value="periodos">
                <tr>
                    <td></td>                
                    <td><s:property value="periodoId"/></td> 
                    <td><s:date name="desde" format="E dd-MM-yyyy" /></td>
                    <td><s:date name="hasta" format="E dd-MM-yyyy" /></td>   
                    
                    <td><s:property value="estado == 1 ? 'Abierto' : 'Cerrado'"/></td> 
                    <td align="center">
                        <a class="iconEdit" href='editaPeriodo.action?cod=<s:property value="periodoId"/>'  >
                    </td>
                    <td align="center">
                        <a class="iconNull" href='borraPeriodo.action?cod=<s:property value="periodoId"/>' onClick="javascript:return confirm('¿Está seguro que desea borrar?');" >
                    </td>                
                </tr>           
            </s:iterator>
            </tbody> 
        </table>              
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
        <script type="text/javascript">
        function nuevo(){
            location.replace("editaModulo");
        }
        function cancelar(){
            location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        }
    </script>
</html>
