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
    <body>  
        <center><h2>Guias de Remision</h2></center>
        <center><font color=red><strong><c:out value="${mensaje}"/></strong></font><br>
        <center><input type="button" id="btn_imprimir"  name="btn_imprimir" value="IMPRIMIR"  onclick='imprimir()' style="color: blue;" >
        &nbsp;&nbsp;<input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;">
        <h2>Seleccionar todos&nbsp;&nbsp;<input type="checkbox"  onclick='checkAll(this)' > 
        <table class='tabla_formulario' border=1 cellspacing="2" style="width: 100%; font-size:24px;" > 
         <thead> 
            <tr  class='tabla_simple_cabecera' >
                <th align="center" width="6%"  >Serie</th>
                <th align="center" width="7%" >Número</th>
                <th align="center" width="7%"   >Brand</th>
                <th align="center" width="25%"  >PoS</th>
                <th align="center" width="5%"  >Pedido</th>                
                <th align="center" width="15%"  >Fecha</th>
                <th align="center" width="14%"  >Estado</th>
                <th align="center">Editar</th>
                <th align="center">Imprimir</th>
                <th align="center">Anular</th>
            </tr>
         </thead> 
         <tbody> 
            <c:forEach var="row" items="${nota.notas}">
                <c:set var="num" value="${1000000+row.t_NOTCABPK.numMov}"/>
                <tr>
                <td><c:out value="${row.codFlu}"/></td> 
                <td><fmt:formatNumber type="number"  pattern="######"  maxIntegerDigits="6" value="${num}" /></td> 
                <td><c:out value="${nota.getFloor(row.numPed)}"/></td>                                 
                <td><c:out value="${row.ptovtaId.corta}"/></td>                 
                <td><c:out value="${row.numPed}"/></td> 
                <td><fmt:formatDate type="date" dateStyle="full" timeStyle="short" value="${row.fecDoc}" pattern="dd-MM-yyyy"/></td>
                <td><c:out value="${ (row.estadoId == 1) ? 'ACTIVA' : 'ANULADA'}"/></td>                 
                <td align="center" >
                    <a href='editaNotaAlmacen.jsp?num=<c:out value="${row.t_NOTCABPK.numMov}"/>&alm=<c:out value="${row.t_NOTCABPK.codAlm }"/>&cla=<c:out value="${row.t_NOTCABPK.claMov}"/>'>
                    <img src='<c:out value="${pageContext.request.contextPath}"/>/images/Iconos/application_edit.png' height="12" width="12"  title="Editar"/>
                    </a>
                </td>           
                <td align="center" ><input type="checkbox" name="imprime"  id="imprime"   value="${row.t_NOTCABPK.numMov}"></td>           
                <td align="center" >
                    <img src='<c:out value="${pageContext.request.contextPath}"/>/images/delete.png' height="14" width="14"  title="Anular"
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
        function imprimir()  {
            guias = new Array();
            $("input[name='imprime']:checked").each(function() {
                guias.push($(this).val());
            });            
            document.location.href='<c:out value="${pageContext.request.contextPath}"/>/PdfServletGuiaPrint?imprime='+guias ;
        }
        function seleccionar(source) {
            checkboxes = document.getElementsByName('imprime');
            for(var i=0, n=checkboxes.length;i<n;i++) {
                alert(checkboxes[i].hidden);
                if(checkboxes[i].hidden != true){ //Checks if the element is hidden
                //if (checkboxes[i].is(":visible")){
                    checkboxes[i].checked = source.checked;
                }                
            }
        }
        function checkAll(source){
            var trElements = document.getElementsByTagName('tr');   // 5
            var checkboxes = document.getElementsByName('imprime'); // 3
            
            for (var row =2, rowCount = trElements.length; row < rowCount; row++) {
                if (trElements[row].offsetHeight > 0) { // This item is visible
                    //alert(row);
                    checkboxes[row-2].checked = source.checked;
                } 
            }            
        }          
    </script>
    </html>
</f:view>
