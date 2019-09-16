<%-- 
    Documento  : listaOpcion
    Clase      : fw1war.mantenimiento.Opcion
    Variable   : opcion
    Items      : opcions
    URL        : editaOpcion.jsp
    Id         : opcionId
    Created on : 19/07/2013, 07:38:01 PM
    Author     : Mario 
--%> 
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="general" uri="/WEB-INF/tlds/general"  %>
<%@taglib prefix="generalFiles" uri="/WEB-INF/tlds/generalFiles"  %>
<%@page pageEncoding="ISO-8859-1" contentType="text/html" %>
<%@page import="java.util.*" %>
<jsp:useBean id="procesaGrafico"  scope="request" class= "fw1war.graficos.ConteoCasos" />

<% procesaGrafico.cargaEditar(request, response, session);%>

<html>
    <head>
        <%@ include file="/WEB-INF/jspf/head.jspf" %>
        <%@ include file="/WEB-INF/jspf/js.jspf" %>
        <%@ include file="/WEB-INF/jspf/css.jspf" %>
        <script type="text/javascript" src='<c:out value="${pageContext.request.contextPath}" />/Charts/FusionCharts.jqueryplugin.js' ></script>
        <script type="text/javascript" src='<c:out value="${pageContext.request.contextPath}" />/Charts/FusionCharts.js' ></script>
        <script type="text/javascript" src='<c:out value="${pageContext.request.contextPath}" />/Charts/jquery.min.js' ></script>

    </head>
    <body>
    <center>        
    <table border="0" style="Background-color: #FFFFFF; border-collapse: separate; border-spacing:60px">
        <tr>
        <td >
            <div id="dibujo2" >
            <script language="JavaScript"> 
                  var chart2= new FusionCharts("<c:out value='${pageContext.request.contextPath}' />/Charts/Pie3D.swf","ChartId","640","640","0","0");
                  chart2.setDataXML("<%=procesaGrafico.dibujo2()%>"); 
                  chart2.render("dibujo2");
            </script>
            </div>
        <td  align="left"  style="vertical-align:middle"> 
            <table border="1"  width="100%">
            <td  align="center"  colspan="2" style="font-size:18px; font-weight: bold; background-color: #F6F6F6; " >Situación</td>    
            <c:forEach items="${procesaGrafico.tabla2}" var="entry">
                    <tr><td>
                            <a href='listaConsulta.jsp?del=<c:out value="${procesaGrafico.del}"/>&al=<c:out value="${procesaGrafico.al}"/>&filtro2=<c:out value="${entry.key}"/>' 
                            target='body' ><c:out value="${entry.key}"/></a>
                    <td>
                    <a><c:out value="${entry.value}"/></a>
            </c:forEach>                          
            </table> 

        </tr>
        <tr>
        <td>                  
            <div id="dibujo5" >
            <script language="JavaScript"> 
                  var chart5= new FusionCharts("<c:out value='${pageContext.request.contextPath}' />/Charts/Pie3D.swf","ChartId","640","640","0","0");
                  chart5.setDataXML("<%=procesaGrafico.dibujo5()%>"); 
                  chart5.render("dibujo5");
            </script>
            </div>
        <td  align="left"  style="vertical-align:middle">                  
            <table border="1"  width="100%">
            <td  align="center"  colspan="2" style="font-size:18px; font-weight: bold; background-color: #F6F6F6; " >Brand</td>    
            <c:forEach items="${procesaGrafico.tabla5}" var="entry">
                    <tr><td>
                            <a href='listaConsulta.jsp?del=<c:out value="${procesaGrafico.del}"/>&al=<c:out value="${procesaGrafico.al}"/>&filtro5=<c:out value="${entry.key}"/>' 
                            target='body' ><c:out value="${entry.key}"/></a>
                    <td>
                    <a><c:out value="${entry.value}"/></a>
            </c:forEach>                          
            </table>  
        </tr>
        <tr>
        <td>                  
            <div id="dibujo3" >
            <script language="JavaScript"> 
                  var chart3= new FusionCharts("<c:out value='${pageContext.request.contextPath}' />/Charts/Pie3D.swf","ChartId","640","640","0","0");
                  chart3.setDataXML("<%=procesaGrafico.dibujo3()%>"); 
                  chart3.render("dibujo3");
            </script>
            </div>
        <td  align="left"  style="vertical-align:middle">                  
            <table border="1"  width="100%">
            <td  align="center"  colspan="2" style="font-size:18px; font-weight: bold; background-color: #F6F6F6; " >Place</td>    
            <c:forEach items="${procesaGrafico.tabla3}" var="entry">
                    <tr><td>
                            <a href='listaConsulta.jsp?del=<c:out value="${procesaGrafico.del}"/>&al=<c:out value="${procesaGrafico.al}"/>&filtro3=<c:out value="${entry.key}"/>' 
                            target='body' ><c:out value="${entry.key}"/></a>
                    <td>
                    <a><c:out value="${entry.value}"/></a>
            </c:forEach>
            </table>  
        </tr>
        <tr>
        <td>                  
            <div id="dibujo1" >
            <script language="JavaScript"> 
                  var chart1= new FusionCharts("<c:out value='${pageContext.request.contextPath}' />/Charts/Pie3D.swf","ChartId","640","640","0","0");
                  chart1.setDataXML("<%=procesaGrafico.dibujo1()%>"); 
                  chart1.render("dibujo1");
            </script>
            </div>
        <td  align="left"  style="vertical-align:middle">                  
            <table border="1" width="100%" >
            <td  align="center"  colspan="2" style="font-size:18px; font-weight: bold; background-color: #F6F6F6; " >Categoria</td>    
            <c:forEach items="${procesaGrafico.tabla1}" var="entry">
                    <tr><td>
                            <a href='listaConsulta.jsp?del=<c:out value="${procesaGrafico.del}"/>&al=<c:out value="${procesaGrafico.al}"/>&filtro1=<c:out value="${entry.key}"/>' 
                            target='body' ><c:out value="${entry.key}"/></a>
                    <td>
                    <a><c:out value="${entry.value}"/></a>
            </c:forEach>                          
            </table>  
        <tr>
        <td>                  
            <div id="dibujo4" >
            <script language="JavaScript"> 
                  var chart4= new FusionCharts("<c:out value='${pageContext.request.contextPath}' />/Charts/Pie3D.swf","ChartId","640","640","0","0");
                  chart4.setDataXML("<%=procesaGrafico.dibujo4()%>"); 
                  chart4.render("dibujo4");
            </script>
            </div>
        <td  align="left"  style="vertical-align:middle">                  
            <table border="1" width="100%" >
            <td  align="center"  colspan="2" style="font-size:18px; font-weight: bold; background-color: #F6F6F6; " >Room</td>    
            <c:forEach items="${procesaGrafico.tabla4}" var="entry">
                    <tr><td>
                            <a href='listaConsulta.jsp?del=<c:out value="${procesaGrafico.del}"/>&al=<c:out value="${procesaGrafico.al}"/>&filtro4=<c:out value="${entry.key}"/>' 
                            target='body' ><c:out value="${entry.key}"/></a>
                    <td>
                    <a><c:out value="${entry.value}"/></a>
            </c:forEach>                          
            </table>  
        </tr>
        <tr>
        <td>                  
            <div id="dibujo6" >
            <script language="JavaScript"> 
                  var chart6= new FusionCharts("<c:out value='${pageContext.request.contextPath}' />/Charts/Pie3D.swf","ChartId","640","640","0","0");
                  chart6.setDataXML("<%=procesaGrafico.dibujo6()%>"); 
                  chart6.render("dibujo6");
            </script>
            </div>
        <td  align="left"  style="vertical-align:middle">                  
            <table border="1" width="100%" >
            <td  align="center"  colspan="2" style="font-size:18px; font-weight: bold; background-color: #F6F6F6; " >Responsable</td>    
            <c:forEach items="${procesaGrafico.tabla6}" var="entry">
                    <tr><td>
                            <c:out value="${entry.key}"/></a>
                    <td>
                    <a><c:out value="${entry.value}"/></a>
            </c:forEach>                          
            </table>  
        </tr>
    </table>  
    </body>
    
    <script type="text/javascript">
        function cancelar(){
               location.replace('<c:out value="${pageContext.request.contextPath}" />/turn.jsp');
        }

         //In this example, we'll show you how to plot and update charts on the
         //client side. Here, we first store our data (to be plotted) in client side
         //JavaScript arrays. This data is hard-coded in this example. However,
         //in your applications, you can build this JavaScript arrays with live
         //data using server side scripting languages. Or, you can make AJAX calls
         //to get this data live.
   
         //We store all our data in an array data. It contains data for three Products
         //for 3 quarters. The first column of each array contains the product Name.
         //Thereafter 4 columns contain data for 4 quarters.
         var data = new Array();
         //Data for each product
         data[0] = new Array("Product A",659400,465400,764500,650500);
         data[1] = new Array("Product B",546300,436500,546500,332500);
         data[2] = new Array("Product C",657600,564600,348600,436600);
         data[3] = new Array("Product D",436500,765700,453900,326400);
         //Flag indicating whether our chart has loaded
         var chartLoaded = false;
         /**
         * FC_Rendered method is invoked when the chart has completed rendering for the first time.
         * It's a pre-defined method name. 
         *      @param  domId   Dom ID of the chart object
         */
         function FC_Rendered(domId){ 
            //It is in this method that you can update chart's data using JS methods.
            //Check if this is the chart that we want to update
            if (domId=="chart1Id"){ 
               //Yes - it is.
               //Enable the form now, as the chart has loaded
               this.document.productSelector.disabled = false;
               //Set chartLoaded flag to true
               chartLoaded = true;
               //Get reference to chart object using Dom ID
               var chartObj = getChartFromId(domId);
               //Update its XML - set animate Flag to true
               chartObj.setXMLData(generateXML(true));
            } 
            return true; 
         }         
         /**
         * updateChart method is called, when user changes any of the checkboxes.
         * Here, we generate the XML data again and build the chart. 
         *      @param  domId   domId of the Chart
         */
         function updateChart(domId){ 
            //Update only if chart has loaded
            if (chartLoaded){
               //Get reference to chart object using Dom ID
               var chartObj = getChartFromId(domId);
               //Update its XML - set animate Flag from AnimateChart checkbox in form
               chartObj.setXMLData(generateXML(this.document.productSelector.AnimateChart.checked));
            }
         }
         /**
         * generateXML method returns the XML data for the chart based on the
         * checkboxes which the user has checked.
         *      @param  animate         Boolean value indicating to  animate the chart.
         *      @return                         XML Data for the entire chart.
         */ 
         function generateXML(animate){ 
            //Variable to store XML
            var strXML;
            //<chart> element
            //Added animation parameter based on animate parameter 
            //Added value related attributes if show value is selected by the user
            strXML = "<chart caption='Product Wise Sales' formatNumberScale='0' numberPrefix='$'
            animation='" + ((animate==true)?"1":"0") + "' " + ((this.document.productSelector.ShowValues.checked==true)?
            (" showValues='1' rotateValues='1' placeValuesInside='1' "):(" showValues='0' ")) + ">";
            //Store <categories> and child <category> elements
            strXML = strXML + "<categories><category label='Quarter 1' /><category label='Quarter 2' /><category label='Quarter 3' />
            <category label='Quarter 4' /></categories>";
            
           //Based on the products for which we've to generate data, generate XML 
            strXML = (this.document.productSelector.ProductA.checked==true)?(strXML + getProductXML(0)):(strXML);
            strXML = (this.document.productSelector.ProductB.checked==true)?(strXML + getProductXML(1)):(strXML);
            strXML = (this.document.productSelector.ProductC.checked==true)?(strXML + getProductXML(2)):(strXML);
            strXML = (this.document.productSelector.ProductD.checked==true)?(strXML + getProductXML(3)):(strXML); 
   
            //Close <chart> element;
            strXML = strXML + "</chart>";
   
            //Return data
            return strXML; 
         }
         /**
         * getProductXML method returns the <dataset> and <set> elements XML for
         * a particular product index (in data array). 
         *      @param  productIndex    Product index (in data array)
         *      @return                                 XML Data for the product.
         */
         function getProductXML(productIndex){ 
             var productXML;
             //Create <dataset> element 
             productXML = "<dataset seriesName='" + data[productIndex][0] + "' >"; 
             //Create set elements
             for (var i=1; i<=4; i++){
                productXML = productXML + "<set value='" + data[productIndex][i] + "' />";
             }
             //Close <dataset> element
             productXML = productXML + "</dataset>";
             //Return 
             return productXML; 
         }

        function toggleValues(chartId)
                {
                   // get chart reference
                  var chartReference = FusionCharts(chartId); 
                  // toggle present showValues status
                  var toggledShowValues = 1* ( !( chartReference.getChartAttribute("showValues")==1 ) );
                    // set toggled value for showValues
                    chartReference.setChartAttribute( "showValues" , toggledValue ); 
                }
    </script>
    
</html>
