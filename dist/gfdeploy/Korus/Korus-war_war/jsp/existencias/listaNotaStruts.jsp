<%-- 
    Documento  : listaMovAlm
    Clase      : fw1war.mantenimiento.MovAlm
    Variable   : movAlm
    Items      : movAlms
    URL        : editaMovAlm.jsp
    Id         : movAlmId
    Created on : 02/10/2013, 09:03:58 AM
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
        <center><h2>Nota de Almacén</h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center><br>
        <center><input type="button" id="btn_nuevo"  name="btn_nuevo" value="NUEVO"  onclick='nuevo()' style="color: blue;" >
        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;"></center><br>
        <center><table id="my-table-sorter" class="tablesorter" border=0 style="width: 90%" > 
         <thead> 
            <tr  class='tabla_simple_cabecera' >
                <th align="center" width="5%" >&nbsp;</th>                
                <th align="center" width="8%" class="filter-select" >Clase</th>
                <th align="center" width="5%"  class="filter-select" >Serie</th>
                <th align="center" width="7%" >Número</th>
                <th align="center" width="15%" class="filter-select" >Tipo</th>
                <th align="center" width="25%" class="filter-select" >Almacen</th>
                <th align="center" width="5%" class="filter-select" >Pedido</th>                
                <th align="center" width="10%" class="filter-select" >Fecha</th>
                <th align="center" width="10%" class="filter-select" >Estado</th>
                <th width="5%">Editar</th>
                <th width="5%">Borrar</th>                
                <th width="5%">Editar</th>
            </tr>
         </thead> 
         <tbody> 
            <s:iterator value="notas">
                <tr>
                <td></td>
                <td><s:property value="getNombreClase(t_NOTCABPK.claMov)"/></td>
                <td><s:property value="codFlu"/></td>
                <td><s:property value="1000000+t_NOTCABPK.numMov" /></td> 
                <td><s:property value="tipMov.nomTipMov"/></td> 
                <td><s:property value="getNombreAlmacen(t_NOTCABPK.codAlm)"/></td>
                <td><s:property value="numPed"/></td>
                <td><s:date name="fecDoc" format="dd-MM-yyyy" /></td>                    
                <td><s:property value="(estadoId == 1 ? 'ACTIVA' : 'ANULADA')"/></td> 
                    <td align="center">
                        <a class="iconEdit" href='editaNota.action?num=<s:property value="t_NOTCABPK.numMov"/>&alm=<s:property value="t_NOTCABPK.codAlm"/>&cla=<s:property value="t_NOTCABPK.claMov"/> '>
                    </td>
                    <td align="center">
                        <a class="iconNull" href='procesaBorrar.action??num=<s:property value="t_NOTCABPK.numMov"/>&alm=<s:property value="t_NOTCABPK.codAlm"/>&cla=<s:property value="t_NOTCABPK.claMov"/> '>
                    </td>                
                    <td align="center">
                        <a class="iconPdf"  target= "_blank" href='<c:out value="${pageContext.request.contextPath}"/>/PdfServletGuia?num=<s:property value="t_NOTCABPK.numMov"/>&alm=<s:property value="t_NOTCABPK.codAlm"/>&cla=<s:property value="t_NOTCABPK.claMov"/> '>
                    </td>                
                
                </tr>
            </s:iterator>
        </tbody>                        
        </table>              
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">
        function nuevo(){
            location.replace("editaNota.action");
        }
        function cancelar(){
            document.location.href='<c:out value="${pageContext.request.contextPath}" />/turn.jsp';
        }
        function listaNota(par1,par2,par3)  {
            if(confirm("La nota sera anulada !  \n \n Desea continuar ..... ?")) { 
                 location.replace('listaNotaAlmacen.jsp?num='+par1+'&alm='+par2+'&cla='+par3);
            }
        }        
        function imprimeNota(par1,par2,par3)  {
            document.location.href='<c:out value="${pageContext.request.contextPath}"/>/PdfServletGuia?num='+par1+'&alm='+par2+'&cla='+par3;
        }        
    </script>
    </html>
