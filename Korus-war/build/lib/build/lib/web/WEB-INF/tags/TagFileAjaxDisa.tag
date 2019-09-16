<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="disa"%>
<%@attribute name="red"%>
<%@attribute name="microred"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function disa(elemento){
        //redes
        var cmb_disa=elemento.name;
        var cmb_red='${red}';
        var cmb_microred='${microred}';
        var url = '../utiles/red.jsp'; 
        var pars = 'DisaId='+$(cmb_disa).value; 
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });
        
        document.getElementById(cmb_red).options.length=1;
        for (i = 0; i < jsonContent.redes.length; i++) {    
            document.getElementById(cmb_red).options[i+1]=new Option(jsonContent.redes[i].Descripcion, jsonContent.redes[i].RedId , false, false);
        }
        document.getElementById(cmb_microred).options.length=1;
    }
</script>