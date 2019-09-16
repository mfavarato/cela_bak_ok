/////////Domicilio
var id_departamento='cmb_5_2_6_1_0';
var id_provincia='cmb_5_2_6_2_0';
var id_distrito='cmb_5_2_6_3_0';
var id_centropoblado='cmb_5_2_6_4_0';
function departamento(elemento, indice){
    var mensaje="";

    if(!validacionSubmit){
        //provincias
        var url = '../utiles/provincias.jsp';
        var pars = 'DepartamentoId='+$(elemento.name).value;
        new Ajax.Request( url, {
            method: 'get',
            asynchronous: false,
            parameters: pars,
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            }
        });
        document.getElementById(id_provincia).options.length=1;
        for (i = 0; i < jsonContent.provincias.length; i++) {
            document.getElementById(id_provincia).options[i+1]=new Option(jsonContent.provincias[i].Descripcion, jsonContent.provincias[i].ProvinciaId , false, false);
        }


    }
    return mensaje;
}
function provincia(elemento, indice){
    var mensaje="";
    if(!validacionSubmit){
        var url = '../utiles/distritos.jsp';
        var pars = 'ProvinciaId='+$(elemento.name).value+'&DepartamentoId='+$(id_departamento).value;
        new Ajax.Request( url, {
            method: 'get',
            asynchronous: false,
            parameters: pars,
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            }
        });

        document.getElementById(id_distrito).options.length=1;
        for (i = 0; i < jsonContent.distritos.length; i++) {
            document.getElementById(id_distrito).options[i+1]=new Option(jsonContent.distritos[i].Descripcion, jsonContent.distritos[i].DistritoId , false, false);
        }

    }
    return mensaje;
}
function distrito(elemento, indice){
    var mensaje="";
    if(!validacionSubmit){
        var url = '../utiles/centropoblado.jsp';
        var pars = 'UbigeoId='+$(id_departamento).value+$(id_provincia).value+$(elemento.name).value;
        new Ajax.Request( url, {
            method: 'get',
            asynchronous: false,
            parameters: pars,
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            }
        });

        document.getElementById(id_centropoblado).options.length=1;
        for (i = 0; i < jsonContent.centrospoblados.length; i++) {
            document.getElementById(id_centropoblado).options[i+1]=new Option(jsonContent.centrospoblados[i].Descripcion, jsonContent.centrospoblados[i].CentroPobladoId , false, false);
        }

    }
    return mensaje;
}
function centroPoblado(elemento, indice){
    var mensaje="";
    
    return mensaje;
}
function postCarga(){
    

}
function postSubmit(){

}
