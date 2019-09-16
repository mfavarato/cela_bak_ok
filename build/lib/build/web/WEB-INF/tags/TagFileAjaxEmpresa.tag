<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="equipoZonal"%>
<%@attribute name="usuario"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function empresa(elemento){
        //departamentos

        var txt_usuario='${usuario}';
        var cmb_empresa='${equipoZonal}';

       document.getElementById(cmb_usuario).options.length=1;

if(document.getElementById(cmb_empresa).value!=0){

        var pars='EquipoZonalId='+$(cmb_empresa).value;
        var url = '../utiles/equipoZonal.jsp';
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars,
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            }
        });


        for (i = 0; i < jsonContent.usuarios.length; i++) {
            document.getElementById(txt_usuario).options[i+1]=new Option(jsonContent.usuarios[i].Usuario, jsonContent.usuarios[i].UsuarioId , false, false);
        }
}

    }
</script>