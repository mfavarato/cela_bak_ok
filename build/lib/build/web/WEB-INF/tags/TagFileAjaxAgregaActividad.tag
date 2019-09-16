<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="actividad"%>
<%-- any content can be specified here e.g.: --%>
<script type="text/javascript">
    function actividad(elemento,ticket){
        //opciones
        var tipserv = document.getElementById('cmb_tipo').value;
        //var cantidad= elemento.value; 
        var cantidad= document.getElementById('txt_cantidad').value;
        var url = '../utiles/agregaActividad.jsp'; 
        var pars = 'tipServId='+tipserv+'&ticketId='+ticket+'&cantidad='+cantidad;
        // perfecto
        new Ajax.Request( url, { method: 'post',asynchronous: false,parameters: pars, 
            onComplete: function(){
               //$("#actividad").load(location.href + " #actividad"); // Add space between URL and selector.
            } 
        }
        ); 
        //location.replace("editaIncidente.jsp?cod="+ticket);
        $("#actividades").load(location.href + " #actividades"); // Add space between URL and selector.
        }
</script>