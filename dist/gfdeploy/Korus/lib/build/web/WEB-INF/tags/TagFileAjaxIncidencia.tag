<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="categoria"%>
<%@attribute name="incidencia"%>
<%@attribute name="tipo"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function incidencia(elemento){
        document.forms[0].elements["cmb_incidencia"].value=null;
        //incidencias
        var cmb_categoria=elemento.value;    
        var cmb_incidencia='${incidencia}';
        var cmb_tipo='${tipo}';
        
        var url = '../utiles/incidencias.jsp'; 
        var pars = 'categoriaId='+cmb_categoria;    
    // perfecto
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });        
        //document.getElementById(cmb_incidencia).options.length=1;
        document.getElementById(cmb_incidencia).innerHTML = "";
        for (i = 0; i < jsonContent.incidencias.length; i++) {    
            document.getElementById(cmb_incidencia).options[i+1]=new Option(jsonContent.incidencias[i].descripcion, jsonContent.incidencias[i].incidenciaId , false, false);
        }
        //document.getElementById(cmb_tipo).options.length=1;
        }
</script>