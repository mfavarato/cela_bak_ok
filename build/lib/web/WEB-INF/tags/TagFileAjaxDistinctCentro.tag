<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="centro"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function centro(){
        document.forms[0].elements["cmb_centro"].value=null;
        var cmb_centro='${centro}';
        var desde=document.getElementById("desde").value;
        var hasta=document.getElementById("hasta").value;
        
        var url = '../utiles/distinctCentro.jsp'; // tablas.getJsonCentros
        var pars = 'desde='+desde+'&hasta='+hasta;  
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });  
        for (i = 0; i < jsonContent.centros.length; i++) {  
            document.getElementById(cmb_centro).options[i+1]=new Option(jsonContent.centros[i].descripcion, jsonContent.centros[i].centroId , false, false);            
        }
        }
</script>