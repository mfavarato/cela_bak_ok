<%-- 
    Document   : menu
    Created on : 25/08/2014, 11:04:30 AM
    Author     : Mario 
--%>
<%@taglib prefix="c"            uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt"          uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general"      uri="/WEB-INF/tlds/general" %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles" %>
<%@taglib prefix="fn"           uri="http://java.sun.com/jsp/jstl/functions"  %>

<%@include file="/WEB-INF/jspf/sesion.jspf" %>
<%@page pageEncoding="ISO-8859-1" contentType="text/html" %>
<%@page import="java.util.*" %>

<jsp:useBean id="mensaje" scope="request" class= "java.lang.String" />
<jsp:useBean id="tabdet"  scope="request" class= "fw1war.general.TabDet" />
<jsp:useBean id="formula"    scope="request" class= "fw1war.cosest.Formula" />
<jsp:useBean id="estrab"  scope="request" class= "fw1war.cosest.Estrab" />
<jsp:useBean id="producto"  scope="request" class= "fw1war.existencias.Producto" />
<jsp:useBean id="maemaq"    scope="request" class="fw1war.cosest.MaeMaq" />

<c:if test="${not empty param.codpro}" >
    <% formula.procesaBorrar(request, response, session);%>
</c:if>

<html>
    <head>
    <%@ include file="/WEB-INF/jspf/head.jspf" %>
    <%@ include file="/WEB-INF/jspf/js.jspf" %>
    <%@ include file="/WEB-INF/jspf/css.jspf" %>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <script type="text/javascript" src="<c:out value="${pageContext.request.contextPath}" />/js/TreeMenu.js"> </script>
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
            font-size:12px;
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
            width:12px;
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
    
<%-- 
<table id="my-table-sorter" class="tablesorter" border=1  > 
<div class="menu">
<ul id="example1">
    <li>Formula 1
      <ul>
      <li>Producto Objetivo
            <ul>
            <li><a href="">Producto Objetivo1  </a></li>
            <li><a href="">Producto Objetivo2  </a></li>
            </ul>
      </li>    
      </ul>
      <ul>
      <li>Estaciones de Trabajo
            <ul>
            <li>Estacion1  
                <ul>
                <li>Material Directo    
                    <ul>
                    <li><a href="">Material1  </a></li>
                    <li><a href="">Material2  </a></li>                
                    </ul>
                <ul>
                <li>Producto/Servicio Intermedio    
                        </li>
                        <li>Producto
                            <ul>
                            <li><a href="">Producto1  </a></li>
                            <li><a href="">Producto2  </a></li>
                            </ul>
                        </li>
                        <li>Servicio 
                            <ul>
                            <li><a href="">Servicio1  </a></li>
                            <li><a href="">Servicio2  </a></li>
                            </ul>
                        </li>
                <li>Producto Objetivo 
                    <ul>
                    <li><a href="">Producto Objetivo1  </a></li>
                    <li><a href="">Producto Objetivo2  </a></li>
                    </ul>
                </li>
                </ul>
            </li>

            <li>Estacion2
                <ul>
                <li>Material Directo    
                    <ul>
                    <li><a href="">Material1  </a></li>
                    <li><a href="">Material2  </a></li>                
                    </ul>
                </li>
                <li>Producto/Servicio Intermedio 
                    <ul>
                    <li>Producto  </li>
                            <ul>
                            <li><a href="">Producto1  </a></li>
                            <li><a href="">Producto2  </a></li>                
                            </ul>
                    <li>Servicio  </li>
                            <ul>
                            <li><a href="">Servicio1  </a></li>
                            <li><a href="">Servicio2  </a></li>                
                            </ul>
                    </ul>
                </li>
                <li>Producto Objetivo 
                    <ul>
                    <li><a href="">Producto Objetivo1  </a></li>
                    <li><a href="">Producto Objetivo2  </a></li>
                    </ul>
                </li>
                </ul>
            </li>    
            </ul>
      </li>    
      </ul>
    </li>      
</ul>
<script type="text/javascript">make_tree_menu('example1');</script>
</div class="menu">
</table>
--%>

