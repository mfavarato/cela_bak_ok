
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="categoria"%>
<%@attribute name="clase"%>
<%@attribute name="tipo"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function categoria(elemento){
        document.forms[0].elements["cmb_clase"].value=null;
        //clases
        var cmb_categoria=elemento.name;    
        var cmb_clase='${clase}';
        var cmb_tipo='${tipo}';
        
        var url = '../utiles/clases.jsp'; 
        var pars = 'categoriaId='+elemento.value;     
    // perfecto
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });        
        //document.getElementById(cmb_clase).options.length=1;
        document.getElementById(cmb_clase).innerHTML = "";
        for (i = 0; i < jsonContent.clases.length; i++) {    
            document.getElementById(cmb_clase).options[i+1]=new Option(jsonContent.clases[i].descripcion, jsonContent.clases[i].claseId , false, false);
        }
        //document.getElementById(cmb_tipo).options.length=1;
        }
</script>