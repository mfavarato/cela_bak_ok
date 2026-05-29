<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="centro"%>
<%@attribute name="floor"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function room(elemento){
        var cmb_floor='${floor}';
        var centroId=${centro}.value;
        var url = '../utiles/floors.jsp'; 
        var pars = 'centroId='+centroId+'&roomId='+elemento.value;
    // perfecto
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        }); 
        document.getElementById(cmb_floor).innerHTML = "";        
        document.getElementById(cmb_floor).options[0]=new Option('--TODOS--', 0 , false, false);        
        for (i = 0; i < jsonContent.floors.length; i++) {  
            document.getElementById(cmb_floor).options[i+1]=new Option(jsonContent.floors[i].descripcion, jsonContent.floors[i].floorId , false, false);
        }
        }
</script>