function postSubmit(){

}
function postCarga(){

}
/////////Ubigación Geográfica
var id_departamento='cmb_3_1_3_1_0';
var id_provincia='cmb_3_1_4_1_0';
var id_distrito='cmb_3_1_5_1_0';
var id_centropoblado='cmb_3_1_6_1_0';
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
        document.getElementById(id_provincia).options.length=1;
        for (i = 0; i < jsonContent.provincias.length; i++) {
            document.getElementById(id_provincia).options[i+1]=new Option(jsonContent.provincias[i].Descripcion, jsonContent.provincias[i].ProvinciaId , false, false);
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
        for (i = 0; i < jsonContent.distritos.length; i++) {
            document.getElementById(id_distrito).options[i+1]=new Option(jsonContent.distritos[i].Descripcion, jsonContent.distritos[i].DistritoId , false, false);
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
            document.getElementById('cmb_3_1_7_1_'+indice).options.length=1;
            document.getElementById('cmb_3_1_7_1_'+indice).options[1]=new Option(jsonContent.centrospoblados[0].CategoriaDescripcion, jsonContent.centrospoblados[0].CategoriaId, false, false);
            ponerValorSeleccionado('cmb_3_1_7_1_'+indice, jsonContent.centrospoblados[0].CategoriaId);
        }else{
            mensaje+='El establecimiento de salud no existe.\n';
        }

    }
    return mensaje;
}


////////Centro Atención
var id_centro_tipo='cmb_3_2_1_1_0';
var id_centro_codigo='txt_3_2_3_1_0';
var id_centro_nombre='txt_3_2_2_1_0';

var id_centro_disa='cmb_3_2_4_1_0';
var id_centro_microred='cmb_3_2_5_1_0';
var id_centro_red='cmb_3_2_6_1_0';

var id_centro_dre='cmb_3_2_7_1_0';
var id_centro_ugel='cmb_3_2_8_1_0';


