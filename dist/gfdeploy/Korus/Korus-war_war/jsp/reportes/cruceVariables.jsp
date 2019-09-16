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

<% procesaGrafico.cargaDatos(request, response, session);%>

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
    <table border="1" style="Background-color: #FFFFFF; border-collapse: separate; border-spacing:1px">
        <tr>
        <td>Del:&nbsp;&nbsp;${procesaGrafico.del}&nbsp;&nbsp; Al:&nbsp;&nbsp;${procesaGrafico.al}
    </table>  
        
    <table border="0" style="Background-color: #FFFFFF; border-collapse: separate; border-spacing:10px">        
        <center> <input type="button" id="btn_cancelar"  name="btn_cancelar" value="CANCELAR" onclick="location.replace('consulta_general.jsp');"  style="font-size:18px; color:blue" >
        <tr>
        <td >
            <div id="dibujo7" >
            <script language="JavaScript"> 
                  var chart7= new FusionCharts("<c:out value='${pageContext.request.contextPath}' />/Charts/Pie3D.swf","ChartId","520","520","0","0");
                  chart7.setDataXML("<%=procesaGrafico.dibujo7()%>"); 
                  chart7.render("dibujo7");
            </script>
            </div>
        <td >
            <div id="dibujo7a" >
            <script language="JavaScript"> 
                  var chart7= new FusionCharts("<c:out value='${pageContext.request.contextPath}' />/Charts/column2d.swf","ChartId","520","520","0","0");
                  chart7.setDataXML("<%=procesaGrafico.dibujo7()%>"); 
                  chart7.render("dibujo7a");
            </script>
            </div>
    </table>  
    </body>
    
    <script type="text/javascript">
        function cancelar(){
               location.replace('consulta_general.jsp');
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
