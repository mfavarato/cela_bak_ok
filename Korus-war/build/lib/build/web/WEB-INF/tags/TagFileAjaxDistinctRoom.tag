<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="room"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function room(){
        var desde=document.getElementById("desde").value;
        var hasta=document.getElementById("hasta").value;
        
        var url = '../utiles/distinctRoom.jsp'; // tablas.getJsonRooms
        var pars = 'desde='+desde+'&hasta='+hasta;  
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });  
        for (i = 0; i < jsonContent.rooms.length; i++) {  
            document.getElementById("cmb_room").options[i+1]=new Option(jsonContent.rooms[i].descripcion, jsonContent.rooms[i].roomId , false, false);            
        }
        }
</script>