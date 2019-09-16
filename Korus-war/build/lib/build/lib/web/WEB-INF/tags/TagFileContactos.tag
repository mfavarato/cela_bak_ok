<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="centro"%>
<%@attribute name="room"%>
<%@attribute name="floor"%>
<%@attribute name="contacto1"%>
<%@attribute name="contacto2"%>


<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function contactos(){
        document.forms[0].elements["cmb_contacto1"].value=null;
    // combos que se llenan
        var cmb_contacto1='${contacto1}';
        var cmb_contacto2='${contacto2}';
        //opciones
        var centro= document.getElementById("cmb_centro");
        var room  = document.getElementById("cmb_room");
        var floor = document.getElementById("cmb_floor");
        /////
        var url = '../utiles/contactos.jsp'; 
        var pars = 'centroId='+centro.value+'&roomId='+room.value+'&floorId='+floor.value;
        // perfecto
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });  
       
        for (i = 0; i < jsonContent.contactos.length; i++) {    
            document.getElementById(cmb_contacto1).options[i+1]=new Option(jsonContent.contactos[i].Usuario, jsonContent.contactos[i].UsuarioId , false, false);
            document.getElementById(cmb_contacto2).options[i+1]=new Option(jsonContent.contactos[i].Usuario, jsonContent.contactos[i].UsuarioId , false, false);
        }
        }
</script>