<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>

<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function crearTicket(cod){
        var url = '../utiles/creaTicketAndroid.jsp'; 
        var pars ='cod='+cod;        
        // perfecto
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){ } 
        });  
        }
</script>