var id_equipo_zonal='cmb_3_1_1_1_0';
var id_gobierno_regional='cmb_3_1_2_1_0';
var id_ccaa_departamento='cmb_3_1_3_1_0';
var id_ccaa_provincia='cmb_3_1_4_1_0';
var id_ccaa_distrito='cmb_3_1_5_1_0';
var id_ccaa_centro_poblado='cmb_3_1_6_1_0';
var id_ccaa_categoria_centro_poblado='cmb_3_1_7_1_0';
var id_ccaa_direccion='txt_3_1_8_1_0';
var id_ccaa_telefono='txt_3_1_9_1_0';
function centroTipo(elemento, indice){
    var mensaje="";
    if(!validacionSubmit){
        //borra si el elegido no coincide con los datos mostrados
        if($(id_centro_tipo).value=='2' && $(id_centro_disa).value!='0'){
            $(id_centro_codigo).value='';
            $(id_centro_nombre).value='';
    
            //ccss
            document.getElementById(id_centro_disa).options.length=1;
            $(id_centro_disa).value='0';
    
            document.getElementById(id_centro_microred).options.length=1;
            $(id_centro_microred).value='0';
    
            document.getElementById(id_centro_red).options.length=1;
            $(id_centro_red).value='0';

        }
        if($(id_centro_tipo).value=='1' && $(id_centro_dre).value!='0'){
            $(id_centro_codigo).value='';
            $(id_centro_nombre).value='';
    
   
            //ccee
            document.getElementById(id_centro_dre).options.length=1;
            $(id_centro_dre).value='0';
    
            document.getElementById(id_centro_ugel).options.length=1;
            $(id_centro_ugel).value='0';
        }
       
        document.getElementById(id_equipo_zonal).options.length=1;
        $(id_equipo_zonal).value='0';
        document.getElementById(id_gobierno_regional).options.length=1;
        $(id_gobierno_regional).value='0';

        document.getElementById(id_ccaa_departamento).options.length=1;
        $(id_ccaa_departamento).value='0';
        document.getElementById(id_ccaa_provincia).options.length=1;
        $(id_ccaa_provincia).value='0';
        document.getElementById(id_ccaa_distrito).options.length=1;
        $(id_ccaa_distrito).value='0';
        $(id_ccaa_direccion).value='';
        $(id_ccaa_telefono).value='';
        
        switch($(elemento.name).value){
            case '1':
                //documentos 209
                habilita('cmb_3_2_9_1_0',false,true);
                habilita('cmb_3_2_9_2_0',true,true);
                habilita('cmb_3_2_9_3_0',true,true);
                habilita('cmb_3_2_9_4_0',true,true);

                //308
                habilita('cmb_3_3_8_1_0',false,true);
                habilita('cmb_3_3_8_2_0',false,true);
                habilita('cmb_3_3_8_3_0',false,true);
                habilita('cmb_3_3_8_4_0',false,true);

                //                //502
                //                habilita('cmb_3_5_2_1_0',true,true);
                //                habilita('cmb_3_5_2_2_0',false,true);
                //                habilita('cmb_3_5_2_3_0',false,true);
                //                habilita('cmb_3_5_2_4_0',false,true);
                //                habilita('cmb_3_5_2_5_0',false,true);
                //                habilita('cmb_3_5_2_6_0',false,true);
                //                habilita('cmb_3_5_2_7_0',true,true);
                //                habilita('cmb_3_5_2_8_0',true,true);
                //                habilita('cmb_3_5_2_9_0',true,true);
              
                //documentos 209
                habilita('txt_3_6_1_1_0',false,true);
                habilita('txt_3_6_1_2_0',false,true);
                habilita('txt_3_6_1_3_0',false,true);
                habilita('txt_3_6_1_4_0',false,true);
                habilita('cmb_3_6_2_1_0',false,true);
                
                habilita('cmb_3_6_3_1_0',false,true);
                habilita('cmb_3_6_3_2_0',false,true);
                habilita('cmb_3_6_3_3_0',false,true);
                habilita('cmb_3_6_3_4_0',false,true);
                habilita('cmb_3_6_3_5_0',false,true);
                
                habilita('cmb_3_6_4_1_0',false,true);
                habilita('cmb_3_6_5_1_0',false,true);
                habilita('cmb_3_6_6_1_0',false,true);
                
                habilita('cmb_3_6_7_1_0',false,true);
                habilita('txt_3_6_7_2_0',false,true);
                break;
            case '2':
                //ccee
                //documentos 209
                habilita('cmb_3_2_9_1_0',true,true);
                habilita('cmb_3_2_9_2_0',true,true);
                habilita('cmb_3_2_9_3_0',false,true);
                habilita('cmb_3_2_9_4_0',true,true);
                
                //308
                habilita('cmb_3_3_8_1_0',true,true);
                habilita('cmb_3_3_8_2_0',true,true);
                habilita('cmb_3_3_8_3_0',true,true);
                habilita('cmb_3_3_8_4_0',true,true);
                
                //                //502
                //                habilita('cmb_3_5_2_1_0',false,true);
                //                habilita('cmb_3_5_2_2_0',true,true);
                //                habilita('cmb_3_5_2_3_0',true,true);
                //                habilita('cmb_3_5_2_4_0',true,true);
                //                habilita('cmb_3_5_2_5_0',true,true);
                //                habilita('cmb_3_5_2_6_0',true,true);
                //                habilita('cmb_3_5_2_7_0',true,true);
                //                habilita('cmb_3_5_2_8_0',true,true);
                //                habilita('cmb_3_5_2_9_0',true,true);
                
                //preguntas 600
                habilita('txt_3_6_1_1_0',true,false);
                habilita('txt_3_6_1_2_0',true,false);
                habilita('txt_3_6_1_3_0',true,false);
                habilita('txt_3_6_1_4_0',true,false);
                habilita('cmb_3_6_2_1_0',true,false);
                
                habilita('cmb_3_6_3_1_0',true,false);
                habilita('cmb_3_6_3_2_0',true,false);
                habilita('cmb_3_6_3_3_0',true,false);
                habilita('cmb_3_6_3_4_0',true,false);
                habilita('cmb_3_6_3_5_0',true,false);
                
                habilita('cmb_3_6_4_1_0',true,false);
                habilita('cmb_3_6_5_1_0',true,false);
                habilita('cmb_3_6_6_1_0',true,false);
                
                habilita('cmb_3_6_7_1_0',true,false);
                habilita('txt_3_6_7_2_0',true,false);
                break;
            default:

                break;
        }
        
    }
    return mensaje;
}
function centroCodigo(elemento, indice){
    var mensaje="";
    if(!validacionSubmit){
        
        if($(id_centro_tipo).value=='1'){
            //ccss
            var url = '../utiles/establecimientosalud.jsp';
            var pars = 'EstablecimientoSaludId='+elemento.value;
            new Ajax.Request( url, {
                method: 'get',
                asynchronous: false,
                parameters: pars,
                onComplete: function(originalRequest){
                    jsonRaw = originalRequest.responseText;
                    jsonContent = eval('(' + jsonRaw + ')');
                }
            });
        
            if(jsonContent.establecimientos[0]!=null){
                //disa
                document.getElementById(id_centro_disa).options.length=1;
                document.getElementById(id_centro_disa).options[1]=new Option(jsonContent.establecimientos[0].DisaDescripcion, jsonContent.establecimientos[0].DisaId, false, false);
                ponerValorSeleccionado(id_centro_disa, jsonContent.establecimientos[0].DisaId);
                habilita(id_centro_disa,false,false);
                //red
                document.getElementById(id_centro_red).options.length=1;
                document.getElementById(id_centro_red).options[1]=new Option(jsonContent.establecimientos[0].RedDescripcion, jsonContent.establecimientos[0].RedId, false, false);
                ponerValorSeleccionado(id_centro_red, jsonContent.establecimientos[0].RedId);
                habilita(id_centro_red,false,false);
                //microred
                document.getElementById(id_centro_microred).options.length=1;
                document.getElementById(id_centro_microred).options[1]=new Option(jsonContent.establecimientos[0].MicroRedDescripcion, jsonContent.establecimientos[0].MicroRedId, false, false);
                ponerValorSeleccionado(id_centro_microred, jsonContent.establecimientos[0].MicroRedId);
                //nombre establecimiento salud
                document.getElementById(id_centro_nombre).value=jsonContent.establecimientos[0].Descripcion;
                
                //alert(jsonContent.establecimientos[0].DepartamentoDescripcion);
                
                //equipo zonal
                document.getElementById(id_equipo_zonal).options.length=1;
                document.getElementById(id_equipo_zonal).options[1]=new Option(jsonContent.establecimientos[0].EquipoZonalDescripcion, jsonContent.establecimientos[0].EquipoZonalId, false, false);
                ponerValorSeleccionado(id_equipo_zonal, jsonContent.establecimientos[0].EquipoZonalId);
                
                //gobierno regional
                document.getElementById(id_gobierno_regional).options.length=1;
                document.getElementById(id_gobierno_regional).options[1]=new Option(jsonContent.establecimientos[0].GobiernoRegionalDescripcion, jsonContent.establecimientos[0].GobiernoRegionalId, false, false);
                ponerValorSeleccionado(id_gobierno_regional, jsonContent.establecimientos[0].GobiernoRegionalId);
                
                
                //departamento
                document.getElementById(id_ccaa_departamento).options.length=1;
                document.getElementById(id_ccaa_departamento).options[1]=new Option(jsonContent.establecimientos[0].DepartamentoDescripcion, jsonContent.establecimientos[0].DepartamentoId, false, false);
                ponerValorSeleccionado(id_ccaa_departamento, jsonContent.establecimientos[0].DepartamentoId);
                
                //provincia
                document.getElementById(id_ccaa_provincia).options.length=1;
                document.getElementById(id_ccaa_provincia).options[1]=new Option(jsonContent.establecimientos[0].ProvinciaDescripcion, jsonContent.establecimientos[0].ProvinciaId, false, false);
                ponerValorSeleccionado(id_ccaa_provincia, jsonContent.establecimientos[0].ProvinciaId);
                
                //distrito
                document.getElementById(id_ccaa_distrito).options.length=1;
                document.getElementById(id_ccaa_distrito).options[1]=new Option(jsonContent.establecimientos[0].DistritoDescripcion, jsonContent.establecimientos[0].DistritoId, false, false);
                ponerValorSeleccionado(id_ccaa_distrito, jsonContent.establecimientos[0].DistritoId);
                
                document.getElementById(id_ccaa_direccion).value='';
                document.getElementById(id_ccaa_telefono).value='';
            }else{
                habilita(id_centro_nombre,false,true);
                habilita(id_centro_disa,false,true);
                habilita(id_centro_microred,false,true);
                habilita(id_centro_red,false,true);
                
                habilita(id_equipo_zonal,false,true);
                habilita(id_gobierno_regional,false,true);
                habilita(id_ccaa_departamento,false,true);
                habilita(id_ccaa_provincia,false,true);
                habilita(id_ccaa_distrito,false,true);
                habilita(id_ccaa_telefono,false,true);
        
                
                mensaje+='El establecimiento de salud no existe.\n';
                mensaje+='['+id_centro_tipo+']';//devuelve el control al tipo de centro atención
            }
            habilita(id_centro_dre,false,true);
            habilita(id_centro_ugel,false,true);
        }else if($(id_centro_tipo).value=='2'){
            //ccee
            var url = '../utiles/centroeducativo.jsp';
            var pars = 'CodigoModular='+elemento.value;
            new Ajax.Request( url, {
                method: 'get',
                asynchronous: false,
                parameters: pars,
                onComplete: function(originalRequest){
                    jsonRaw = originalRequest.responseText;
                    jsonContent = eval('(' + jsonRaw + ')');
                }
            });
        
            if(jsonContent.centroseducativos[0]!=null){
                if(jsonContent.centroseducativos[0].Gestion=='B2'){
                    if(jsonContent.centroseducativos[0].GestionParroquial!='22'){
                        mensaje+="El centro educativo no puede ser parroquial de régimen no gratuito.\n";
                    }
                }
                if(mensaje==''){
                    //dre
                    document.getElementById(id_centro_dre).options.length=1;
                    document.getElementById(id_centro_dre).options[1]=new Option(jsonContent.centroseducativos[0].CodigoDu, jsonContent.centroseducativos[0].CodigoDu, false, false);
                    ponerValorSeleccionado(id_centro_dre, jsonContent.centroseducativos[0].CodigoDu);
                    habilita(id_centro_dre,false,false);
                    //ugel
                    document.getElementById(id_centro_ugel).options.length=1;
                    document.getElementById(id_centro_ugel).options[1]=new Option(jsonContent.centroseducativos[0].CodigoDu, jsonContent.centroseducativos[0].CodigoDu, false, false);
                    ponerValorSeleccionado(id_centro_ugel, jsonContent.centroseducativos[0].CodigoDu);
                    habilita(id_centro_ugel,false,false);
                    //nombre ie
                    document.getElementById(id_centro_nombre).value=jsonContent.centroseducativos[0].Descripcion ;
                    //direccion
                    //document.getElementById('txt_1_4_9_1_'+indice).value=jsonContent.centroseducativos[0].Direccion+' '+jsonContent.centroseducativos[0].NumeroCalle ;
                    
                    
                    //equipo zonal
                    document.getElementById(id_equipo_zonal).options.length=1;
                    document.getElementById(id_equipo_zonal).options[1]=new Option(jsonContent.centroseducativos[0].EquipoZonalDescripcion, jsonContent.centroseducativos[0].EquipoZonalId, false, false);
                    ponerValorSeleccionado(id_equipo_zonal, jsonContent.centroseducativos[0].EquipoZonalId);
                
                    //gobierno regional
                    document.getElementById(id_gobierno_regional).options.length=1;
                    document.getElementById(id_gobierno_regional).options[1]=new Option(jsonContent.centroseducativos[0].GobiernoRegionalDescripcion, jsonContent.centroseducativos[0].GobiernoRegionalId, false, false);
                    ponerValorSeleccionado(id_gobierno_regional, jsonContent.centroseducativos[0].GobiernoRegionalId);
                
                    
                    //departamento
                    document.getElementById(id_ccaa_departamento).options.length=1;
                    document.getElementById(id_ccaa_departamento).options[1]=new Option(jsonContent.centroseducativos[0].DepartamentoDescripcion, jsonContent.centroseducativos[0].DepartamentoId, false, false);
                    ponerValorSeleccionado(id_ccaa_departamento, jsonContent.centroseducativos[0].DepartamentoId);
                
                    //provincia
                    document.getElementById(id_ccaa_provincia).options.length=1;
                    document.getElementById(id_ccaa_provincia).options[1]=new Option(jsonContent.centroseducativos[0].ProvinciaDescripcion, jsonContent.centroseducativos[0].ProvinciaId, false, false);
                    ponerValorSeleccionado(id_ccaa_provincia, jsonContent.centroseducativos[0].ProvinciaId);
                
                    //distrito
                    document.getElementById(id_ccaa_distrito).options.length=1;
                    document.getElementById(id_ccaa_distrito).options[1]=new Option(jsonContent.centroseducativos[0].DistritoDescripcion, jsonContent.centroseducativos[0].DistritoId, false, false);
                    ponerValorSeleccionado(id_ccaa_distrito, jsonContent.centroseducativos[0].DistritoId);
                
                    document.getElementById(id_ccaa_direccion).value=jsonContent.centroseducativos[0].Direccion+' '+jsonContent.centroseducativos[0].NumeroCalle;
                    document.getElementById(id_ccaa_telefono).value=jsonContent.centroseducativos[0].Telefono;
                }
            
            
            }else{
                habilita(id_centro_nombre,false,true);
                habilita(id_centro_dre,false,true);
                habilita(id_centro_ugel,false,true);
                
                habilita(id_equipo_zonal,false,true);
                habilita(id_gobierno_regional,false,true);
                habilita(id_ccaa_departamento,false,true);
                habilita(id_ccaa_provincia,false,true);
                habilita(id_ccaa_distrito,false,true);
                habilita(id_ccaa_telefono,false,true);
         
                mensaje+='El centro educativo no existe.\n';
                mensaje+='['+id_centro_tipo+']';//devuelve el control al tipo de centro atención
            }
            habilita(id_centro_disa,false,true);
            habilita(id_centro_microred,false,true);
            habilita(id_centro_red,false,true);
        }else{
            $(id_centro_codigo).value='';
            mensaje+='Debe elegir el tipo de centro de atención.\n';
            mensaje+='['+id_centro_tipo+']';//devuelve el control al tipo de centro atención
        }

    }
    return mensaje;
}

