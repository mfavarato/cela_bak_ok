<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="estado"%>

<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function estado(){
        document.forms[0].elements["cmb_estado"].value=null;
        var cmb_estado='${estado}';
        var desde=document.getElementById("desde").value;
        var hasta=document.getElementById("hasta").value;
        
        var url = '../utiles/distinctEstado.jsp'; // tablas.getJsonEstados
        var pars = 'desde='+desde+'&hasta='+hasta;  
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });  
        for (i = 0; i < jsonContent.estados.length; i++) {  
            document.getElementById(cmb_estado).options[i+1]=new Option(jsonContent.estados[i].descripcion, jsonContent.estados[i].estadoId , false, false);            
        }
    }
        
        
        
        
        
        
</script>