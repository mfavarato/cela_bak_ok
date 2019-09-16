<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="categoria"%>
<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function categoria(){
        var desde=document.getElementById("desde").value;
        var hasta=document.getElementById("hasta").value;
        
        var url = '../utiles/distinctCategoria.jsp'; // tablas.getJsonRooms
        var pars = 'desde='+desde+'&hasta='+hasta;  
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });  
        for (i = 0; i < jsonContent.categorias.length; i++) {  
            document.getElementById("cmb_categoria").options[i+1]=new Option(jsonContent.categorias[i].descripcion, jsonContent.categorias[i].categoriaId , false, false);            
        }
        }
</script>