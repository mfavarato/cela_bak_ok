<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="tipo"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function tipo(){
        var desde=document.getElementById("desde").value;
        var hasta=document.getElementById("hasta").value;
        
        var url = '../utiles/distinctTipo.jsp'; // tablas.getJsonRooms
        var pars = 'desde='+desde+'&hasta='+hasta;  
        //alert(pars);ok
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });  
        for (i = 0; i < jsonContent.tipos.length; i++) {  
            document.getElementById("cmb_tipo").options[i+1]=new Option(jsonContent.tipos[i].descripcion, jsonContent.tipos[i].tipoId , false, false);            
        }
        }
</script>