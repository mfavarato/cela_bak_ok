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
    function ubigeo(elemento){
        //distritos
        
        var txt_ubigeo=elemento.value;
        var departamentoId=txt_ubigeo.substring(0,2);
        var provinciaId=txt_ubigeo.substring(2,4);
        var distritoId=txt_ubigeo.substring(4,6);

        var cmb_departamento='${departamento}';

        var element=document.getElementById("cmb_departamento");
        var cnt=0;
        for(var i=0; i<element.options.length; i++){
            alert(element.options[i].value);
            if(element.options[i].value==departamentoId){
                
                element.options[i].selected=true;
                cnt=1;
            }
        }
        if(cnt==1){
        var cmb_disa='${disa}';
        var cmb_red='${red}';
        var cmb_microred='${microred}';

        var url = '../utiles/disa.jsp';
        var pars = 'DepartamentoId='+$(cmb_departamento).value;
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars,
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            }
        });

        document.getElementById("cmb_disa").options.length=1;
        for (i = 0; i < jsonContent.disas.length; i++) {
            document.getElementById("cmb_disa").options[i+1]=new Option(jsonContent.disas[i].Descripcion, jsonContent.disas[i].DisaId , false, false);
       }
       // if(cnt==1){
      //     url = '../utiles/disa.jsp';
      //  pars = 'DepartamentoId='+$(cmb_departamento).value;

        //new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars,
          //  onComplete: function(originalRequest){
            //    jsonRaw = originalRequest.responseText;
            //    jsonContent = eval('(' + jsonRaw + ')');
           // }
       // });

       // document.getElementById(cmb_disa).options.length=1;
       // for (i = 0; i < jsonContent.disas.length; i++) {
        //    document.getElementById(cmb_disa).options[i+1]=new Option(jsonContent.disas[i].Descripcion, jsonContent.disas[i].DisaId , false, false);
       // }

        
        var cmb_provincia='${provincia}';
        var cmb_distrito='${distrito}';
        var url = '../utiles/provincias.jsp';
        var pars = 'DepartamentoId='+departamentoId;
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

        elemento=document.getElementById("cmb_provincia");
        for(var i=0; i<elemento.options.length; i++){
            if(elemento.options[i].value==provinciaId){
                elemento.options[i].selected=true;
            }
        }

      var url = '../utiles/distritos.jsp';
        var pars = 'ProvinciaId='+provinciaId+'&DepartamentoId='+departamentoId;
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

        elemento=document.getElementById("cmb_distrito");
        for(var i=0; i<elemento.options.length; i++){
            if(elemento.options[i].value==distritoId){
                elemento.options[i].selected=true;
            }
        }
        }
        else{
            alert("El ubigeo no pertenece al ámbito del equipo zonal");
            
        }
      
    }
</script>