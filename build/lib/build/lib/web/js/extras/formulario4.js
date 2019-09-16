var idNumeroOrden='txt_4_2_11_1_0';
var idDepartamento='cmb_4_3_1_1_0';
var idProvincia='cmb_4_3_2_1_0';
var idDistrito='cmb_4_3_3_1_0';
var idMesEntrega='cmb_4_6_8_1_0';
var idFolio='txt_4_6_7_1_0';
var idCodigo='txt_4_2_12_1_0';

var idAnno='txt_4_2_9_1_0';
var idMes='txt_4_2_9_2_0';
var idTipoPrograma='cmb_4_2_1_1_0';
var idTipoDocumento='cmb_4_2_2_1_0';


var idTipoObservacion='cmb_4_7_4_2_0';
var idObservacion='txt_4_7_4_1_0';

var idAsentamientoHumano='cmb_4_3_5_1_0';

function beneficiarioTipo(elemento,indice){
    var mensaje="";
    if($('cmb_4_2_1_1_0').value=='6'){
        habilita('cmb_4_2_13_1_'+indice,false,true);
        habilita('txt_4_2_14_1_'+indice,false,true);
        habilita('txt_4_2_15_1_'+indice,false,true);
        habilita('txt_4_2_16_1_'+indice,false,true);
        habilita('txt_4_2_17_1_'+indice,false,true);
        habilita('cmb_4_2_18_1_'+indice,false,true);
    //habilita('cmb_4_2_19_1_'+indice,false,true);
        habilita(idMesEntrega,true,false);
    }else{
        //cmb_4_6_8_1_0
        habilita(idMesEntrega,false,true);
        validaAnnos(indice);
    }
    return mensaje;
}

function beneficiarioTipoDocumento(elemento,indice){
    var mensaje="";
    if(!validacionSubmit){
        var nombre=elemento.name;
        switch($(nombre).value){
            case '1':
                //dni
                habilita('txt_4_2_3_1_'+indice,true,true);
                habilita('txt_4_2_4_1_'+indice,false,false);
                habilita('txt_4_2_5_1_'+indice,false,false);
                habilita('txt_4_2_6_1_'+indice,false,false);
                habilita('cmb_4_2_7_1_'+indice,false,false);
                habilita('txt_4_2_8_1_'+indice,false,false);
                //document.getElementById('txt_4_2_9_1_0').value='0';
                //document.getElementById('txt_4_2_9_2_0').value='0';
                break;
            case '6':
                //no tiene
                habilita('txt_4_2_3_1_'+indice,false,true);
                habilita('txt_4_2_4_1_'+indice,true,false);
                habilita('txt_4_2_5_1_'+indice,true,false);
                habilita('txt_4_2_6_1_'+indice,true,false);
                habilita('cmb_4_2_7_1_'+indice,true,false);
                habilita('txt_4_2_8_1_'+indice,true,false);
                break;
            default:
                //otros tipos
                habilita('txt_4_2_3_1_'+indice,true,false);
                habilita('txt_4_2_4_1_'+indice,true,false);
                habilita('txt_4_2_5_1_'+indice,true,false);
                habilita('txt_4_2_6_1_'+indice,true,false);
                habilita('cmb_4_2_7_1_'+indice,true,false);
                habilita('txt_4_2_8_1_'+indice,true,false);
                break;
        }
    }
    
    return mensaje;
}