var id_centro_agua='cmb_3_2_10_1_0';
var id_centro_agua_otros='txt_3_2_10_2_0';
function centroAgua(elemento,indice){
    var mensaje='';
    switch($(elemento.name).value){
        case '6':
            //otros
            habilita(id_centro_agua_otros,true,false);
            break;
        default:
            //el resto
            habilita(id_centro_agua_otros,false,true);
            break;
    }
    return mensaje;
}

        
//////////Condiciones almacenamiento
var id_condiciones_area_cuales='txt_3_3_3_1_0';
var id_Almacenes_cuatro_1='cmb_3_3_4_1_0';
var id_Almacenes_cuatro_2='cmb_3_3_4_2_0';
var id_Almacenes_cuatro_3='cmb_3_3_4_3_0';
var id_Almacenes_cuatro_4='cmb_3_3_4_4_0';
var id_Almacenes_cuatro_5='cmb_3_3_4_5_0';
var id_Almacenes_cuatro_6='cmb_3_3_4_6_0';
var id_Almacenes_3_5='cmb_3_3_5_1_0';
var id_Almacenes_3_6='cmb_3_3_6_1_0';
var id_Almacenes_3_7_1='rc_3_3_7_1_0';
var id_Almacenes_3_7_2='rc_3_3_7_2_0';
var id_Almacenes_3_7_3='rc_3_3_7_3_0';
var id_Almacenes_3_7_4='rc_3_3_7_4_0';
var id_Almacenes_3_7_5='rc_3_3_7_5_0';
var id_Almacenes_3_7_6='rc_3_3_7_6_0';
var id_Almacenes_3_8_1='cmb_3_3_8_1_0';
var id_Almacenes_3_8_2='cmb_3_3_8_2_0';
var id_Almacenes_3_8_3='cmb_3_3_8_3_0';
var id_Almacenes_3_8_4='cmb_3_3_8_4_0';
var id_Almacenes_3_9_1='txt_3_3_9_1_0';
var id_Almacenes_4_1_1='cmb_3_4_1_1_0';
var id_Almacenes_4_1_2='txt_3_4_1_2_0';
var id_Almacenes_4_1_3='txt_3_4_1_3_0';
var id_Almacenes_4_1_4='txt_3_4_1_4_0';
var id_Almacenes_4_1_5='txt_3_4_1_5_0';
var id_almacenes_5_1_1='rc_3_5_1_1_0';
var id_almacenes_5_1_2='rc_3_5_1_2_0';
var id_almacenes_5_1_3='rc_3_5_1_3_0';
var id_almacenes_5_1_4='rc_3_5_1_4_0';
var id_almacenes_5_2_1='rc_3_5_2_1_0';
var id_almacenes_5_2_2='rc_3_5_2_2_0';
var id_almacenes_5_2_3='rc_3_5_2_3_0';
var id_almacenes_5_2_4='rc_3_5_2_4_0';
var id_almacenes_5_2_5='rc_3_5_2_5_0';
var id_almacenes_5_2_6='rc_3_5_2_6_0';
var id_almacenes_5_2_7='rc_3_5_2_7_0';
var id_almacenes_5_2_8='rc_3_5_2_8_0';
var id_almacenes_5_2_9='rc_3_5_2_9_0';



