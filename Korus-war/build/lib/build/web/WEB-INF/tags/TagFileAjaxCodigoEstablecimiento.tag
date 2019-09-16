<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="disa" required="false"%>
<%@attribute name="red" required="false"%>
<%@attribute name="microred" required="false"%>
<%@attribute name="equipoZonal" required="false" %>
<%@attribute name="centro" required="false" %>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function codigoes(elemento){
        //distritos
       var cmb_disa='${disa}';
        var cmb_red='${red}';
        var cmb_microred='${microred}';
        var cmb_equipozonal='${equipoZonal}';
        var cmb_centro='${centro}';

    var url = '../utiles/establecimientosalud.jsp';
        var pars = 'EstablecimientoSaludId='+elemento.value;
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars,
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            }
        });

        if(jsonContent.establecimientos[0]!=null){
          
            if(jsonContent.establecimientos[0].EquipoZonalId!=$(cmb_equipozonal).value){
                alert("El establecimiento no pertenece al ambito del Equipo Zonal");                
            }
            else{

               var disaId=jsonContent.establecimientos[0].DisaId;               
               var redId=jsonContent.establecimientos[0].RedId;
               var microredId=jsonContent.establecimientos[0].MicroRedId;
               var centroId=jsonContent.establecimientos[0].EstablecimientoSaludId;
               var element=document.getElementById("cmb_disa");

                for(var i=0; i<element.options.length; i++){
                    if(element.options[i].value==disaId){
                       element.options[i].selected=true;
                    }
                 }


                 url = '../utiles/red.jsp';
         pars = 'DisaId='+$(cmb_disa).value;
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


        
        element=document.getElementById("cmb_red");
                for(var i=0; i<element.options.length; i++){
                    if(element.options[i].value==redId){
                       element.options[i].selected=true;
                    }
                 }

        document.getElementById(cmb_microred).options.length=1;

        url = '../utiles/microred.jsp';
        pars = 'DisaId='+$(cmb_disa).value+'&RedId='+$(cmb_red).value;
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


           element=document.getElementById("cmb_microred");
                for(var i=0; i<element.options.length; i++){
                    if(element.options[i].value==microredId){
                       element.options[i].selected=true;
                    }
                 }


        url = '../utiles/establecimientosalud.jsp';
        pars = 'EstablecimientoSaludId='+null+'&MicroRedId='+$(cmb_microred).value;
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
         element=document.getElementById("cmb_centro");
                for(var i=0; i<element.options.length; i++){
                    if(element.options[i].value==centroId){
                       element.options[i].selected=true;
                    }
                 }




            }
        }
 }

</script>