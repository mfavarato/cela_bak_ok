<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="fecha"%>
<%@attribute name="responsable"%>

<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function orden(elemento){
        document.forms[0].elements["cmb_responsable"].value=null;
    // combos que se llenan
        var cmb_responsable='${responsable}';
        //opciones
        var fecprog=elemento.value;    
        var turno=document.querySelector("input[name='turno']:checked").value;
        /////
        var url = '../utiles/ordenes.jsp'; 
        var pars = 'fecprog='+fecprog+'&turno='+turno;
        // perfecto
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });  
        for (i = 0; i < jsonContent.responsables.length; i++) {  
            document.getElementById(cmb_responsable).options[i+1]=new Option(jsonContent.responsables[i].Usuario, jsonContent.responsables[i].UsuarioId , false, false);
        }
        }
</script>