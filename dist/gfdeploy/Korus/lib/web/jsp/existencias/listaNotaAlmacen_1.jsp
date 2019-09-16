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
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>


<%@include file="/WEB-INF/jspf/sesion.jspf" %>

<%@page pageEncoding="ISO-8859-1"  contentType="text/html" %>
<%@page import="java.util.*" %>
<%@page import="fw1war.existencias.NotaAlmacen" %>

<jsp:useBean id="nota"    scope="request" class= "fw1war.existencias.NotaAlmacen" />
<jsp:useBean id="mensaje" scope="request" class= "java.lang.String" />

<c:if test="${param.resultadoEditar=='1'}" >
    <c:set var="mensaje" value="El registro fue agregado." />
</c:if>
<c:if test="${param.resultadoEditar=='2'}" >
    <c:set var="mensaje" value="El registro fue modificado." />
</c:if>
<% nota.cargaEditar(request, response, session);%>
<c:if test="${not empty param.num }" >
    <% nota.procesaAnular(request, response, session);%>
</c:if>

<f:view>
    <html>
     <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
    </head>
    <%@ include file="/WEB-INF/jspf/paginaCabecera.jspf" %>        
    <body>  
        <center><h2>Nota de Almacén</h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font></center><br>
        <center><input type="button" id="btn_nuevo"  name="btn_nuevo" value="NUEVO"  onclick='nuevo()' style="color: blue;" >
        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;"></center><br>
        <center><table id="my-table-sorter" class="tablesorter" border=1 style="width: 90%" > 
         <thead> 
            <tr  class='tabla_simple_cabecera' >
                <th align="center" width="5%" >&nbsp;</th>                
                <th align="center" width="8%" class="filter-select" >Clase</th>
                <th align="center" width="6%"  class="filter-select" >Serie</th>
                <th align="center" width="7%" >Número</th>
                <th align="center" width="35%" class="filter-select" >Almacen</th>
                <th align="center" width="5%" class="filter-select" >Pedido</th>                
                <th align="center" width="20%" class="filter-select" >Tipo</th>
                <th align="center" width="15%" class="filter-select" >Fecha</th>
                <th align="center" width="14%" class="filter-select" >Estado</th>
                <th align="center">&nbsp;</th>
                <th align="center">&nbsp;</th>
                <th align="center">&nbsp;</th>
            </tr>
         </thead> 
         <tbody> 
            <c:forEach var="row" items="${nota.notas}">
                <c:set var="num" value="${1000000+row.t_NOTCABPK.numMov}"/>
                <tr>
                <td></td>
                <td><c:out value="${nota.getNombreClase(row.t_NOTCABPK.claMov)}"/></td> 
                <td><c:out value="${row.codFlu}"/></td> 
                <td><fmt:formatNumber type="number"  pattern="######"  maxIntegerDigits="6" value="${num}" /></td> 
<%-- 
                <td><c:out value="${nota.getNumNota(row.t_NOTCABPK.codAlm, row.t_NOTCABPK.numMov)}"/></td> 
                <td><c:out value="${nota.getNumNota(nota.notaCab.t_NOTCABPK.codAlm, nota.notaCab.t_NOTCABPK.numMov)}"/></td> 
                <td><c:out value="${row.t_NOTCABPK.codAlm}"/>-<c:out value="${row.t_NOTCABPK.numMov}"/></td> 
--%> 
                <td><c:out value="${nota.getNombreAlmacen(row.t_NOTCABPK.codAlm)}"/></td>                 
                <td><c:out value="${row.numPed}"/></td> 
                <td><c:out value="${row.tipMov.nomTipMov}"/></td> 
                <td><fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${row.fecDoc}" pattern="dd-MM-yyyy"/></td>
                <td><c:out value="${ (row.estadoId == 1) ? 'ACTIVA' : 'ANULADA'}"/></td>                 
                <td>
                    <a href='editaNotaAlmacen.jsp?num=<c:out value="${row.t_NOTCABPK.numMov}"/>&alm=<c:out value="${row.t_NOTCABPK.codAlm }"/>&cla=<c:out value="${row.t_NOTCABPK.claMov}"/> '>
                    <img src='<c:out value="${pageContext.request.contextPath}"/>/images/01b-mas.gif' height="16" width="16" />
                    </a>
                </td>           
                <td>
                    <a target= "_blank" href='<c:out value="${pageContext.request.contextPath}"/>/PdfServletGuia?num=<c:out value="${row.t_NOTCABPK.numMov}"/>&alm=<c:out value="${row.t_NOTCABPK.codAlm }"/>&cla=<c:out value="${row.t_NOTCABPK.claMov}"/> '>
                    <img src='<c:out value="${pageContext.request.contextPath}"/>/images/pdf.gif' height="16" width="16" />
                    </a>
                </td>           
                <td align="center" >
                    <img src='<c:out value="${pageContext.request.contextPath}"/>/images/delete.png' height="16" width="16"
                    onclick='listaNota(<c:out value="${row.t_NOTCABPK.numMov}"/>,"<c:out value="${row.t_NOTCABPK.codAlm }"/>","<c:out value="${row.t_NOTCABPK.claMov}"/>")'>                
                </tr>
            </c:forEach>
        </tbody>                        
        </table>              
        <%@ include file="/WEB-INF/jspf/paginaPie.jspf" %>
    </body>
    <script type="text/javascript">
        function nuevo(){
            location.replace("editaNotaAlmacen.jsp");
        }
        function cancelar(){
            document.location.href='<c:out value="${pageContext.request.contextPath}" />/index.jsp';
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
</f:view>
