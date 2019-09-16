<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="material"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function material(elemento,ticket){
        //opciones
        var codpro = document.getElementById("cmb_material").value;
        var cantidad= elemento.value; 
        var url = '../utiles/agregaMaterial.jsp'; 
        var pars = 'codpro='+codpro+'&ticketId='+ticket+'&cantidad='+cantidad;
        // perfecto
        new Ajax.Request( url, { method: 'post',asynchronous: false,parameters: pars, 
            onComplete: function(){
            //location.replace('editaPrograma.jsp?cod='+ticket+'&pod=1');
            } 
        });        
        
        }
</script>