<body>
<%@ include file="/WEB-INF/jspf/paginaCabecera.jspf" %>
    <center><h2> CPT-Configuracion de Productos Terminados </h2>
    <input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick='cancelar()' style="color: red;"><br><br>        
    <a href='editaFormula.jsp'>
    <input type="button" value=" Producto Principal - Proceso Produccion" />
    </a>
            <center>
            <div class="menu">            
            <li>
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type="checkbox"  onclick='despliegaTodo(this.checked)'>&nbsp;&nbsp;Despliega todo
            <ul id="formulas">
            <c:forEach  items="${formula.t_stdformulas}" var="formula" >
            <li class="nivel1">
                    <table>
                    <tr>
                    <td width="100" >
                        <a href='editaFormula.jsp?titulo=<c:out value="${titulo.titulo}"/>&cod=<c:out value="${formula.t_StdFormulaPK.codprod}"/>&ver=<c:out value="${formula.t_StdFormulaPK.codVerFormu}"/>'>                    
                            ${formula.t_StdFormulaPK.codprod}&nbsp;-&nbsp;v${formula.t_StdFormulaPK.codVerFormu}
                        </a>
                    <td width="600" >${producto.getNombre(formula.t_StdFormulaPK.codprod)}
                    </tr>
                    </table>
            <c:set target="${estrab}" property="codpro" value="${formula.t_StdFormulaPK.codprod}"/>
            <c:set target="${estrab}" property="codver" value="${formula.t_StdFormulaPK.codVerFormu}"/>        
            <c:set target="${estrab}" property="estrab" value="00000"/>        
            <c:if test="${(empty estrab.t_stdestrabs) and estrab.PuedeBorrar(estrab.codpro, estrab.codver)  }">     
                            &nbsp;&nbsp;<img src="../../images/delete.png" height="16" width="16"  onclick='listaFormula("<c:out value='${formula.t_StdFormulaPK.codprod}'/>",  <c:out value="${formula.t_StdFormulaPK.codVerFormu}"/>  )'>
            </c:if>
            <ul>
                <%-- Primer nivel --%>                            
                <li class="nivel1"><a href='editaPO.jsp?estrab=<c:out value="${estrab.estrab}"/>&codpro=<c:out value="${estrab.codpro}"/>&codver=<c:out value="${estrab.codver}"/>'>
                Lista Producto Objetivo</a>
                <ul>
                <c:forEach var="row" items="${estrab.t_stdpos}">
                    <li class="nivel2"><a href='editaPO.jsp?codpro=<c:out value="${row.t_StdProdPK.ESTRABFORMULAcodprod}"/>&codver=<c:out value="${row.t_StdProdPK.ESTRABFORMULAcodVerFormu}"/>&mdCodpro=<c:out value="${row.t_StdProdPK.codprod}"/>  '>
                       ${row.t_StdProdPK.codprod}-${estrab.getNombreProducto(row.t_StdProdPK.codprod)} </a>
                       &nbsp;&nbsp;<img src="../../images/delete.png" height="16" width="16"  onclick=' listaPO("<c:out value='${row.t_StdProdPK.ESTRABFORMULAcodprod}'/>",<c:out value="${row.t_StdProdPK.ESTRABFORMULAcodVerFormu}"/>,"<c:out value='${row.t_StdProdPK.codprod}'/>") '>
                    </li> 
                </c:forEach>
                </ul>
                <%-- Primer nivel --%> 
                
                
                <li class="nivel1"><a href='editaEstrab.jsp?codpro=<c:out value="${formula.t_StdFormulaPK.codprod}"/>&codver=<c:out value="${formula.t_StdFormulaPK.codVerFormu}"/>'>
                Lista Etapa del proceso-Estacion de Trabajo</a>
                <ul>                
                <c:forEach var="row" items="${estrab.t_stdestrabs}">
                    <li class="nivel2">&nbsp;&nbsp;${tabdet.getNomEtapa(row.codETAPA)}&nbsp;-&nbsp; <a href='editaEstrab.jsp?estrab=<c:out value="${row.t_StdEstrabPK.id}"/>&codpro=<c:out value="${row.t_StdEstrabPK.FORMULAcodprod}"/>&codver=<c:out value="${row.t_StdEstrabPK.FORMULAcodVerFormu}"/>'>
                    ${estrab.getNombreEstacion(row.t_StdEstrabPK.id)}</a>                    
                    <c:set target="${estrab}" property="estrab"    value="${row.t_StdEstrabPK.id}"/>                    
                    <c:if test="${(empty estrab.t_stdmds) and (empty estrab.t_stdpis)}">     
                        &nbsp;&nbsp;<img src="../../images/delete.png" height="16" width="16"  onclick='listaEstrab(<c:out value="${row.t_StdEstrabPK.id}"/>, "<c:out value='${row.t_StdEstrabPK.FORMULAcodprod}'/>",  <c:out value="${row.t_StdEstrabPK.FORMULAcodVerFormu}"/>  )'>
                    </c:if>
                    <ul>
                            <li>&nbsp;&nbsp;<a href='editaMD.jsp?estrab=<c:out value="${estrab.estrab}"/>&codpro=<c:out value="${row.t_StdEstrabPK.FORMULAcodprod}"/>&codver=<c:out value="${row.t_StdEstrabPK.FORMULAcodVerFormu}"/>'>
                            Lista Material Directo</a>
                            <ul>
                                <c:forEach var="row" items="${estrab.t_stdmds}">                                                                                                                                                                                                                                                                                                                                
                                    <li class="nivel3"><a href='editaMD.jsp?estrab=<c:out value="${row.t_StdMdpiPK.ESTRABid}"/>&codpro=<c:out value="${row.t_StdMdpiPK.ESTRABFORMULAcodprod}"/>&codver=<c:out value="${row.t_StdMdpiPK.ESTRABFORMULAcodVerFormu}"/>&mdCodpro=<c:out value="${row.t_StdMdpiPK.MDcodprod}"/>  '>
                                    ${row.t_StdMdpiPK.MDcodprod}-${estrab.getNombreProducto(row.t_StdMdpiPK.MDcodprod)} </a>
                                    &nbsp;&nbsp;<img src="../../images/delete.png" height="16" width="16"  onclick='listaMD(<c:out value="${row.t_StdMdpiPK.ESTRABid}"/>,"<c:out value='${row.t_StdMdpiPK.ESTRABFORMULAcodprod}'/>",<c:out value="${row.t_StdMdpiPK.ESTRABFORMULAcodVerFormu}"/>,"<c:out value='${row.t_StdMdpiPK.MDcodprod}'/>")'>
                                    </li> 
                                </c:forEach>
                            </ul>
                            </li>
                            
                            <li>&nbsp;&nbsp<a href='editaPI.jsp?estrab=<c:out value="${estrab.estrab}"/>&codpro=<c:out value="${estrab.codpro}"/>&codver=<c:out value="${estrab.codver}"/>'>
                            Lista Producto Intermedio</a>
                            <ul>
                                <c:forEach var="row" items="${estrab.t_stdpis}">                                                                                                                                                                                                                                                                                                                                
                                    <li class="nivel3"><a href='editaPI.jsp?estrab=<c:out value="${row.t_StdMdpiPK.ESTRABid}"/>&codpro=<c:out value="${row.t_StdMdpiPK.ESTRABFORMULAcodprod}"/>&codver=<c:out value="${row.t_StdMdpiPK.ESTRABFORMULAcodVerFormu}"/>&mdCodpro=<c:out value="${row.t_StdMdpiPK.MDcodprod}"/>&mdCodver=<c:out value="${row.t_StdMdpiPK.MDcodVerFormu}"/>  '>
                                     ${row.t_StdMdpiPK.MDcodprod}-${estrab.getNombreProducto(row.t_StdMdpiPK.MDcodprod)}&nbsp;&nbsp;v.${row.t_StdMdpiPK.MDcodVerFormu} </a>
                                     &nbsp;&nbsp;<img src="../../images/delete.png" height="16" width="16"  onclick=' listaPI(<c:out value="${row.t_StdMdpiPK.ESTRABid}"/>,"<c:out value='${row.t_StdMdpiPK.ESTRABFORMULAcodprod}'/>",<c:out value="${row.t_StdMdpiPK.ESTRABFORMULAcodVerFormu}"/>   ,"<c:out value='${row.t_StdMdpiPK.MDcodprod}'/>" ,<c:out value="${row.t_StdMdpiPK.MDcodVerFormu}"/> )'>
                                   </li> 
                                </c:forEach>
                            </ul>
                    </ul>
                    </li>                    
                </c:forEach>
                </ul>
                    
            </ul>
            </li>                    
            </c:forEach>        
            </ul>
            <script type="text/javascript">make_tree_menu('formulas');</script>
            </div class="menu">