function condicionesArea(elemento,indice){
    var mensaje='';
    switch($(elemento.name).value){

         case '1':

         habilita(id_condiciones_area_cuales,false,true);
            habilita(id_Almacenes_cuatro_1,true,false);
            habilita(id_Almacenes_cuatro_2,true,false);
            habilita(id_Almacenes_cuatro_3,true,false);
            habilita(id_Almacenes_cuatro_4,true,false);
            habilita(id_Almacenes_cuatro_5,true,false);
            habilita(id_Almacenes_cuatro_6,true,false);
            habilita(id_Almacenes_3_5,true,false);
            habilita(id_Almacenes_3_6,true,false);
            habilita(id_Almacenes_3_7_1,true,false);
            habilita(id_Almacenes_3_7_2,true,false);
            habilita(id_Almacenes_3_7_3,true,false);
            habilita(id_Almacenes_3_7_4,true,false);
            habilita(id_Almacenes_3_7_5,true,false);
            habilita(id_Almacenes_3_7_6,true,false);
            habilita(id_Almacenes_3_8_1,true,false);
            habilita(id_Almacenes_3_8_2,true,false);
            habilita(id_Almacenes_3_8_3,true,false);
            habilita(id_Almacenes_3_8_4,true,false);
           habilita(id_Almacenes_3_9_1,true,false);
    habilita(id_Almacenes_4_1_1,true,false);
     habilita(id_Almacenes_4_1_2,true,false);
      habilita(id_Almacenes_4_1_3,true,false);
       habilita(id_Almacenes_4_1_4,true,false);
        habilita(id_Almacenes_4_1_5,true,false);
        habilita(id_almacenes_5_1_1,true,false);
        habilita(id_almacenes_5_1_2,true,false);
        habilita(id_almacenes_5_1_3,true,false);
        habilita(id_almacenes_5_1_4,true,false);
        habilita(id_almacenes_5_2_1,true,false);
        habilita(id_almacenes_5_2_2,true,false);
        habilita(id_almacenes_5_2_3,true,false);
        habilita(id_almacenes_5_2_4,true,false);
        habilita(id_almacenes_5_2_5,true,false);
        habilita(id_almacenes_5_2_6,true,false);
        habilita(id_almacenes_5_2_7,true,false);
        habilita(id_almacenes_5_2_8,true,false);
        habilita(id_almacenes_5_2_9,true,false);

break;

        case '3':
    
            habilita(id_condiciones_area_cuales,false,true);
            habilita(id_Almacenes_cuatro_1,false,true);
            habilita(id_Almacenes_cuatro_2,false,true);
            habilita(id_Almacenes_cuatro_3,false,true);
            habilita(id_Almacenes_cuatro_4,false,true);
            habilita(id_Almacenes_cuatro_5,false,true);
            habilita(id_Almacenes_cuatro_6,false,true);
            habilita(id_Almacenes_3_5,false,true);
            habilita(id_Almacenes_3_6,false,true);
            habilita(id_Almacenes_3_7_1,false,true);
            habilita(id_Almacenes_3_7_2,false,true);
            habilita(id_Almacenes_3_7_3,false,true);
            habilita(id_Almacenes_3_7_4,false,true);
            habilita(id_Almacenes_3_7_5,false,true);
            habilita(id_Almacenes_3_7_6,false,true);
            habilita(id_Almacenes_3_8_1,false,true);
            habilita(id_Almacenes_3_8_2,false,true);
            habilita(id_Almacenes_3_8_3,false,true);
            habilita(id_Almacenes_3_8_4,false,true);
           habilita(id_Almacenes_3_9_1,false,true);
    habilita(id_Almacenes_4_1_1,false,true);
     habilita(id_Almacenes_4_1_2,false,true);
      habilita(id_Almacenes_4_1_3,false,true);
       habilita(id_Almacenes_4_1_4,false,true);
        habilita(id_Almacenes_4_1_5,false,true);
        habilita(id_almacenes_5_1_1,false,true);
        habilita(id_almacenes_5_1_2,false,true);
        habilita(id_almacenes_5_1_3,false,true);
        habilita(id_almacenes_5_1_4,false,true);
        habilita(id_almacenes_5_2_1,false,true);
        habilita(id_almacenes_5_2_2,false,true);
        habilita(id_almacenes_5_2_3,false,true);
        habilita(id_almacenes_5_2_4,false,true);
        habilita(id_almacenes_5_2_5,false,true);
        habilita(id_almacenes_5_2_6,false,true);
        habilita(id_almacenes_5_2_7,false,true);
        habilita(id_almacenes_5_2_8,false,true);
        habilita(id_almacenes_5_2_9,false,true);


            break;
        default:
            //el resto
habilita(id_condiciones_area_cuales,true,false);
            habilita(id_Almacenes_cuatro_1,true,false);
            habilita(id_Almacenes_cuatro_2,true,false);
            habilita(id_Almacenes_cuatro_3,true,false);
            habilita(id_Almacenes_cuatro_4,true,false);
            habilita(id_Almacenes_cuatro_5,true,false);
            habilita(id_Almacenes_cuatro_6,true,false);
            habilita(id_Almacenes_3_5,true,false);
            habilita(id_Almacenes_3_6,true,false);
            habilita(id_Almacenes_3_7_1,true,false);
            habilita(id_Almacenes_3_7_2,true,false);
            habilita(id_Almacenes_3_7_3,true,false);
            habilita(id_Almacenes_3_7_4,true,false);
            habilita(id_Almacenes_3_7_5,true,false);
            habilita(id_Almacenes_3_7_6,true,false);
            habilita(id_Almacenes_3_8_1,true,false);
            habilita(id_Almacenes_3_8_2,true,false);
            habilita(id_Almacenes_3_8_3,true,false);
            habilita(id_Almacenes_3_8_4,true,false);
           habilita(id_Almacenes_3_9_1,true,false);
    habilita(id_Almacenes_4_1_1,true,false);
     habilita(id_Almacenes_4_1_2,true,false);
      habilita(id_Almacenes_4_1_3,true,false);
       habilita(id_Almacenes_4_1_4,true,false);
        habilita(id_Almacenes_4_1_5,true,false);
        habilita(id_almacenes_5_1_1,true,false);
        habilita(id_almacenes_5_1_2,true,false);
        habilita(id_almacenes_5_1_3,true,false);
        habilita(id_almacenes_5_1_4,true,false);
        habilita(id_almacenes_5_2_1,true,false);
        habilita(id_almacenes_5_2_2,true,false);
        habilita(id_almacenes_5_2_3,true,false);
        habilita(id_almacenes_5_2_4,true,false);
        habilita(id_almacenes_5_2_5,true,false);
        habilita(id_almacenes_5_2_6,true,false);
        habilita(id_almacenes_5_2_7,true,false);
        habilita(id_almacenes_5_2_8,true,false);
        habilita(id_almacenes_5_2_9,true,false);

            break;
    }
    return mensaje;
}