function beneficiarioNumeroDocumento(elemento, indice){
    var mensaje="";
    
    //número documento
    mensaje+=validaFormatoTipoDocumento($('cmb_4_2_2_1_0').value,elemento.value);
    
    if(!validacionSubmit){
        //obtiene datos del beneficiario cuando es DNI
        if($('cmb_4_2_2_1_0').value=='1' && mensaje==''){
            var url = '../utiles/reniec.jsp';
            var pars = 'Dni='+elemento.value;
            new Ajax.Request( url, {
                method: 'get',
                asynchronous: false,
                parameters: pars,
                onComplete: function(originalRequest){
                    jsonRaw = originalRequest.responseText;
                    jsonContent = eval('(' + jsonRaw + ')');
                }
            });
        
            if(jsonContent.reniecs[0].ApellidoPaterno!=''){
                document.getElementById('txt_4_2_4_1_0').value=jsonContent.reniecs[0].ApellidoPaterno;
                document.getElementById('txt_4_2_5_1_0').value=jsonContent.reniecs[0].ApellidoMaterno;
                document.getElementById('txt_4_2_6_1_0').value=jsonContent.reniecs[0].Nombre;
                ponerValorSeleccionado('cmb_4_2_7_1_0',jsonContent.reniecs[0].Sexo);
                document.getElementById('txt_4_2_8_1_0').value=jsonContent.reniecs[0].FechaNacimiento;
                
                habilita('txt_4_2_4_1_'+indice,false,false);
                habilita('txt_4_2_5_1_'+indice,false,false);
                habilita('txt_4_2_6_1_'+indice,false,false);
                habilita('cmb_4_2_7_1_'+indice,false,false);
                habilita('txt_4_2_8_1_'+indice,false,false);
                
                //validación sexo
                mensaje+=validacion4_2_7_1_(document.getElementById('cmb_4_2_7_1_0'),indice);
                //validación fecha nacimiento
                mensaje+=validacion4_2_8_1_(document.getElementById('txt_4_2_8_1_0'),indice);
            
                if(mensaje!=''){
                    mensaje+='[cmb_4_2_2_1_0]';//devuelve el control al tipo de documento
                }
                
            }else{
                habilita('txt_4_2_4_1_'+indice,true,false);
                habilita('txt_4_2_5_1_'+indice,true,false);
                habilita('txt_4_2_6_1_'+indice,true,false);
                habilita('cmb_4_2_7_1_'+indice,true,false);
                habilita('txt_4_2_8_1_'+indice,true,false);
                //document.getElementById('txt_4_2_9_1_0').value='0';
                //document.getElementById('txt_4_2_9_2_0').value='0';
                
                mensaje+='El número de DNI no existe.\n';
                mensaje+='[txt_4_2_4_1_0]';//devuelve el control al apellido paterno
            }
            
        }
    }

    return mensaje;
}

function beneficiarioSexo(elemento,indice){
    var mensaje='';

    return mensaje;
}


function beneficiarioFechaNacimiento(elemento,indice){
    var mensaje='';
    //alert($(idTipoDocumento).value);
    if($(idTipoDocumento).value=='6'){

    }else{
        if(trim(elemento.value)==''){
           // mensaje+='Ingrese la fecha de nacimiento.\n';
        }
    }
    if(trim(elemento.value)!=''){
        var ahora=new Date();
        var fecha=new Date();
        fecha.setUTCFullYear(elemento.value.substr(6,4));
        fecha.setUTCMonth(elemento.value.substr(3,2)-1);
        fecha.setUTCDate(elemento.value.substr(0,2));
        var annos=qryHowOldYears(ahora,fecha);
        var meses=qryHowOldMonths(ahora,fecha);

        document.getElementById(idAnno).value=annos;
        document.getElementById(idMes).value=meses;

        if($(idTipoPrograma).value!='6'){
            validaAnnos(indice);
        }
           


    }else{
        document.getElementById(idAnno).value='0';
        document.getElementById(idMes).value='0';
    }
    

    return mensaje;
}
function validaAnnos(indice){
    if(document.getElementById('txt_4_2_9_1_0').value!='' ){
        //si es  menor de 17 activa tutor
        var annos=parseInt(document.getElementById('txt_4_2_9_1_0').value, 10);
        if(annos<=17){
            habilita('cmb_4_2_13_1_'+indice,true,false);
            habilita('txt_4_2_14_1_'+indice,true,false);
            habilita('txt_4_2_15_1_'+indice,true,false);
            habilita('txt_4_2_16_1_'+indice,true,false);
            habilita('txt_4_2_17_1_'+indice,true,false);
            habilita('cmb_4_2_18_1_'+indice,true,false);
        //habilita('cmb_4_2_19_1_'+indice,true,false);
        }else{
            habilita('cmb_4_2_13_1_'+indice,false,true);
            habilita('txt_4_2_14_1_'+indice,false,true);
            habilita('txt_4_2_15_1_'+indice,false,true);
            habilita('txt_4_2_16_1_'+indice,false,true);
            habilita('txt_4_2_17_1_'+indice,false,true);
            habilita('cmb_4_2_18_1_'+indice,false,true);
        //habilita('cmb_4_2_19_1_'+indice,false,true);


        }
    }
}

function beneficiarioAnnos(elemento,indice){
    var mensaje='';

    return mensaje;
}

        
        

