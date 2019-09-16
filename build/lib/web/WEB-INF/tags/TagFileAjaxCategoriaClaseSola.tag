<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="clase"%>
<%@attribute name="tipo"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function claseSola(elemento){
        //clases
        document.forms[0].elements["cmb_tipo"].value=null;
        $('#dvOcultar').show();
        //var cmb_clase=elemento.value;    
        var cmb_clase=elemento;    
        var cmb_tipo='${tipo}';
        var url = '../utiles/tipoincidente.jsp'; 
        var pars = 'claseId='+cmb_clase; 
        //alert(pars); ok
    // perfecto
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        }); 
        //alert(jsonContent.tipservs.length);
        //alert(jsonContent.tipo[0].descripcion);
        //document.getElementById(cmb_tipo).options.length=1;
        document.getElementById(cmb_tipo).innerHTML = "";
        for (i = 0; i < jsonContent.tipservs.length; i++) {    
            document.getElementById(cmb_tipo).options[i+1]=new Option(jsonContent.tipservs[i].descripcion, jsonContent.tipservs[i].tipServId , false, false);
        }
        }
</script>