var id_condiciones_alimentos_1='cmb_3_3_8_1_0';
var id_condiciones_alimentos_2='cmb_3_3_8_2_0';
var id_condiciones_alimentos_3='cmb_3_3_8_3_0';
var id_condiciones_alimentos_4='cmb_3_3_8_4_0';
var id_condiciones_alimentos_porque='txt_3_3_9_1_0';


var id_condiciones_contaminantes='cmb_3_3_6_1_0';
var id_condiciones_contaminantes_observados='rc_3_3_7_1_0';
function condicionesSaldo(elemento,indice){
    var mensaje='';
    switch($(elemento.name).value){
        case '1':
            //si
          //  habilita(id_condiciones_contaminantes,true,false);
           // habilita(id_condiciones_contaminantes_observados,true,false);
           // if($(id_centro_tipo).value=='2'){
            //    habilita(id_condiciones_alimentos_1,true,false);
             //   habilita(id_condiciones_alimentos_2,true,false);
           //     habilita(id_condiciones_alimentos_3,true,false);
            //    habilita(id_condiciones_alimentos_4,true,false);
           // }

           // habilita(id_condiciones_alimentos_porque,true,false);
            habilita(id_Almacenes_3_6,true,false);
            habilita(id_Almacenes_3_7_1,true,false);
            habilita(id_Almacenes_3_7_2,true,false);
            habilita(id_Almacenes_3_7_3,true,false);
            habilita(id_Almacenes_3_7_4,true,false);
            habilita(id_Almacenes_3_7_5,true,false);
            habilita(id_Almacenes_3_7_6,true,false);
            habilita(id_Almacenes_3_8_1,true,false);
            habilita(id_Almacenes_3_8_2,true,false);
            habilita(id_Almacenes_3_8_3,true,false);
            habilita(id_Almacenes_3_8_4,true,false);
           habilita(id_Almacenes_3_9_1,true,false);
    habilita(id_Almacenes_4_1_1,true,false);
     habilita(id_Almacenes_4_1_2,true,false);
      habilita(id_Almacenes_4_1_3,true,false);
       habilita(id_Almacenes_4_1_4,true,false);
        habilita(id_Almacenes_4_1_5,true,false);
        habilita(id_almacenes_5_1_1,true,false);
        habilita(id_almacenes_5_1_2,true,false);
        habilita(id_almacenes_5_1_3,true,false);
        habilita(id_almacenes_5_1_4,true,false);
        habilita(id_almacenes_5_2_1,true,false);
        habilita(id_almacenes_5_2_2,true,false);
        habilita(id_almacenes_5_2_3,true,false);
        habilita(id_almacenes_5_2_4,true,false);
        habilita(id_almacenes_5_2_5,true,false);
        habilita(id_almacenes_5_2_6,true,false);
        habilita(id_almacenes_5_2_7,true,false);
        habilita(id_almacenes_5_2_8,true,false);
        habilita(id_almacenes_5_2_9,true,false);

            break;
        default:
            //el resto
            //habilita(id_condiciones_contaminantes,false,true);
            //habilita(id_condiciones_contaminantes_observados,false,true);
            //if($(id_centro_tipo).value=='2'){
             //   habilita(id_condiciones_alimentos_1,false,true);
             //   habilita(id_condiciones_alimentos_2,false,true);
              //  habilita(id_condiciones_alimentos_3,false,true);
               // habilita(id_condiciones_alimentos_4,false,true);
           // }

            //habilita(id_condiciones_alimentos_porque,false,true);
            habilita(id_Almacenes_3_6,true,false);
habilita(id_Almacenes_3_7_1,true,false);
habilita(id_Almacenes_3_7_2,true,false);
habilita(id_Almacenes_3_7_3,true,false);
habilita(id_Almacenes_3_7_4,true,false);
habilita(id_Almacenes_3_7_5,true,false);
habilita(id_Almacenes_3_7_6,true,false);
            habilita(id_Almacenes_3_8_1,false,true);
            habilita(id_Almacenes_3_8_2,false,true);
            habilita(id_Almacenes_3_8_3,false,true);
            habilita(id_Almacenes_3_8_4,false,true);
           habilita(id_Almacenes_3_9_1,false,true);
    habilita(id_Almacenes_4_1_1,false,true);
     habilita(id_Almacenes_4_1_2,false,true);
      habilita(id_Almacenes_4_1_3,false,true);
       habilita(id_Almacenes_4_1_4,false,true);
        habilita(id_Almacenes_4_1_5,false,true);
        habilita(id_almacenes_5_1_1,false,true);
        habilita(id_almacenes_5_1_2,false,true);
        habilita(id_almacenes_5_1_3,false,true);
        habilita(id_almacenes_5_1_4,false,true);
        habilita(id_almacenes_5_2_1,false,true);
        habilita(id_almacenes_5_2_2,false,true);
        habilita(id_almacenes_5_2_3,false,true);
        habilita(id_almacenes_5_2_4,false,true);
        habilita(id_almacenes_5_2_5,false,true);
        habilita(id_almacenes_5_2_6,false,true);
        habilita(id_almacenes_5_2_7,false,true);
        habilita(id_almacenes_5_2_8,false,true);
        habilita(id_almacenes_5_2_9,false,true);



            break;
    }
    return mensaje;
}
function condicionesAgentes(elemento,indice){
    var mensaje='';
    switch($(elemento.name).value){
        case '1':
            //si
            habilita(id_condiciones_contaminantes_observados,true,false);
            break;
        default:
            //el resto
            habilita(id_condiciones_contaminantes_observados,false,true);
            break;
    }
    return mensaje;
}