function tutorTipoDocumento(elemento,indice){
    var mensaje="";
    var nombre=elemento.name;
    switch($(nombre).value){
        case '1':
            //dni
            habilita('txt_4_2_14_1_'+indice,true,false);
            habilita('txt_4_2_15_1_'+indice,false,false);
            habilita('txt_4_2_16_1_'+indice,false,false);
            habilita('txt_4_2_17_1_'+indice,false,false);
            habilita('cmb_4_2_18_1_'+indice,false,false);
            break;
        case '6':
            //no tiene
            habilita('txt_4_2_14_1_'+indice,false,true);
            habilita('txt_4_2_15_1_'+indice,true,false);
            habilita('txt_4_2_16_1_'+indice,true,false);
            habilita('txt_4_2_17_1_'+indice,true,false);
            habilita('cmb_4_2_18_1_'+indice,true,false);
            break;
        default:
            //otros tipos
            habilita('txt_4_2_14_1_'+indice,true,false);
            habilita('txt_4_2_15_1_'+indice,true,false);
            habilita('txt_4_2_16_1_'+indice,true,false);
            habilita('txt_4_2_17_1_'+indice,true,false);
            habilita('cmb_4_2_18_1_'+indice,true,false);
            break;
    }

    return mensaje;
}


function tutorNumeroDocumento(elemento, indice){
    var mensaje="";
    
    //número documento
    mensaje+=validaFormatoTipoDocumento($('cmb_4_2_13_1_0').value,elemento.value);
    
    //datos del tutor (sólo para DNI)
    if(!validacionSubmit){
        if($('cmb_4_2_13_1_0').value=='1' && mensaje==''){
            var url = '../utiles/reniec.jsp';
            var pars = 'Dni='+elemento.value;
            new Ajax.Request( url, {
                method: 'get',
                asynchronous: false,
                parameters: pars,
                onComplete: function(originalRequest){
                    jsonRaw = originalRequest.responseText;
                    jsonContent = eval('(' + jsonRaw + ')');
                }
            });
        
            if(jsonContent.reniecs[0].ApellidoPaterno!=''){
                document.getElementById('txt_4_2_15_1_0').value=jsonContent.reniecs[0].ApellidoPaterno;
                document.getElementById('txt_4_2_16_1_0').value=jsonContent.reniecs[0].ApellidoMaterno;
                document.getElementById('txt_4_2_17_1_0').value=jsonContent.reniecs[0].Nombre;
                ponerValorSeleccionado('cmb_4_2_18_1_0',jsonContent.reniecs[0].Sexo);
                habilita('txt_4_2_15_1_'+indice,false,false);
                habilita('txt_4_2_16_1_'+indice,false,false);
                habilita('txt_4_2_17_1_'+indice,false,false);
                habilita('cmb_4_2_18_1_'+indice,false,false);
            }else{
                habilita('txt_4_2_15_1_'+indice,true,false);
                habilita('txt_4_2_16_1_'+indice,true,false);
                habilita('txt_4_2_17_1_'+indice,true,false);
                habilita('cmb_4_2_18_1_'+indice,true,false);
                mensaje+='El número de DNI no existe.\n';
                mensaje+='[txt_4_2_15_1_0]';//devuelve el control al apellido paterno
            }
            

        }
    }

    return mensaje;
    
}



