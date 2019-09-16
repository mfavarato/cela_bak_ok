/////////Domicilio 201 21

var id_departamento='cmb_65_1_1_1_0';
var id_provincia='cmb_65_1_2_1_0';
var id_distrito='cmb_65_1_3_1_0';
var id_centropoblado='cmb_65_1_4_1_0';

var provincias;
var distritos;
var numubigeos;

function domicilioDepartamento(elemento, indice){
    var mensaje="";
//document.getElementsByName('rc_65_0_0_1_0')[0].cheked=true;

   habilita('rc_65_0_0_1_0',false, false); 


    if(!validacionSubmit){
        //provincias

             url = '../utiles/provincias.jsp';

             pars = 'DepartamentoId='+$(elemento.name).value;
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
        if(document.getElementById('hid_id_editar')==null){
        var ind=0;
        var provincia=provincias.split(" ");
        for (i = 0; i < jsonContent.provincias.length; i++) {
            sw=0;
            for(j=0;j<numubigeos;j++){

                if(jsonContent.provincias[i].ProvinciaId==provincia[j]){
                 sw=1
                }
            }
            if(sw>0){
                document.getElementById(id_provincia).options[ind+1]=new Option(jsonContent.provincias[i].Descripcion, jsonContent.provincias[i].ProvinciaId , false, false);
                 ind=ind+1;
            }
        }
        }
        else{
            document.getElementById(id_provincia).options.length=1;
            for (i = 0; i < jsonContent.provincias.length; i++) {
            document.getElementById(id_provincia).options[i+1]=new Option(jsonContent.provincias[i].Descripcion, jsonContent.provincias[i].ProvinciaId , false, false);
        }
        }
    }
    return mensaje;
}
function domicilioProvincia(elemento, indice){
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
        
        

        if(document.getElementById('hid_id_editar')==null){

         var ind=0;
        var distrito=distritos.split(" ");
        for (i = 0; i < jsonContent.distritos.length; i++) {
            sw=0;
            for(j=0;j<numubigeos;j++){
                
                if(jsonContent.distritos[i].DistritoId==distrito[j]){
                 sw=1
                }
            }
            if(sw>0){
                 document.getElementById(id_distrito).options[ind+1]=new Option(jsonContent.distritos[i].Descripcion, jsonContent.distritos[i].DistritoId , false, false);
                 ind=ind+1;
            }
        }
        }
        else{

            document.getElementById(id_distrito).options.length=1;
        for (i = 0; i < jsonContent.distritos.length; i++) {
            document.getElementById(id_distrito).options[i+1]=new Option(jsonContent.distritos[i].Descripcion, jsonContent.distritos[i].DistritoId , false, false);
        }

        }



    }
    return mensaje;
}
function domicilioDistrito(elemento, indice){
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
function domicilioCentroPoblado(elemento, indice){
    var mensaje="";
    if(!validacionSubmit){
        var url = '../utiles/centropoblado.jsp';
        var pars = 'CentroPobladoId='+$(elemento.name).value;
        new Ajax.Request( url, {
            method: 'get',
            asynchronous: false,
            parameters: pars,
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            }
        });

        if(jsonContent.centrospoblados[0]!=null){
            //categoria centro poblado
            document.getElementById('cmb_65_1_5_1_'+indice).options.length=1;
            document.getElementById('cmb_65_1_5_1_'+indice).options[1]=new Option(jsonContent.centrospoblados[0].CategoriaDescripcion, jsonContent.centrospoblados[0].CategoriaId, false, false);
            ponerValorSeleccionado('cmb_65_1_5_1_'+indice, jsonContent.centrospoblados[0].CategoriaId);
        }else{
            mensaje+='El establecimiento de salud no existe.\n';
        }

    }
    return mensaje;
}

///////Familia
var id_fam_total='txt_65_2_1_1_0';
var id_fam_menor3='txt_65_2_2_1_0';
var id_fam_3a5='txt_65_2_2_2_0';
var id_fam_6a12='txt_65_2_2_3_0';
var id_fam_gestante_lactante='txt_65_2_2_4_0';
function familiaTotal(elemento, indice){
    return validaFamilia();
}
function familiaMenor3(elemento, indice){
    return validaFamilia();
}
function familia3a5(elemento, indice){
    return validaFamilia();
}
function familia6a12(elemento, indice){
    return validaFamilia();
}
function familiaGestanteLactante(elemento, indice){
    return validaFamilia();
}