function condicionesAlimento1(elemento,indice){
    var mensaje='';
    habilitaCondicionesPorque();
    return mensaje;
}       
        
function condicionesAlimento2(elemento,indice){
    var mensaje='';
    habilitaCondicionesPorque();
    return mensaje;
}       
  
function condicionesAlimento3(elemento,indice){
    var mensaje='';
    habilitaCondicionesPorque();
    return mensaje;
}       
  
function condicionesAlimento4(elemento,indice){
    var mensaje='';
    habilitaCondicionesPorque();
    return mensaje;
}
function habilitaCondicionesPorque(){
    if($(id_condiciones_alimentos_1).value=='1' || $(id_condiciones_alimentos_2).value=='1'  || $(id_condiciones_alimentos_3).value=='1'  || $(id_condiciones_alimentos_4).value=='1' ){
        habilita(id_condiciones_alimentos_porque,true,false);
    }else{
        habilita(id_condiciones_alimentos_porque,false,true);
    }
    
}

/////////alimentos almacenados
var id_almacenados_alimento='cmb_3_4_1_1_';
var id_tabla_almacenados_alimento='txt_3_4_1';
function almacenadosAlimento(elemento,indice){
    var mensaje='';
    var alimento=$(id_almacenados_alimento+indice).value;
    
    for(var i=0;i<=parseInt($(id_tabla_almacenados_alimento).value,10);i++){
        if(indice!=i){
            if($(id_almacenados_alimento+i).value!=0){
                if($(id_almacenados_alimento+i).value==alimento ){
                    mensaje+='El alimento ya existe.\n';
                }
            }
           
        }
    }
    return mensaje;
}
        
