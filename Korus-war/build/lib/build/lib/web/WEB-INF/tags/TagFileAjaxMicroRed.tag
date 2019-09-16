<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="disa"%>
<%@attribute name="red"%>
<%@attribute name="microred"%>
<%@attribute name="centro"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function microred(elemento){
        //microredes
        
        var cmb_disa='${disa}';
        var cmb_red='${red}';
        var cmb_microred=elemento.name;
        var cmb_centro='${centro}';
        var url = '../utiles/establecimientosalud.jsp';
        var pars = 'EstablecimientoSaludId='+null+'&MicroRedId='+$(cmb_microred).value;
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars,
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            }
        });
        var ind=0;
        
        document.getElementById(cmb_centro).options.length=1;
        for (i = 0; i < jsonContent.establecimientos.length; i++) {
            if(jsonContent.establecimientos[i].DisaId==$(cmb_disa).value && jsonContent.establecimientos[i].RedId==$(cmb_red).value){
            document.getElementById(cmb_centro).options[ind+1]=new Option(jsonContent.establecimientos[i].Descripcion, jsonContent.establecimientos[i].EstablecimientoSaludId , false, false);
            ind=ind+1;
            }
        }
    }
</script>