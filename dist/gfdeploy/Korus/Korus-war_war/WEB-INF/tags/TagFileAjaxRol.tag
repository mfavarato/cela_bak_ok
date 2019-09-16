<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="equipoZonal"%>
<%@attribute name="usuario"%>
<%@attribute name="rol"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function rol(elemento){
        //departamentos
       
        var cmb_rol=elemento.name;
        var cmb_usuario='${usuario}';
        var cmb_equipo_zonal='${equipoZonal}';

       document.getElementById(cmb_usuario).options.length=1;

if(document.getElementById(cmb_equipo_zonal).value!=0){
   
        var pars='EquipoZonalId='+$(cmb_equipo_zonal).value+'&RolId='+$(cmb_rol).value;
        var url = '../utiles/usuario.jsp';
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars,
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            }
        });


        for (i = 0; i < jsonContent.usuarios.length; i++) {
            document.getElementById(cmb_usuario).options[i+1]=new Option(jsonContent.usuarios[i].Usuario, jsonContent.usuarios[i].UsuarioId , false, false);
        }
}

    }


</script>