var id_almacenados_basura='cmb_3_6_7_1_0';
var id_almacenados_basura_otro='txt_3_6_7_2_0';
function almacenadosBasura(elemento,indice){
    var mensaje='';
    switch($(elemento.name).value){
        case '5':
            //otro
            habilita(id_almacenados_basura_otro,true,false);
            break;
        default:
            //el resto
            habilita(id_almacenados_basura_otro,false,true);
            break;
    }
    return mensaje;
}  

var id_603_1='cmb_3_6_3_1_0';
var id_603_2='cmb_3_6_3_2_0';
var id_603_3='cmb_3_6_3_3_0';
var id_603_4='cmb_3_6_3_4_0';
var id_603_5='cmb_3_6_3_5_0';
function almacenadosPreparacion(elemento,indice){
    var mensaje='';
    switch($(elemento.name).value){
        case '3':
            //otro
            habilita(id_603_1,false,true);
            habilita(id_603_2,false,true);
            habilita(id_603_3,false,true);
            habilita(id_603_4,false,true);
            habilita(id_603_5,false,true);
            break;
        default:
            //el resto
            habilita(id_603_1,true,false);
            habilita(id_603_2,true,false);
            habilita(id_603_3,true,false);
            habilita(id_603_4,true,false);
            habilita(id_603_5,true,false);
            break;
    }
    return mensaje;
}
   
        
///////// Prueba Físico Sensorial
function pruebaFisicoSensorial(elemento){
    var seleccionado=false;
    for(var i=0; i < elemento.length; i++){
        //alert(elemento[i].checked);
        if(elemento[i].checked){
            seleccionado=true;
        }
    }

    if(!seleccionado){
        for(var i=0; i < elemento.length; i++){
            elemento[i].disabled=false;
        }
    }else{
        if(elemento[0].checked){
            elemento[0].disabled=false;
            elemento[1].disabled=true;
            elemento[2].disabled=false;
            elemento[3].disabled=true;
            elemento[4].disabled=true;

            elemento[1].checked=false;
            elemento[3].checked=false;
            elemento[4].checked=false;

        }else{

            if(elemento[1].checked){
                elemento[0].disabled=true;
                elemento[1].disabled=false;
                elemento[2].disabled=false;
                elemento[3].disabled=true;
                elemento[4].disabled=true;

                elemento[0].checked=false;
                elemento[3].checked=false;
                elemento[4].checked=false;

            }else{
                if(elemento[2].checked){
                    elemento[0].disabled=false;
                    elemento[1].disabled=false;
                    elemento[2].disabled=false;
                    elemento[3].disabled=true;
                    elemento[4].disabled=true;


                    elemento[3].checked=false;
                    elemento[4].checked=false;
                }else{
                    if(elemento[3].checked){
                        elemento[0].disabled=true;
                        elemento[1].disabled=true;
                        elemento[2].disabled=true;
                        elemento[3].disabled=false;
                        elemento[4].disabled=true;

                        elemento[0].checked=false;
                        elemento[1].checked=false;
                        elemento[2].checked=false;
                        elemento[4].checked=false;

                    }else{
                        if(elemento[4].checked){
                            elemento[0].disabled=true;
                            elemento[1].disabled=true;
                            elemento[2].disabled=true;
                            elemento[3].disabled=true;
                            elemento[4].disabled=false;

                            elemento[0].checked=false;
                            elemento[1].checked=false;
                            elemento[2].checked=false;
                            elemento[3].checked=false;
                        }
                    }
                }

            }
        }
    }
}
function pruebaFisicoSensorial1(elemento,indice){
    var mensaje='';
    pruebaFisicoSensorial(elemento);

    if(elemento[2].checked){
        if(elemento[0].checked==false && elemento[1].checked==false){
            mensaje='Si marca la opción 3 debe elegir la opcion 1 ó 2 ';
        }
    }
    return mensaje;
}
function pruebaFisicoSensorial2(elemento,indice){
    var mensaje='';
    pruebaFisicoSensorial(elemento);
    if(elemento[2].checked){
        if(elemento[0].checked==false && elemento[1].checked==false){
            mensaje='Si marca la opción 3 debe elegir la opcion 1 ó 2 ';
        }
    }
    return mensaje;
}
function pruebaFisicoSensorial3(elemento,indice){
    var mensaje='';
    pruebaFisicoSensorial(elemento);
    if(elemento[2].checked){
        if(elemento[0].checked==false && elemento[1].checked==false){
            mensaje='Si marca la opción 3 debe elegir la opcion 1 ó 2 ';
        }
    }
    return mensaje;
}
function pruebaFisicoSensorial4(elemento,indice){
    var mensaje='';
    pruebaFisicoSensorial(elemento);
    if(elemento[2].checked){
        if(elemento[0].checked==false && elemento[1].checked==false){
            mensaje='Si marca la opción 3 debe elegir la opcion 1 ó 2 ';
        }
    }
    return mensaje;
}
        
        
        
        
        
        
        
        
