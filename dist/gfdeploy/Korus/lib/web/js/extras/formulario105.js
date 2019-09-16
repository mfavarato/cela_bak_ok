function postSubmit(){

}
function postCarga(){

}
var idDepartamento='cmb_105_1_2_1_0';
var idProvincia='cmb_105_1_3_1_0';
var idDistrito='cmb_105_1_4_1_0';

function departamento(elemento, indice){
    var mensaje="";
    
    if(!validacionSubmit){
        //provincias
        var url = '../utiles/provincias.jsp'; 
        var pars = 'DepartamentoId='+$(elemento.name).value; 
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });
        document.getElementById(idProvincia).options.length=1;
        document.getElementById(idDistrito).options.length=1;
        for (i = 0; i < jsonContent.provincias.length; i++) {    
            document.getElementById(idProvincia).options[i+1]=new Option(jsonContent.provincias[i].Descripcion, jsonContent.provincias[i].ProvinciaId , false, false);
        }

      
        
       
        
    }
    return mensaje;
}
function provincia(elemento, indice){
    var mensaje="";
    if(!validacionSubmit){
        var url = '../utiles/distritos.jsp'; 
        var pars = 'ProvinciaId='+$(elemento.name).value+'&DepartamentoId='+$(idDepartamento).value;
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });
    
        document.getElementById(idDistrito).options.length=1;
        for (i = 0; i < jsonContent.distritos.length; i++) {    
            document.getElementById(idDistrito).options[i+1]=new Option(jsonContent.distritos[i].Descripcion, jsonContent.distritos[i].DistritoId , false, false);
        }

    }
    return mensaje;
}
function distrito(elemento, indice){
    var mensaje="";

    return mensaje;
}
