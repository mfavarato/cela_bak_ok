<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="disa"%>
<%@attribute name="red"%>
<%@attribute name="microred"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function red(elemento){
        //microredes
        var cmb_disa='${disa}';
        var cmb_red=elemento.name;
        var cmb_microred='${microred}';
        var url = '../utiles/microred.jsp'; 
        var pars = 'DisaId='+$(cmb_disa).value+'&RedId='+$(cmb_red).value; 
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });
        
        document.getElementById(cmb_microred).options.length=1;
        for (i = 0; i < jsonContent.microredes.length; i++) {    
            document.getElementById(cmb_microred).options[i+1]=new Option(jsonContent.microredes[i].Descripcion, jsonContent.microredes[i].MicroRedId , false, false);
        }
    }
</script>