</body>

    <script type="text/javascript">
        
        function despliegaTodo(activa)  {
            if(activa==1) {
                TreeMenu.show_all('formulas')
            } else {
                TreeMenu.hide_all('formulas')
            }
        }
        function cancelar(){
           /* location.replace('listaPI.jsp?estrab=<c:out value="${pi.t_stdmd.t_StdMdpiPK.ESTRABid}"/>&codpro=<c:out value="${pi.t_stdmd.t_StdMdpiPK.ESTRABFORMULAcodprod}"/>&codver=<c:out value="${pi.t_stdmd.t_StdMdpiPK.ESTRABFORMULAcodVerFormu}"/>'); */
            location.replace('<c:out value="${pageContext.request.contextPath}" />/index.jsp');
        }
        
        function nuevaFormula()  {
             location.replace('editaFormula.jsp');
        }
        
        
        function nuevaEstrab(codpro,codver)  {
             location.replace('editaEstrab.jsp?codpro='+codpro+'&codver='+codver);
        }
        
        
        function nuevoMD(estrab,codpro,codver)  {
             location.replace('editaMD.jsp?estrab='+estrab+'&codpro='+codpro+'&codver='+codver);
        }
        
        function nuevoPI(estrab,codpro,codver)  {    
             location.replace('editaPI.jsp?estrab='+estrab+'&codpro='+codpro+'&codver='+codver);
        }
        
        function nuevoPO(estrab,codpro,codver)  {
             location.replace('editaPO.jsp?estrab='+estrab+'&codpro='+codpro+'&codver='+codver);
        }
        


        function editaMD(estrab,codpro,codver,mdcodpro)  {
                 location.replace('editaMD.jsp?estrab='+estrab+'&codpro='+codpro+'&codver='+codver+'&mdCodpro='+mdcodpro);
        }
        function listaFormula(codpro,codver)  {
            if(confirm("La formula sera eliminada !  \n \n Desea continuar ..... ?")) { 
                 location.replace('listaFormula.jsp?codpro='+codpro+'&codver='+codver);
            }
        }
        function listaMD(estrab,codpro,codver,mdcodpro)  {
            if(confirm("El Material Directo será eliminado !  \n \n Desea continuar ..... ?")) { 
                 location.replace('listaMD.jsp?estrab='+estrab+'&codpro='+codpro+'&codver='+codver+'&mdCodpro='+mdcodpro);
            }
        }
        function listaMOD(estrab,codpro,codver,codmod)  {
            if(confirm("La Mano de Obra Directa será eliminada !  \n \n Desea continuar ..... ?")) { 
                 location.replace('listaMOD.jsp?estrab='+estrab+'&codpro='+codpro+'&codver='+codver+'&codmod='+codmod);
            }
        }
        function editaPI(estrab,codpro,codver,picodpro,picodver)  {            
                 location.replace('editaPI.jsp?estrab='+estrab+'&codpro='+codpro+'&codver='+codver+'&mdCodpro='+picodpro+'&mdCodver='+picodver);
        }
        function listaPI(estrab,codpro,codver,mdcodpro,picodver)  {
            if(confirm("El Producto Intermedio será eliminado !  \n \n Desea continuar ..... ?")) { 
                 location.replace('listaPI.jsp?estrab='+estrab+'&codpro='+codpro+'&codver='+codver+'&mdCodpro='+mdcodpro+'&mdCodver='+picodver);
            }
        }
        function editaPO(estrab,codpro,codver,mdcodpro)  {
                 location.replace('editaPO.jsp?estrab='+estrab+'&codpro='+codpro+'&codver='+codver+'&mdCodpro='+mdcodpro);
        }
        function listaPO(codpro,codver,mdcodpro)  {
            if(confirm("El Producido será eliminado !  \n \n Desea continuar ..... ?")) { 
                 location.replace('listaPO.jsp?estrab='+estrab+'&codpro='+codpro+'&codver='+codver+'&mdCodpro='+mdcodpro);
            }
        }
        function listaEstrab(estrab,codpro,codver)  {
            if(confirm("La Estacion de trabajo será eliminada !  \n \n Desea continuar ..... ?")) { 
                 location.replace('listaEstrab.jsp?estrab='+estrab+'&codpro='+codpro+'&codver='+codver);
            }
        }
        function listaMAQ(estrab,codpro,codver,codmaq)  {
            if(confirm("El activo fijo de produccion será eliminado !  \n \n Desea continuar ..... ?")) { 
                 location.replace('listaMAQ.jsp?estrab='+estrab+'&codpro='+codpro+'&codver='+codver+'&codmaq='+codmaq);
            }
        }
        
    </script>
        
</html>
