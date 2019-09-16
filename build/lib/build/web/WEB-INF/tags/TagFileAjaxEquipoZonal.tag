<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="equipoZonal"%>
<%@attribute name="departamento"%>
<%@attribute name="provincia"%>
<%@attribute name="distrito"%>
<%@attribute name="usuario"%>
<%@attribute name="disa"%>
<%@attribute name="red"%>
<%@attribute name="microred"%>

<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function equipoZonal(elemento){
        //departamentos
        var cmb_equipo_zonal=elemento.name;
        var cmb_departamento='${departamento}';
        var cmb_provincia='${provincia}';
        var cmb_distrito='${distrito}';
        var cmb_usuario='${usuario}';
        var cmb_disa='${disa}';
        var cmb_red='${red}';
        var cmb_microred='${microred}';


        document.getElementById(cmb_departamento).options.length=1;
        document.getElementById(cmb_provincia).options.length=1;
        document.getElementById(cmb_distrito).options.length=1;

        var pars = '';
        if($(cmb_equipo_zonal).value!='0' && $(cmb_equipo_zonal).value!=''){
            pars = 'EquipoZonalId='+$(cmb_equipo_zonal).value;
        }

        var url = '../utiles/departamentos.jsp';
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars,
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            }
        });

        for (i = 0; i < jsonContent.departamentos.length; i++) {
            document.getElementById(cmb_departamento).options[i+1]=new Option(jsonContent.departamentos[i].Descripcion, jsonContent.departamentos[i].DepartamentoId , false, false);
            

        }
        //alert(document.getElementById(cmb_departamento).length);
  var k=0;
  if(document.getElementById(cmb_disa)!=null){
  document.getElementById(cmb_disa).options.length=1;
       for(i=0;i<document.getElementById(cmb_departamento).length;i++){
  //alert(document.getElementById(cmb_departamento).length);
  //alert(document.getElementById(cmb_departamento).options[i].value);
        url = '../utiles/disa.jsp';
        pars = 'DepartamentoId='+document.getElementById(cmb_departamento).options[i].value;
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars,
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            }
        });
        
        for (j = 0; j < jsonContent.disas.length; j++) {
    //        alert(jsonContent.disas[j].Descripcion);
            k++;
            document.getElementById(cmb_disa).options[k]=new Option(jsonContent.disas[j].Descripcion, jsonContent.disas[j].DisaId , false, false);
            
        }
        }
document.getElementById(cmb_red).options.length=1;
        document.getElementById(cmb_microred).options.length=1;
    }
}

</script>