function hablitaPreparacionUso(nombre, opcion, estado, borrarDatos){
    var elemento=document.getElementsByName(nombre);
    if( elemento[opcion]!=null){
        if(borrarDatos){
            elemento[opcion].checked=false;
        }
        if(!estado){
            elemento[opcion].disabled=true;

        }else{
            elemento[opcion].disabled=false;
        }
    }

}
function validaFamilia(){
    var mensaje="";
    if(!validaMenorFamilia()){
        mensaje+='El número de beneficiarios(202) no puede ser mayor al total de miembros de la familia(201).\n';
        mensaje+='['+id_fam_total+']';//devuelve el control total de la familia
    }else if(!validaCeroFamilia()){
        mensaje+='El número de beneficiarios(202) no pueden ser todos cero.\n';
    }
    return mensaje;
}
function validaMenorFamilia(){
    if($(id_fam_menor3).value!='' && $(id_fam_3a5).value!='' && $(id_fam_6a12).value!='' && $(id_fam_gestante_lactante).value!=''){
        var a=parseInt($(id_fam_menor3).value,10);
        var b=parseInt($(id_fam_3a5).value,10);
        var c=parseInt($(id_fam_6a12).value,10);
        var d=parseInt($(id_fam_gestante_lactante).value,10);
        var total=a+b+c+d;
        var e=parseInt($(id_fam_total).value,10);
        if(total>e){
            return false;
        }

    }
    return true;
}
function validaCeroFamilia(){
    if($(id_fam_menor3).value!='' && $(id_fam_3a5).value!='' && $(id_fam_6a12).value!='' && $(id_fam_gestante_lactante).value!=''){
        var a=parseInt($(id_fam_menor3).value,10);
        var b=parseInt($(id_fam_3a5).value,10);
        var c=parseInt($(id_fam_6a12).value,10);
        var d=parseInt($(id_fam_gestante_lactante).value,10);
        if(a==0 && b==0  && c==0  && d==0 ){
            return false;
        }
    }
    return true;
}

// CUIDADOR

var id_cuidador_tipo='cmb_65_3_1_1_0';
var id_cuidador_tipo_documento='cmb_65_3_8_1_0';
var id_cuidador_numero_documento='txt_65_3_9_1_0';
var id_cuidador_apellido_paterno='txt_65_3_2_1_0';
var id_cuidador_apellido_materno='txt_65_3_3_1_0';
var id_cuidador_nombres='txt_65_3_4_1_0';
var id_cuidador_sexo='cmb_65_3_5_1_0';
var id_cuidador_edad='txt_65_3_6_1_0';
function cuidadorTipoDocumento(elemento,indice){
    var mensaje="";
    if(!validacionSubmit){
        var nombre=elemento.name;
        switch($(nombre).value){
            case '1':
                //dni
                habilita(id_cuidador_numero_documento,true,true);
                habilita(id_cuidador_apellido_paterno,false,false);
                habilita(id_cuidador_apellido_materno,false,false);
                habilita(id_cuidador_nombres,false,false);
                habilita(id_cuidador_sexo,false,false);
                habilita(id_cuidador_edad,false,false);
                //document.getElementById('txt_1_2_9_1_0').value='0';
                //document.getElementById('txt_1_2_9_2_0').value='0';
                break;
            case '6':
                //no tiene
                habilita(id_cuidador_numero_documento,false,true);
                     habilita(id_cuidador_apellido_paterno,true,false);
                habilita(id_cuidador_apellido_materno,true,false);
                habilita(id_cuidador_nombres,true,false);
                habilita(id_cuidador_sexo,true,false);
                habilita(id_cuidador_edad,true,false);

                break;

           default:
                //otros tipos
                habilita(id_cuidador_numero_documento,true,false);
                habilita(id_cuidador_apellido_paterno,true,false);
                habilita(id_cuidador_apellido_materno,true,false);
                habilita(id_cuidador_nombres,true,false);
                habilita(id_cuidador_sexo,true,false);
                habilita(id_cuidador_edad,true,false);
            }
        }
            return mensaje;
    }


