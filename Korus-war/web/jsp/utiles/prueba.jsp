
<%@page contentType="text/html" pageEncoding="ISO-8859-1"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
"http://www.w3.org/TR/html4/loose.dtd">

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
        <script type="text/javascript" src="../script/prototype-1.4.0.js"></script> 
        <title>JSP Page</title>
        <script type="text/javascript"> 
function searchAddressBook()	{
  var url = 'provincias.jsp';
  var pars = 'DepartamentoId=1';
  new Ajax.Request( url, { method: 'get', parameters: pars, onComplete: showResponse });
}


// Method invoked when page receives AJAX response from REST web service 
function showResponse(originalRequest)	{
   jsonRaw = originalRequest.responseText;
   jsonContent = eval("(" + jsonRaw + ")");

   finalResponse = "<b>" + jsonContent.provincias.length + " matches found in range</b><br/>";
for (i = 0; i < jsonContent.provincias.length; i++) {
        finalResponse += "<hr/>";
        finalResponse += "<i>a:</i> " + jsonContent.provincias[i].id + "<br/>";          
        finalResponse += "<i>b:</i> " + jsonContent.provincias[i].Descripción + "<br/>";      
   }


   // Place formatted finalResponse in div element
   document.getElementById("addressBookResults").innerHTML = finalResponse;
	}
</script> 
    </head>
    <body>
        <h2>Hello World!</h2>
        <div id="addressBookResults">Please select range</div>
        <input type="button" value="boton" onclick="searchAddressBook()"/>
    </body>
</html>