/////////Domicilio
function domicilioDepartamento(elemento, indice){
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
        document.getElementById('cmb_4_3_2_1_0').options.length=1;
        document.getElementById('cmb_4_3_3_1_0').options.length=1;
        //document.getElementById('cmb_4_3_4_1_0').options.length=1;
        for (i = 0; i < jsonContent.provincias.length; i++) {
            document.getElementById('cmb_4_3_2_1_0').options[i+1]=new Option(jsonContent.provincias[i].Descripcion, jsonContent.provincias[i].ProvinciaId , false, false);
        }


    }
    calculaCodigo();
    return mensaje;
}
function domicilioProvincia(elemento, indice){
    var mensaje="";
    if(!validacionSubmit){
        var url = '../utiles/distritos.jsp';
        var pars = 'ProvinciaId='+$(elemento.name).value+'&DepartamentoId='+$('cmb_4_3_1_1_0').value;
        new Ajax.Request( url, {
            method: 'get',
            asynchronous: false,
            parameters: pars,
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            }
        });
    
        document.getElementById('cmb_4_3_3_1_0').options.length=1;
        //document.getElementById('cmb_4_3_4_1_0').options.length=1;
        for (i = 0; i < jsonContent.distritos.length; i++) {
            document.getElementById('cmb_4_3_3_1_0').options[i+1]=new Option(jsonContent.distritos[i].Descripcion, jsonContent.distritos[i].DistritoId , false, false);
        }

    }
    calculaCodigo();
    return mensaje;
}
function domicilioDistrito(elemento, indice){
    var mensaje="";
    if(!validacionSubmit){
        //        var url = '../utiles/centropoblado.jsp';
        //        var pars = 'UbigeoId='+$('cmb_4_3_1_1_0').value+$('cmb_4_3_2_1_0').value+$(elemento.name).value;
        //        new Ajax.Request( url, {
        //            method: 'get',
        //            asynchronous: false,
        //            parameters: pars,
        //            onComplete: function(originalRequest){
        //                jsonRaw = originalRequest.responseText;
        //                jsonContent = eval('(' + jsonRaw + ')');
        //            }
        //        });
        //
        //        document.getElementById('cmb_4_3_4_1_0').options.length=1;
        //        for (i = 0; i < jsonContent.centrospoblados.length; i++) {
        //            document.getElementById('cmb_4_3_4_1_0').options[i+1]=new Option(jsonContent.centrospoblados[i].Descripcion, jsonContent.centrospoblados[i].CentroPobladoId , false, false);
        //        }


        var url = '../utiles/asentamientohumano.jsp';
        var pars = 'DepartamentoId='+$('cmb_4_3_1_1_0').value+'&ProvinciaId='+$('cmb_4_3_2_1_0').value+'&DistritoId='+$(elemento.name).value;
        new Ajax.Request( url, {
            method: 'get',
            asynchronous: false,
            parameters: pars,
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            }
        });

        document.getElementById(idAsentamientoHumano).options.length=1;
        for (i = 0; i < jsonContent.asentamientoshumanos.length; i++) {
            document.getElementById(idAsentamientoHumano).options[i+1]=new Option(jsonContent.asentamientoshumanos[i].Descripcion, jsonContent.asentamientoshumanos[i].AsentamientoHumanoId , false, false);
        }

    }
    calculaCodigo();
    return mensaje;
}
function domicilioAsentamientoHumano(elemento,indice){
    var mensaje='';
    //alert($(idTipoDocumento).value);
    if(document.getElementById(idAsentamientoHumano).options.length>1){
        if($(idAsentamientoHumano).value=='0'){
            mensaje+='Elija el asentamiento humano.\n';
        }
    }

    return mensaje;
}

function numeroOrden(elemento, indice){
    var mensaje="";
    calculaCodigo();
    if($(idTipoPrograma).value=='6'){

    }else{
        validaAnnos(indice);
    }
    return mensaje;
}
function folio(elemento, indice){
    var mensaje="";
    calculaCodigo();
    return mensaje;
}
function mesEntrega(elemento, indice){
    var mensaje="";
    calculaCodigo();
    return mensaje;
}

function calculaCodigo(){
    if($(idDepartamento).value=='0'
        ||$(idProvincia).value=='0'
        ||$(idDistrito).value=='0'
        ||$(idMesEntrega).value=='0'
        ||$(idFolio).value==''
        ||$(idNumeroOrden).value==''){
    

    }else{
        if(parseInt($(idNumeroOrden).value,10)<10){
            $(idCodigo).value=$(idDepartamento).value+$(idProvincia).value+$(idDistrito).value+
            $(idMesEntrega).value+$(idFolio).value+'0'+parseInt($(idNumeroOrden).value,10);
        // alert(parseInt($(idNumeroOrden).value,10));
        }else{
            $(idCodigo).value=$(idDepartamento).value+$(idProvincia).value+$(idDistrito).value+
            $(idMesEntrega).value+$(idFolio).value+$(idNumeroOrden).value;
        }
        
    }
  
}

function tipoObservacion(){
    var mensaje="";
    if($(idTipoObservacion).value=='99'){
        habilita(idObservacion,true,false);
    }else{
        habilita(idObservacion,false,true);
    }
    return mensaje;
}

function postCarga(){
    
    if(document.getElementById('hid_id_editar')==null){
        if($(idNumeroOrden).value==''){
            $(idNumeroOrden).value=1;
        }else{
            var siguiente=parseInt($(idNumeroOrden).value,10)+1;
            $(idNumeroOrden).value=siguiente;
            calculaCodigo();
        }
        $('cmb_4_2_2_1_0').value=1;

        habilita(idObservacion,false,true);

        if($(idTipoPrograma).value=='6'){
            habilita('cmb_4_2_13_1_0',false,true);
            habilita('txt_4_2_14_1_0',false,true);
            habilita('txt_4_2_15_1_0',false,true);
            habilita('txt_4_2_16_1_0',false,true);
            habilita('txt_4_2_17_1_0',false,true);
            habilita('cmb_4_2_18_1_0',false,true);
        //habilita('cmb_4_2_19_1_0',false,true);
        }
    }

}
function postSubmit(){

}