function cuidadorNumeroDocumento(elemento, indice){
    var mensaje="";

    //número documento
    mensaje+=validaFormatoTipoDocumento($(id_cuidador_tipo_documento).value,elemento.value);

    if(!validacionSubmit){
        //obtiene datos del beneficiario cuando es DNI
        if($(id_cuidador_tipo_documento).value=='1' && mensaje==''){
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
                document.getElementById(id_cuidador_apellido_paterno).value=jsonContent.reniecs[0].ApellidoPaterno;
                document.getElementById(id_cuidador_apellido_materno).value=jsonContent.reniecs[0].ApellidoMaterno;
                document.getElementById(id_cuidador_nombres).value=jsonContent.reniecs[0].Nombre;
                ponerValorSeleccionado(id_cuidador_sexo,jsonContent.reniecs[0].Sexo);

                habilita(id_cuidador_apellido_paterno,false,false);
                habilita(id_cuidador_apellido_materno,false,false);
                habilita(id_cuidador_nombres,false,false);
                habilita(id_cuidador_sexo,false,false);
                habilita(id_cuidador_edad,false,false);

                var fecha_nacimiento=jsonContent.reniecs[0].FechaNacimiento;
                var ahora=new Date();
                var fecha=new Date();
                fecha.setUTCFullYear(fecha_nacimiento.substr(6,4));
                fecha.setUTCMonth(fecha_nacimiento.substr(3,2)-1);
                fecha.setUTCDate(fecha_nacimiento.substr(0,2));
                var annos=qryHowOldYears(ahora,fecha);

                document.getElementById(id_cuidador_edad).value=annos;

                //validación sexo
                mensaje+=cuidadorSexo(document.getElementById(id_cuidador_sexo),indice);


                if(mensaje!=''){
                    mensaje+='['+id_cuidador_tipo_documento+']';//devuelve el control al tipo de documento
                }

            }else{
                habilita(id_cuidador_apellido_paterno,true,false);
                habilita(id_cuidador_apellido_materno,true,false);
                habilita(id_cuidador_nombres,true,false);
                habilita(id_cuidador_sexo,true,false);
                habilita(id_cuidador_edad,true,false);
                document.getElementById(id_cuidador_edad).value='';

                mensaje+='El número de DNI no existe.\n';
                mensaje+='['+id_cuidador_apellido_paterno+']';//devuelve el control al apellido paterno
            }

        }
    }
    return mensaje;
}



function cuidadorSexo(elemento,indice){
    var mensaje='';
    var tipoCuidador=$(id_cuidador_tipo).value;
    if(tipoCuidador==1){
        //madre debe ser mujer
        if($(id_cuidador_sexo).value==1){
            mensaje+='La madre no puede ser hombre.\n';
        }
    }
    return mensaje;
}
function cuidadorTipo(elemento,indice){
    var mensaje='';
    var tipoCuidador=$(elemento.name).value;
    
    if(tipoCuidador==1){
        //madre debe ser mujer
    
        if($(id_cuidador_sexo).value==1){
          //  $('rc_201_0_0_0_0')[0].cheked=1;;
            mensaje+='La madre no puede ser hombre.\n';
        }
    }
    return mensaje;
}
var id_cuidador_mensaje='txt_65_3_11_1_0';
function cuidadorMensaje(elemento,indice){
    var mensaje='';
    switch($(elemento.name).value){
        case '1':
            //si
            habilita(id_cuidador_mensaje,true,false);
            break;
        default:
            //el resto
            habilita(id_cuidador_mensaje,false,true);
            break;
    }
    return mensaje;
}

function CadaqueTiempo(elemento,indice){
    var mensaje='';
    switch($(elemento.name).value){
        case '1':
        case '2':
            habilita('txt_65_4_2_2_0',false,true);
            break;
        default:
            habilita('txt_65_4_2_2_0',true,false);
            break;
    }
    return mensaje;
}

