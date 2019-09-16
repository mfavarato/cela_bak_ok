<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="modulo"%>
<%@attribute name="opcion"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function modulo(elemento){
      //opciones
        document.forms[0].elements["cmb_opcion_opcion"].disabled=false;
        
        var cmb_opcion_modulo=elemento.name;       
        var cmb_opcion_opcion='${opcion}';
        
        var url = '../utiles/opcions.jsp'; 
        var pars = 'ModuloId='+elemento.value; 
        // perfecto
        
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });        
        for (i = 0; i < jsonContent.opcions.length; i++) {    
            document.getElementById(cmb_opcion_opcion).options[i+1]=new Option(jsonContent.opcions[i].Descripcion, jsonContent.opcions[i].OpcionId , false, false);
        }
        }
</script>