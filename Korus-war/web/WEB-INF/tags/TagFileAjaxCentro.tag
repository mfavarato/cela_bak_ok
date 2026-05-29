<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="room"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function centro(elemento){
       //rooms        
        var cmb_room='${room}';
        
        var url = '../utiles/rooms.jsp'; 
        var pars = 'centroId='+elemento.value;
    // perfecto
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        }); 
        document.getElementById(cmb_room).innerHTML = "";
        document.getElementById(cmb_room).options[0]=new Option('--TODOS--', 0 , false, false);   
        for (i = 0; i < jsonContent.rooms.length; i++) {  
            document.getElementById(cmb_room).options[i+1]=new Option(jsonContent.rooms[i].descripcion, jsonContent.rooms[i].roomId , false, false);
        }
        //document.getElementById(cmb_tipo).options.length=1;
        }
</script>