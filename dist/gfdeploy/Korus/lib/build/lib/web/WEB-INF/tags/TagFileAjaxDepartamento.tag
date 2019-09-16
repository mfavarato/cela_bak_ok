<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="departamento"%>
<%@attribute name="provincia"%>
<%@attribute name="distrito"%>
<%@attribute name="disa" required="false"%>
<%@attribute name="red" required="false"%>
<%@attribute name="microred" required="false"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function departamento(elemento){
        //provincias
        var cmb_departamento=elemento.name;       
        var cmb_provincia='${provincia}';
        var cmb_distrito='${distrito}';
        var url = '../utiles/provincias.jsp'; 
        var pars = 'DepartamentoId='+$(cmb_departamento).value; 
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });
        
        document.getElementById(cmb_provincia).options.length=1;
        for (i = 0; i < jsonContent.provincias.length; i++) {    
            document.getElementById(cmb_provincia).options[i+1]=new Option(jsonContent.provincias[i].Descripcion, jsonContent.provincias[i].ProvinciaId , false, false);
        }
        document.getElementById(cmb_distrito).options.length=1;
        
            
        //disa        
        if('${disa}'!=''){
        var cmb_disa='${disa}';
        var cmb_red='${red}';
        var cmb_microred='${microred}';
        
        url = '../utiles/disa.jsp'; 
        pars = 'DepartamentoId='+$(cmb_departamento).value; 
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });
        
        document.getElementById(cmb_disa).options.length=1;
        for (i = 0; i < jsonContent.disas.length; i++) {    
            document.getElementById(cmb_disa).options[i+1]=new Option(jsonContent.disas[i].Descripcion, jsonContent.disas[i].DisaId , false, false);
        }
        document.getElementById(cmb_red).options.length=1;
        document.getElementById(cmb_microred).options.length=1;
   
        }

        }
</script>