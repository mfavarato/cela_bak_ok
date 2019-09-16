var id_departamento='cmb_8_1_2_1_0';
var id_provincia='cmb_8_1_2_2_0';
var id_distrito='cmb_8_1_2_3_0';
var id_centropoblado='cmb_8_1_2_4_0';
var id_fecha_inicio='txt_8_1_2_5_0';
var if_fecha_fin='txt_8_1_2_6_0';
var id_responsable='txt_8_1_3_1_0';




function ficha(elemento, indice){
    var mensaje="";
    if(!validacionSubmit){
        if(elemento.value!='0'){
            var url = '../utiles/fichaActividadCapacitacion.jsp';
            var pars = 'Id='+elemento.value;
            new Ajax.Request( url, {
                method: 'get',
                asynchronous: false,
                parameters: pars,
                onComplete: function(originalRequest){
                    jsonRaw = originalRequest.responseText;
                    jsonContent = eval('(' + jsonRaw + ')');
                }
            });

            //departamento
            document.getElementById(id_departamento).options.length=1;
            document.getElementById(id_departamento).options[1]=new Option(jsonContent.actividadesCapacitacion[0].DepartamentoDescripcion, jsonContent.actividadesCapacitacion[0].DepartamentoId, false, false);
            ponerValorSeleccionado(id_departamento, jsonContent.actividadesCapacitacion[0].DepartamentoId);
            habilita(id_departamento,false,false);
            //provincia
            document.getElementById(id_provincia).options.length=1;
            document.getElementById(id_provincia).options[1]=new Option(jsonContent.actividadesCapacitacion[0].ProvinciaDescripcion, jsonContent.actividadesCapacitacion[0].ProvinciaId, false, false);
            ponerValorSeleccionado(id_provincia, jsonContent.actividadesCapacitacion[0].ProvinciaId);
            habilita(id_provincia,false,false);
            //distrito
            document.getElementById(id_distrito).options.length=1;
            document.getElementById(id_distrito).options[1]=new Option(jsonContent.actividadesCapacitacion[0].DistritoDescripcion, jsonContent.actividadesCapacitacion[0].DistritoId, false, false);
            ponerValorSeleccionado(id_distrito, jsonContent.actividadesCapacitacion[0].DistritoId);
            habilita(id_distrito,false,false);

            $(id_fecha_inicio).value=jsonContent.actividadesCapacitacion[0].FechaInicioDescripcion;
            $(if_fecha_fin).value=jsonContent.actividadesCapacitacion[0].FechaFinDescripcion;
            $(id_responsable).value=jsonContent.actividadesCapacitacion[0].NombreResponsableCapacitacion;
        }else{
            document.getElementById(id_departamento).options.length=1;
            document.getElementById(id_provincia).options.length=1;
            document.getElementById(id_distrito).options.length=1;
            $(id_fecha_inicio).value='';
            $(if_fecha_fin).value='';
            $(id_responsable).value='';
        }
     
    }
    return mensaje;
}

/////////Domicilio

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



var idAnno='txt_8_2_12_1_0';
var idMes='txt_8_2_12_2_0';

var idApellidoPaterno='txt_8_2_3_1_0';
var idApellidoMaterno='txt_8_2_4_1_0';
var idNombres='txt_8_2_2_1_0';
var idSexo='cmb_8_2_5_1_0';
var idFechaNacimiento='txt_8_2_6_1_0';


function participanteTipoDocumento(elemento,indice){
    var mensaje="";
    if(!validacionSubmit){
        var nombre=elemento.name;
        switch($(nombre).value){
            case '1':
                //dni
               habilita('txt_8_2_1_1_0',true,true);
                habilita('txt_8_2_2_1_0',false,false);
                habilita('txt_8_2_3_1_0',false,false);
                habilita('txt_8_2_4_1_0',false,false);
                habilita('cmb_8_2_5_1_0',true,false);
                habilita('txt_8_2_6_1_0',true,false);
                habilita('txt_8_2_12_1_0',true,false);
                habilita('txt_8_2_12_2_0',true,false);
                //document.getElementById('txt_1_2_9_1_0').value='0';
                //document.getElementById('txt_1_2_9_2_0').value='0';
                break;
            case '6':
                //no tiene
                habilita('txt_8_2_1_1_0',false,true);
                habilita('txt_8_2_2_1_0',true,false);
                habilita('txt_8_2_3_1_0',true,false);
                habilita('txt_8_2_4_1_0',true,false);
                habilita('cmb_8_2_5_1_0',true,false);
                habilita('txt_8_2_6_1_0',true,false);
                habilita('txt_8_2_12_1_0',true,false);
                habilita('txt_8_2_12_2_0',true,false);
                break;
            default:
                //otros tipos
                habilita('txt_8_2_1_1_0',true,true);
                habilita('txt_8_2_2_1_0',true,false);
                habilita('txt_8_2_3_1_0',true,false);
                habilita('txt_8_2_4_1_0',true,false);
                habilita('cmb_8_2_5_1_0',true,false);
                habilita('txt_8_2_6_1_0',true,false);
                habilita('txt_8_2_12_1_0',true,false);
                habilita('txt_8_2_12_2_0',true,false);
                break;
        }
    }

   // calculaCodigo();
    //validar dependientes?
    return mensaje;
}







function dni(elemento, indice){
    var mensaje="";
    //alert('1');
    if(!validacionSubmit){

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
            document.getElementById(idApellidoPaterno).value=jsonContent.reniecs[0].ApellidoPaterno;
            document.getElementById(idApellidoMaterno).value=jsonContent.reniecs[0].ApellidoMaterno;
            document.getElementById(idNombres).value=jsonContent.reniecs[0].Nombre;
            ponerValorSeleccionado(idSexo,jsonContent.reniecs[0].Sexo);
            document.getElementById(idFechaNacimiento).value=jsonContent.reniecs[0].FechaNacimiento;

            habilita(idApellidoPaterno,false,false);
            habilita(idApellidoMaterno,false,false);
            habilita(idNombres,false,false);
            habilita(idSexo,false,false);
            habilita(idFechaNacimiento,false,false);


            //validación fecha nacimiento
            mensaje+=validacion8_2_6_1_(document.getElementById(idFechaNacimiento),indice);

        }else{
            habilita(idApellidoPaterno,true,false);
            habilita(idApellidoMaterno,true,false);
            habilita(idNombres,true,false);
            habilita(idSexo,true,false);
            habilita(idFechaNacimiento,true,false);

            mensaje+='El número de DNI no existe.\n';
            mensaje+='['+idNombres+']';//devuelve el control al apellido paterno
        }


    }

    return mensaje;
}

function fechaNacimiento(elemento,indice){
    var mensaje='';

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


    }else{
        document.getElementById(idAnno).value='0';
        document.getElementById(idMes).value='0';
    }


    return mensaje;
}

function postCarga(){
    

}
function postSubmit(){

}
