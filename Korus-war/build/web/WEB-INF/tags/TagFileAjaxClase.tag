<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="clase"%>
<%@attribute name="tipo"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function clase(elemento){
        //opciones
        document.forms[0].elements["cmb_tipo"].disabled=false;
     
        var cmb_clase=elemento.name;       
        var cmb_tipo='${tipo}';
        var url = '../utiles/tipos.jsp'; 
        var pars = 'claMov='+$(cmb_clase).value; 
        // perfecto
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });        
        for (i = 0; i < jsonContent.tipos.length; i++) {    
            document.getElementById(cmb_tipo).options[i+1]=new Option(jsonContent.tipos[i].nomTipMov, jsonContent.tipos[i].tipMov , false, false);
        }
        }
</script>