function aquienledaEstrellitas(elemento,indice){
    var mensaje='';

    switch($(elemento.name).value){
        case '1':
        case '2':
        case '5':
            habilita('txt_65_4_4_1_0',true,false);
            habilita('txt_65_4_5_1_0',true,false);
            habilita('cmb_65_4_6_1_0',true,false);
            habilita('txt_65_4_7_1_0',true,false);
            habilita('cmb_65_4_7_2_0',true,false);
            habilita('cmb_65_4_8_1_0',true,false);
            habilita('cmb_65_4_9_1_0',true,false);
            habilita('cmb_65_4_10_1_0',true,false);
            habilita('cmb_65_4_10_2_0',true,false);
            habilita('cmb_65_4_10_3_0',true,false);
            habilita('cmb_65_4_10_4_0',true,false);
            habilita('cmb_65_4_11_1_0',true,false);
            habilita('cmb_65_4_12_1_0',true,false);
            habilita('cmb_65_4_13_1_0',true,false);
            
            break;
        default:
            habilita('txt_65_4_4_1_0',true,false);
            habilita('txt_65_4_5_1_0',false,true);
            habilita('cmb_65_4_6_1_0',false,true);
            habilita('txt_65_4_7_1_0',false,true);
            habilita('cmb_65_4_7_2_0',false,true);
            habilita('cmb_65_4_8_1_0',false,true);
            habilita('cmb_65_4_9_1_0',false,true);
            habilita('cmb_65_4_10_1_0',false,true);
            habilita('cmb_65_4_10_2_0',false,true);
            habilita('cmb_65_4_10_3_0',false,true);
            habilita('cmb_65_4_10_4_0',false,true);
            habilita('cmb_65_4_11_1_0',false,true);
            habilita('cmb_65_4_12_1_0',false,true);
            habilita('cmb_65_4_13_1_0',false,true);
            break;
    }
    return mensaje;
}

function fechaEstrellitas(elemento,indice){
    var mensaje='';
    fecha='31/08/2009';
    if(compararFechas($('txt_65_4_4_1_0').value,fecha,'<'))
        mensaje='La fecha no puede ser menor a Agosto de 2009';
    return mensaje;

}

function fechaEstrellitas1(elemento,indice){
    var mensaje='';
    fecha=$('txt_65_4_4_1_0').value;
    if(compararFechas($('txt_65_4_5_1_0').value,fecha,'<'))
        mensaje='La fecha no puede ser menor a la fecha en que recibio los sobres';
    return mensaje;

}

function ninoconsumo(elemento,indice){
    var mensaje='';
    switch($(elemento.name).value){
        case '1':
            habilita('cmb_65_4_9_1_0',true,false);
            break;
        default:
            habilita('cmb_65_4_9_1_0',false,true);
            break;
    }
    return mensaje;

}

function orientacionestrellitas(elemento,indice){
    var mensaje='';
    switch($(elemento.name).value){
        case '1':
            habilita('cmb_65_4_12_1_0',true,false);
            break;
        default:
            habilita('cmb_65_4_12_1_0',false,true);
            break;
    }
    return mensaje;
}

function postSubmit(){

}
function postCarga(){

if(document.getElementById('hid_id_editar')==null){
       document.getElementsByName('rc_65_0_0_1_0')[0].checked=true;
       habilita('rc_65_0_0_1_0',false, false);

    var url = '../utiles/esDepartamentos.jsp';
          new Ajax.Request( url, {
            method: 'get',
            asynchronous: false,
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            }
        });
        document.getElementById(id_departamento).options.length=1;
        indice=0;
        for (i = 0; i < jsonContent.departamentos.length; i++) {
            sw=0
            for(j=0; j<i;j++){
            if(jsonContent.departamentos[i].DepartamentoId==jsonContent.departamentos[j].DepartamentoId)
                 sw=1;
            }
            if (sw==0){
                document.getElementById(id_departamento).options[indice+1]=new Option(jsonContent.departamentos[i].DepartamentoDescripcion,jsonContent.departamentos[i].DepartamentoId , false, false);
                indice=indice+1;
            }
            provincias=provincias + jsonContent.departamentos[i].ProvinciaId+ " ";
           distritos=distritos + jsonContent.departamentos[i].DistritoId+ " ";
        }
        numubigeos=jsonContent.departamentos.length;
    }
}
