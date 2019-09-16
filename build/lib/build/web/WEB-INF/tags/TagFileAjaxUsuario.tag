<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="usuario"%>
<%@attribute name="empresa"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function usuario(elemento){
        var txt_ususario=elemento.value;
        var cmb_empresa='${empresa}';
        var url = '../utiles/equipoZonal.jsp';
        var pars = 'Usuario=admin';
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars,
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });        
        document.getElementById(cmb_empresa).options.length=1;
        for (i = 0; i < jsonContent.equipoZonales.length; i++) {
            document.getElementById(cmb_empresa).options[i+1]=new Option(jsonContent.equipoZonales[i].Descripcion, jsonContent.equipoZonales[i].EquipoZonalId , false, false);
        }
    }
</script>