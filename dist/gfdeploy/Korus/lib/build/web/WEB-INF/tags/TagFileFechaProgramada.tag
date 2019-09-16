<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="fecha"%>
<%@attribute name="responsable"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function valida(elemento){
        //document.forms[0].elements["cmb_clase"].value=null;
        document.forms[0].elements["cmb_tipo"].value=null;
        //clases
        var fecha=elemento.value;    
        var resp='${responsable}';
        
        var url = '../utiles/fechaProgramada.jsp';       
        var pars = 'responsable='+$(resp).value+'&fecprog='+$(fecha).value; 
    // perfecto
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });        
        //document.getElementById(cmb_clase).options.length=1;
        for (i = 0; i < jsonContent.clases.length; i++) {    
            document.getElementById(cmb_clase).options[i+1]=new Option(jsonContent.clases[i].descripcion, jsonContent.clases[i].claseId , false, false);
        }
        //document.getElementById(cmb_tipo).options.length=1;
        }
</script>