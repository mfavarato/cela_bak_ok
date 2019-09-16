<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="clase"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function clase(elemento,ticket){
        //opciones
        var claseId = document.getElementById("cmb_clase").value;
        var cantidad= elemento.value; 
        var url = '../utiles/agregaClaseAndroid.jsp'; 
        var pars = 'claseId='+claseId+'&ticketId='+ticket+'&cantidad='+cantidad;
        
        // perfecto
        new Ajax.Request( url, { method: 'post',asynchronous: false,parameters: pars, 
            onComplete: function(){               
            } 
        });        
        
        }
</script>