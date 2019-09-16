<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="departamento"%>
<%@attribute name="provincia"%>
<%@attribute name="distrito"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function provincia(elemento){
        //distritos
        var cmb_departamento='${departamento}';
        var cmb_provincia=elemento.name;
        var cmb_distrito='${distrito}';
        var url = '../utiles/distritos.jsp'; 
        var pars = 'ProvinciaId='+$(cmb_provincia).value+'&DepartamentoId='+$(cmb_departamento).value; 
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });
    
        document.getElementById(cmb_distrito).options.length=1;
        for (i = 0; i < jsonContent.distritos.length; i++) {    
            document.getElementById(cmb_distrito).options[i+1]=new Option(jsonContent.distritos[i].Descripcion, jsonContent.distritos[i].DistritoId , false, false);
        }
    }
</script>