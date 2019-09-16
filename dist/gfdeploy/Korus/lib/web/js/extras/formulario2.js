/////////Domicilio
var id_departamento='cmb_2_1_1_1_0';
var id_provincia='cmb_2_1_2_1_0';
var id_distrito='cmb_2_1_3_1_0';
var id_centropoblado='cmb_2_1_4_1_0';



//////estrellitas post
function incluircapitulo(){
var mensaje="";
    if(!validacionSubmit){
    if($(id_departamento).value!=0 &&
       $(id_provincia).value!=0 &&
    $(id_distrito).value!=0 &&
document.getElementsByName('rc_2_0_0_1_0')[0].checked){



      url = '../utiles/esDepartamentos.jsp';
          new Ajax.Request( url, {
            method: 'get',
            asynchronous: false,
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            }
        });

        indice=0;
        var sw1=0;

        var departId=$(id_departamento).value;
        var provId=$(id_provincia).value;
        var distId=$(id_distrito).value;

        for (i = 0; i < jsonContent.departamentos.length; i++) {
            if(jsonContent.departamentos[i].DepartamentoId==departId)
              sw1=1;
            if(sw1==1 && jsonContent.departamentos[i].ProvinciaId==provId)
              sw1=2;
            if(sw1==2 && jsonContent.departamentos[i].DistritoId==distId)
              sw1=3;
        }
        if(sw1!=3){
            mensaje+="No pertenece al ambito del Programa Multimicronutrientes\n";
           
           habilita($(id_departamento).name, true,true);
           document.getElementById(id_provincia).options.length=1;
           document.getElementById(id_distrito).options.length=1;
         
        }
        else{
            alert("ATENCION\n Se incluirá el capítulo Estrellitas Beneficiarios");
               habilita('cmb_2_8_12_1_0', true, false);
            habilita('cmb_2_8_13_1_0', true, false);
            habilita('txt_2_8_13_2_0', true, false);
            habilita('txt_2_8_14_1_0', true, false);
            habilita('cmb_2_8_15_1_0', true, false);
            habilita('txt_2_8_16_1_0', true, false);
            habilita('cmb_2_8_17_1_0', true, false);
            habilita('cmb_2_8_18_1_0', true, false);
            habilita('cmb_2_8_19_1_0', true, false);
            habilita('cmb_2_8_20_1_0', true, false);
            habilita('cmb_2_8_20_2_0', true, false);
            habilita('cmb_2_8_20_3_0', true, false);
            habilita('cmb_2_8_20_4_0', true, false);
            habilita('cmb_2_8_21_1_0', true, false);
            habilita('cmb_2_8_22_1_0', true, false);
            habilita('cmb_2_8_23_1_0', true, false);
            habilita('cmb_2_8_24_1_0', true, false);
            habilita('cmb_2_8_25_1_0', true, false);

        }







    }
        if(!document.getElementsByName('rc_2_0_0_1_0')[0].checked){
           habilita('cmb_2_8_12_1_0', false,true);
            habilita('cmb_2_8_13_1_0',false,true);
            habilita('txt_2_8_13_2_0',false,true);
            habilita('txt_2_8_14_1_0',false,true);
            habilita('cmb_2_8_15_1_0',false,true);
            habilita('txt_2_8_16_1_0',false,true);
            habilita('cmb_2_8_17_1_0',false,true);
            habilita('cmb_2_8_18_1_0',false,true);
            habilita('cmb_2_8_19_1_0',false,true);
           habilita('cmb_2_8_20_1_0',false,true);
            habilita('cmb_2_8_20_2_0',false,true);
            habilita('cmb_2_8_20_3_0',false,true);
            habilita('cmb_2_8_20_4_0',false,true);
            habilita('cmb_2_8_21_1_0',false,true);
            habilita('cmb_2_8_22_1_0',false,true);
            habilita('cmb_2_8_23_1_0',false,true);
            habilita('cmb_2_8_24_1_0',false,true);
            habilita('cmb_2_8_25_1_0',false,true);
        }

    }
    return mensaje;
    
}

//2_8_9_1_0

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

   //------------------------------------------------------------------------------------------------------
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

        var ubi=$(id_departamento).value+$(id_provincia).value+$(elemento.name).value;


      //================================================================

      url = '../utiles/esDepartamentos.jsp';
          new Ajax.Request( url, {
            method: 'get',
            asynchronous: false,
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            }
        });
       
        indice=0;
        var sw1=0;

        var departId=ubi.substring(0,2);
        var provId=ubi.substring(2,4);
        var distId=ubi.substring(4,6);

        for (i = 0; i < jsonContent.departamentos.length; i++) {
            if(jsonContent.departamentos[i].DepartamentoId==departId)
              sw1=1;
            if(sw1==1 && jsonContent.departamentos[i].ProvinciaId==provId)
              sw1=2;
            if(sw1==2 && jsonContent.departamentos[i].DistritoId==distId)
              sw1=3;
        }
        if(sw1!=3 && document.getElementsByName('rc_2_0_0_1_0')[0].checked){
            
            mensaje+="No pertenece al ambito del Programa Multimicronutrientes\n";            
            document.getElementsByName('rc_2_0_0_1_0')[0].checked=false;
            habilita('cmb_2_8_12_1_0', false,true);
            habilita('cmb_2_8_13_1_0',false,true);
            habilita('txt_2_8_13_2_0',false,true);
            habilita('txt_2_8_14_1_0',false,true);
            habilita('cmb_2_8_15_1_0',false,true);
            habilita('txt_2_8_16_1_0',false,true);
            habilita('cmb_2_8_17_1_0',false,true);
            habilita('cmb_2_8_18_1_0',false,true);
            habilita('cmb_2_8_19_1_0',false,true);
           habilita('cmb_2_8_20_1_0',false,true);
            habilita('cmb_2_8_20_2_0',false,true);
            habilita('cmb_2_8_20_3_0',false,true);
            habilita('cmb_2_8_20_4_0',false,true);
            habilita('cmb_2_8_21_1_0',false,true);
            habilita('cmb_2_8_22_1_0',false,true);
            habilita('cmb_2_8_23_1_0',false,true);
            habilita('cmb_2_8_24_1_0',false,true);
            habilita('cmb_2_8_25_1_0',false,true);
        }

        if(sw1==3 && document.getElementsByName('rc_2_0_0_1_0')[0].checked){
             alert("ATENCION\n Se incluirá el capítulo Estrellitas Beneficiarios");
               habilita('cmb_2_8_12_1_0', true, false);
            habilita('cmb_2_8_13_1_0', true, false);
            habilita('txt_2_8_13_2_0', true, false);
            habilita('txt_2_8_14_1_0', true, false);
            habilita('cmb_2_8_15_1_0', true, false);
            habilita('txt_2_8_16_1_0', true, false);
            habilita('cmb_2_8_17_1_0', true, false);
            habilita('cmb_2_8_18_1_0', true, false);
            habilita('cmb_2_8_19_1_0', true, false);
            habilita('cmb_2_8_20_1_0', true, false);
            habilita('cmb_2_8_20_2_0', true, false);
            habilita('cmb_2_8_20_3_0', true, false);
            habilita('cmb_2_8_20_4_0', true, false);
            habilita('cmb_2_8_21_1_0', true, false);
            habilita('cmb_2_8_22_1_0', true, false);
            habilita('cmb_2_8_23_1_0', true, false);
            habilita('cmb_2_8_24_1_0', true, false);
            habilita('cmb_2_8_25_1_0', true, false);

        }


     //===========================================================================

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
            document.getElementById('cmb_2_1_5_1_'+indice).options.length=1;
            document.getElementById('cmb_2_1_5_1_'+indice).options[1]=new Option(jsonContent.centrospoblados[0].CategoriaDescripcion, jsonContent.centrospoblados[0].CategoriaId, false, false);
            ponerValorSeleccionado('cmb_2_1_5_1_'+indice, jsonContent.centrospoblados[0].CategoriaId);
        }else{
            mensaje+='El establecimiento de salud no existe.\n';
        }

    }
    return mensaje;
}

///////Familia
var id_fam_total='txt_2_2_1_1_0';
var id_fam_menor3='txt_2_2_2_1_0';
var id_fam_3a5='txt_2_2_2_2_0';
var id_fam_6a12='txt_2_2_2_3_0';
var id_fam_gestante_lactante='txt_2_2_2_4_0';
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
//funciones comunes a la validación de la familia
var id_401='cmb_2_4_1_1_0';
var id_402='txt_2_4_2_1_0';
var id_403='txt_2_4_3_1_0';
var id_404='cmb_2_4_4_1_0';
var id_405='cmb_2_4_5_1_0';
var id_406='cmb_2_4_6_1_0';
var id_407='cmb_2_4_7_1_0';


var id_803='cmb_2_8_3_1_0';//803
var id_804='cmb_2_8_4_1_0';//804
var id_805='cmb_2_8_5_1_0';//805
var id_801_1='cmb_2_8_8_1_0';//808 -1 
var id_801_2='txt_2_8_8_2_0';//808 -2 
var id_801_3='cmb_2_8_8_3_0';//808 -3 
var id_901_1='cmb_2_8_9_1_0';//908 -1 



var id_802_1='cmb_2_8_2_1_0';
var id_802_2='cmb_2_8_2_2_0';
var id_802_3='cmb_2_8_2_3_0';
var id_802_4='cmb_2_8_2_4_0';
var id_802_5='cmb_2_8_2_5_0';

var md_805='cmb_2_8_9_1_0';
var md_806='cmb_2_8_10_1_0';
var md_807='cmb_2_8_11_1_0';
var md_808='cmb_2_8_4_1_0';
var md_809='cmb_2_8_3_1_0';
var md_810='cmb_2_8_5_1_0';
var md_811_1='cmb_2_8_8_1_0';//808 -1
var md_811_2='txt_2_8_8_2_0';//808 -2
var md_811_3='cmb_2_8_8_3_0';//808 -3



function hablitaPreparacionUso(nombre, opcion, estado, borrarDatos){
    var elemento=document.getElementsByName(nombre);
    if(!validacionSubmit){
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
}
function validaFamilia(){
    var mensaje="";
    if(!validacionSubmit){
    if(!validaMenorFamilia()){
        mensaje+='El número de beneficiarios(202) no puede ser mayor al total de miembros de la familia(201).\n';
        mensaje+='['+id_fam_total+']';//devuelve el control total de la familia
    }else if(!validaCeroFamilia()){
        mensaje+='El número de beneficiarios(202) no pueden ser todos cero.\n';
    }
    if(mensaje==''){
        habilita(id_401, true, false);
        habilita(id_402, true, false);
        habilita(id_403, true, false);
        habilita(id_404, true, false);
        habilita(id_405, true, false);
        habilita(id_406, true, false);
        habilita(id_407, true, false);
        
        habilita(md_805, true, false);
        habilita(md_806, true, false);
        habilita(md_807, true, false);
        habilita(md_808, true, false);
        habilita(md_809, true, false);
        habilita(md_810, true, false);
        habilita(md_811_1, true, false);
        habilita(md_811_2, true, false);
        habilita(md_811_3, true, false);

        for(var j=1;j<=4;j++){
            habilita('rc_2_8_2_'+j+'_0',true,false);
        }
        if($(id_fam_menor3).value=='0' && $(id_fam_3a5).value=='0' && $(id_fam_6a12).value=='0' ){
            //sólo madre gestante
            if($(id_fam_gestante_lactante).value!='' && $(id_fam_gestante_lactante).value!='0'){
                habilita(md_805,false, true);
                habilita(md_806,false, true);
                habilita(md_807,false, true);
                habilita(md_808,false, true);
                habilita(md_809,false, true);
                habilita(md_810,false, true);
                habilita(md_811_1,false, true);
                habilita(md_811_2,false, true);
                habilita(md_811_3,false, true);
              //  habilita('rc_2_8_1_'+2+'_0',true,false);


            }
        }else if($(id_fam_3a5).value=='0' && $(id_fam_6a12).value=='0' && $(id_fam_gestante_lactante).value=='0'){
            if($(id_fam_menor3).value!='' && $(id_fam_menor3).value!='0'){
                habilita(md_807,false, true);
                habilita(md_808,false, true);
                habilita(md_809,false, true);
                habilita(md_810,false, true);
                for(var j=1;j<=5;j++){
                //    hablitaPreparacionUso('rc_2_8_2_'+j+'_0',2,false,true);
                //    hablitaPreparacionUso('rc_2_8_2_'+j+'_0',3,false,true);
                 //   hablitaPreparacionUso('rc_2_8_2_'+j+'_0',4,false,true);
                }
                //habilita('rc_2_8_1_'+1+'_0',true,false);

            }
        }else if($(id_fam_menor3).value=='0' && $(id_fam_6a12).value=='0' && $(id_fam_gestante_lactante).value=='0'){
            if($(id_fam_3a5).value!='' && $(id_fam_3a5).value!='0'){
                habilita(md_805,false, true);
                habilita(md_806,false, true);
                habilita(md_807,false, true);
                habilita(md_808,false, true);
                habilita(md_809,false, true);

                /*for(var j=1;j<=5;j++){
                    hablitaPreparacionUso('rc_2_8_2_'+j+'_0',0,false,true);
                    hablitaPreparacionUso('rc_2_8_2_'+j+'_0',1,false,true);
                    hablitaPreparacionUso('rc_2_8_2_'+j+'_0',2,false,true);
                    hablitaPreparacionUso('rc_2_8_2_'+j+'_0',4,false,true);
                }
                habilita('rc_2_8_1_'+3+'_0',true,false);*/


            }
        }else if($(id_fam_menor3).value=='0' && $(id_fam_3a5).value=='0' && $(id_fam_gestante_lactante).value=='0'){
            if($(id_fam_6a12).value!='' && $(id_fam_6a12).value!='0'){
                habilita(md_805,false, true);
                habilita(md_806,false, true);
                habilita(md_810,false, true);
/*                for(var j=1;j<=5;j++){
                    hablitaPreparacionUso('rc_2_8_2_'+j+'_0',0,false,true);
                    hablitaPreparacionUso('rc_2_8_2_'+j+'_0',1,false,true);
                    hablitaPreparacionUso('rc_2_8_2_'+j+'_0',2,false,true);
                    hablitaPreparacionUso('rc_2_8_2_'+j+'_0',3,false,true);
                }
                habilita('rc_2_8_1_'+4+'_0',true,false);
                habilita('rc_2_8_1_'+5+'_0',true,false);*/


                
            }
        }

        //si 201 menores3 años >1 se hace obligatio 808 y 809
        //alert(parseInt($(id_fam_menor3).value,10));
        if(parseInt($(id_fam_menor3).value,10)>0){
             habilita(md_811_1,true, false);
             habilita(md_811_2,true, false);
             habilita(md_811_3,true, false);
        }else{
            habilita(md_811_1,false,true);
             habilita(md_811_2,false,true);
             habilita(md_811_3,false,true);
        }

        //si madre gestante entonces todo 4
        if(parseInt($(id_fam_gestante_lactante).value,10)>0){
            habilita(id_401, true, false);
            habilita(id_402, true, false);
            habilita(id_403, true, false);
            habilita(id_404, true, false);
            habilita(id_405, true, false);
            habilita(id_406, true, false);
            habilita(id_407, true, false);
        }else{
            habilita(id_401, false, true);
            habilita(id_402, false, true);
            habilita(id_403, false, true);
            habilita(id_404, false, true);
            habilita(id_405, false, true);
            habilita(id_406, false, true);
            habilita(id_407, false, true);
        }



    }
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
        if(a>0)
            document.getElementsByName('rc_2_8_1_1_0')[0].disabled=false;
        if(b>0)
            document.getElementsByName('rc_2_8_1_1_0')[2].disabled=false;
        if(c>0){
            document.getElementsByName('rc_2_8_1_1_0')[3].disabled=false;
            document.getElementsByName('rc_2_8_1_1_0')[4].disabled=false;
        }
        if(d>0)
            document.getElementsByName('rc_2_8_1_1_0')[1].disabled=false;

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
var id_tabla_componentes_familia='txt_2_2_3';
var id_componentes_nombres='txt_2_2_3_1_';
var id_componentes_apellido_paterno='txt_2_2_3_2_';
var id_componentes_apellido_materno='txt_2_2_3_7_';
var id_componentes_fecha='txt_2_2_3_4_';
var id_componentes_parentesco='txt_2_2_3_3_';
function familiaComponentesNombres(elemento, indice){
    return validaComponentesFamilia(indice);
}
function familiaComponentesApellidoPaterno(elemento, indice){
    return validaComponentesFamilia(indice);
}
function familiaComponentesApellidoMaterno(elemento, indice){
    return validaComponentesFamilia(indice);
}
function familiaComponentesFecha(elemento, indice){
    return validaComponentesFamilia(indice);
}

function validaComponentesFamilia(indice){
    var mensaje="";
    if(!validacionSubmit){
    var nombre=$(id_componentes_nombres+indice).value;
    var apellido_paterno=$(id_componentes_apellido_paterno+indice).value;
    var apellido_materno=$(id_componentes_apellido_materno+indice).value;
    var fecha=$(id_componentes_fecha+indice).value;
    
    for(var i=0;i<=parseInt($(id_tabla_componentes_familia).value,10);i++){
        if(indice!=i){
            if($(id_componentes_nombres+i).value!='' && $(id_componentes_apellido_paterno+i).value!='' && $(id_componentes_apellido_materno+i).value!='' && $(id_componentes_fecha+i).value!=''){
                if($(id_componentes_nombres+i).value==nombre && $(id_componentes_apellido_paterno+i).value==apellido_paterno && $(id_componentes_apellido_materno+i).value==apellido_materno && compararFechas($(id_componentes_fecha+i).value,fecha,'=')){
                    mensaje+='Ya existe un componente con el mismo nombre, apellidos y fecha nacimiento.\n';
                }
            }
        }
    }
    }
    return mensaje;
}


/////Datos de la madre o cuidadora
var id_cuidador_tipo='cmb_2_3_1_1_0';
var id_cuidador_tipo_documento='cmb_2_3_8_1_0';
var id_cuidador_numero_documento='txt_2_3_9_1_0';
var id_cuidador_apellido_paterno='txt_2_3_2_1_0';
var id_cuidador_apellido_materno='txt_2_3_3_1_0';
var id_cuidador_nombres='txt_2_3_4_1_0';
var id_cuidador_sexo='cmb_2_3_5_1_0';
var id_cuidador_edad='txt_2_3_6_1_0';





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

                break;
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
                mensaje+=validacion2_3_5_1_(document.getElementById(id_cuidador_sexo),indice);

            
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
    if(!validacionSubmit){
    var tipoCuidador=$(id_cuidador_tipo).value;
    if(tipoCuidador==1){
        //madre debe ser mujer
        if($(id_cuidador_sexo).value==1){
            mensaje+='La madre no puede ser hombre.\n';
        }
    }
    }
    return mensaje;
}
function cuidadorTipo(elemento,indice){
    var mensaje='';
    if(!validacionSubmit){
    var tipoCuidador=$(elemento.name).value;
    if(tipoCuidador==1){
        //madre debe ser mujer
        if($(id_cuidador_sexo).value==1){
            mensaje+='La madre no puede ser hombre.\n';
        }
    }
    }
    return mensaje;
}
var id_cuidador_mensaje='txt_2_3_11_1_0';
function cuidadorMensaje(elemento,indice){
    var mensaje='';
    if(!validacionSubmit){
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
    }
    return mensaje;
}

////Datos de la madre gestante
var id_madre_gestando='cmb_2_4_1_1_0';
var id_madre_meses='txt_2_4_2_1_0';
var id_madre_controles='txt_2_4_3_1_0';
var id_madre_dando_lactar='cmb_2_4_4_1_0';
var id_madre_lactancia='cmb_2_4_5_1_0';
var id_madre_recibe_pastillas='cmb_2_4_6_1_0';
var id_madre_recibe_de_quien='cmb_2_4_7_1_0';
function madreGestando(elemento,indice){
    var mensaje='';
    if(!validacionSubmit){
    switch($(elemento.name).value){
        case '1':
            //si
            habilita(id_madre_meses,true,false);
            habilita(id_madre_controles,true,false);
            break;
        case '2':
            //no
            habilita(id_madre_meses,false,true);
            habilita(id_madre_controles,false,true);
            break;
        case '0':
            //ninguno
            habilita(id_madre_meses,false,true);
            habilita(id_madre_controles,false,true);
            break;
    }
    }
    return mensaje;
}
function madreLactar(elemento,indice){
    var mensaje='';
    if(!validacionSubmit){
    switch($(elemento.name).value){
        case '1':
            //si
            habilita(id_madre_lactancia,true,false);
            break;
        case '2':
            //no
            habilita(id_madre_lactancia,false,true);
            break;
        case '0':
            //ninguno
            habilita(id_madre_lactancia,false,true);
            break;
    }
    }
    return mensaje;
}
function madreRecibePastillas(elemento,indice){
    var mensaje='';
    if(!validacionSubmit){
    switch($(elemento.name).value){
        case '1':
            //si
            habilita(id_madre_recibe_de_quien,true,false);
            break;
        case '2':
            //no
            habilita(id_madre_recibe_de_quien,false,true);
            break;
        case '0':
            //ninguno
            habilita(id_madre_recibe_de_quien,false,true);
            break;
    }
    }
    return mensaje;
}

////////vivienda agua y saneamiento
var idNumeroViviendas='txt_2_5_1_1_0';
function numeroViviendas(elemento,indice){
    var mensaje='';
    if(!validacionSubmit){
    if(parseInt($(idNumeroViviendas).value,10)>10 && parseInt($(idNumeroViviendas).value,10)<99){
        mensaje+='El valor puede ser de 0 a 10 ó 99(indefinido).\n';
    }
    }
    return mensaje;
}


var id_vivienda_agua='cmb_2_5_2_1_0';
var id_vivienda_agua_otros='txt_2_5_2_2_0';
var id_vivienda_basura='cmb_2_5_5_1_0';
var id_vivienda_basura_otros='txt_2_5_5_2_0';
function viviendaAgua(elemento,indice){
    var mensaje='';
    if(!validacionSubmit){
    switch($(elemento.name).value){
        case '6':
            //otros
            habilita(id_vivienda_agua_otros,true,false);
            break;
        default:
            //el resto
            habilita(id_vivienda_agua_otros,false,true);
            break;
    }
    }
    return mensaje;
}
function viviendaBasura(elemento,indice){
    var mensaje='';
    if(!validacionSubmit){
    switch($(elemento.name).value){
        case '5':
            //otros
            habilita(id_vivienda_basura_otros,true,false);
            break;
        default:
            //el resto
            habilita(id_vivienda_basura_otros,false,true);
            break;
    }
    }
    return mensaje;
}
///prácticas de higiene
var id_higiene_lavo='cmb_2_6_2_1_0';
var id_higiene_lavo_quien='cmb_2_6_3_1_0';
function higieneLavadoManos(elemento,indice){
    var mensaje='';

    if(!validacionSubmit){
    if($(elemento.name).value!='5'){
            habilita(id_higiene_lavo_quien,true,false);
    }else{
            habilita(id_higiene_lavo_quien,false,true);
    }
    }
    return mensaje;
}
///prácticas alimentarias
var id_alimentarias_prepara='cmb_2_7_2_1_0';
var id_alimentarias_prepara_que='txt_2_7_2_2_0';
function alimentariasPrepara(elemento,indice){
    var mensaje='';
    if(!validacionSubmit){
    switch($(elemento.name).value){
        case '5':
            //otro
            habilita(id_alimentarias_prepara_que,true,false);
            break;
        default:
            //el resto
            habilita(id_alimentarias_prepara_que,false,true);
            break;
    }
    }
    return mensaje;
}
var id_alimentarias_tiene_alimento='cmb_2_7_3_1_0';
var id_alimentarias_tiene_alimento_que='txt_2_7_5_1_0';
function alimentariasTieneAlimento(elemento,indice){
    var mensaje='';
    if(!validacionSubmit){
    switch($(elemento.name).value){
        case '1':
            //sí
            habilita(id_alimentarias_tiene_alimento_que,true,false);
            break;
        default:
            //el resto
            habilita(id_alimentarias_tiene_alimento_que,false,true);
            break;
    }
    }
    return mensaje;
}

        
        
        
///recepción y consumo de alimentos
var id_recepcion_tiempo_ayer='cmb_2_8_8_1_';
var id_tabla_recepcion_ayer='txt_2_8_8';
function recepcionAyerTiempoComida(elemento,indice){
    var mensaje='';
    if(!validacionSubmit){
    var tiempo_comida=$(id_recepcion_tiempo_ayer+indice).value;
    
    for(var i=0;i<=parseInt($(id_tabla_recepcion_ayer).value,10);i++){
        if(indice!=i){
            if($(id_recepcion_tiempo_ayer+i).value!=0){
                if($(id_recepcion_tiempo_ayer+i).value==tiempo_comida ){
                    mensaje+='El tiempo de comida ya existe.\n';
                }
            }
           
        }
    }
    }
    return mensaje;
}
var id_recepcion_tiempo_hoy='cmb_2_8_9_1_';
var id_tabla_recepcion_hoy='txt_2_8_9';
function recepcionHoyTiempoComida(elemento,indice){
    var mensaje='';
    if(!validacionSubmit){
    var tiempo_comida=$(id_recepcion_tiempo_hoy+indice).value;
    
    for(var i=0;i<=parseInt($(id_tabla_recepcion_hoy).value,10);i++){
        if(indice!=i){
            if($(id_recepcion_tiempo_hoy+i).value!=0){
                if($(id_recepcion_tiempo_hoy+i).value==tiempo_comida ){
                    mensaje+='El tiempo de comida ya existe.\n';
                }
            }
           
        }
    }
    }
    return mensaje;
}

var id801='rc_2_8_1_1_0';

var id802a='rc_2_8_2_1_0';
var id802b='rc_2_8_2_2_0';
var id802c='rc_2_8_2_3_0';
var id802d='rc_2_8_2_4_0';
//var id802e='rc_2_8_2_5_0';

var id806='txt_2_8_6_1_0';
var id807='cmb_2_8_7_1_0';


var id803='cmb_2_8_3_1_0';
var id804='cmb_2_8_4_1_0';
var id805='cmb_2_8_5_1_0';

function recepcionTipoCanasta(elemento,indice){
   
    var mensaje='';
    var seleccionado=false;
if(!validacionSubmit){
    if(elemento[0].checked || elemento[1].checked || elemento[2].checked){
        habilita('cmb_2_8_11_1_0',false,true);
        habilita('cmb_2_8_3_1_0',false,true);        
        habilita('cmb_2_8_4_1_0',false,true);        
        habilita('cmb_2_8_5_1_0',false,true);

    }else{
        habilita('cmb_2_8_11_1_0',true,false);
        habilita('cmb_2_8_3_1_0',true,false);
        habilita('cmb_2_8_4_1_0',true,false);
        habilita('cmb_2_8_5_1_0',true,false);
    }


    if(elemento[4].checked ){
        habilita(md_807,true,false);        
        habilita(md_809,true,false);
        habilita(md_810,true,false);

    }else{

        habilita(md_807,false,true);        
        habilita(md_809,false,true);
        habilita(md_810,false,true);
    }


    if(elemento[3].checked ){
        habilita('cmb_2_8_11_1_0',true,false);
        habilita(md_808,true,false);
        habilita(md_810,true,false);
    }else{
        habilita('cmb_2_8_11_1_0',false,true);
        habilita(md_808,false,true);
         habilita(md_810,false,true);
    }

    if(elemento[0].checked){
        document.getElementsByName(id802a)[0].disabled=false;
        document.getElementsByName(id802b)[0].disabled=false;
        document.getElementsByName(id802c)[0].disabled=false;
        document.getElementsByName(id802d)[0].disabled=false;
      //  document.getElementsByName(id802e)[0].disabled=false;

      
    }else{
        document.getElementsByName(id802a)[0].checked=false;
        document.getElementsByName(id802b)[0].checked=false;
        document.getElementsByName(id802c)[0].checked=false;
        document.getElementsByName(id802d)[0].checked=false;
        //document.getElementsByName(id802e)[0].checked=false;

        document.getElementsByName(id802a)[0].disabled=true;
        document.getElementsByName(id802b)[0].disabled=true;
        document.getElementsByName(id802c)[0].disabled=true;
        document.getElementsByName(id802d)[0].disabled=true;
       // document.getElementsByName(id802e)[0].disabled=true;
       
    }

    if(elemento[1].checked){
        document.getElementsByName(id802a)[1].disabled=false;
        document.getElementsByName(id802b)[1].disabled=false;
        document.getElementsByName(id802c)[1].disabled=false;
        document.getElementsByName(id802d)[1].disabled=false;
      //  document.getElementsByName(id802e)[1].disabled=false;
        
    }else{
        document.getElementsByName(id802a)[1].checked=false;
        document.getElementsByName(id802b)[1].checked=false;
        document.getElementsByName(id802c)[1].checked=false;
        document.getElementsByName(id802d)[1].checked=false;
    //    document.getElementsByName(id802e)[1].checked=false;

        document.getElementsByName(id802a)[1].disabled=true;
        document.getElementsByName(id802b)[1].disabled=true;
        document.getElementsByName(id802c)[1].disabled=true;
        document.getElementsByName(id802d)[1].disabled=true;
     //   document.getElementsByName(id802e)[1].disabled=true;
        
    }


    if(elemento[2].checked){
        document.getElementsByName(id802a)[2].disabled=false;
        document.getElementsByName(id802b)[2].disabled=false;
        document.getElementsByName(id802c)[2].disabled=false;
        document.getElementsByName(id802d)[2].disabled=false;
     //   document.getElementsByName(id802e)[2].disabled=false;
        
    }else{
        document.getElementsByName(id802a)[2].checked=false;
        document.getElementsByName(id802b)[2].checked=false;
        document.getElementsByName(id802c)[2].checked=false;
        document.getElementsByName(id802d)[2].checked=false;
     //   document.getElementsByName(id802e)[2].checked=false;

        document.getElementsByName(id802a)[2].disabled=true;
        document.getElementsByName(id802b)[2].disabled=true;
        document.getElementsByName(id802c)[2].disabled=true;
        document.getElementsByName(id802d)[2].disabled=true;
     //   document.getElementsByName(id802e)[2].disabled=true;
       
    }


    if(elemento[3].checked){
      document.getElementsByName(id802a)[3].disabled=false;
        document.getElementsByName(id802b)[3].disabled=false;
        document.getElementsByName(id802c)[3].disabled=false;
        document.getElementsByName(id802d)[3].disabled=false;
      //  document.getElementsByName(id802e)[3].disabled=false;
    }else{
document.getElementsByName(id802a)[3].checked=false;
        document.getElementsByName(id802b)[3].checked=false;
        document.getElementsByName(id802c)[3].checked=false;
        document.getElementsByName(id802d)[3].checked=false;
      //  document.getElementsByName(id802e)[3].checked=false;

document.getElementsByName(id802a)[3].disabled=true;
        document.getElementsByName(id802b)[3].disabled=true;
        document.getElementsByName(id802c)[3].disabled=true;
        document.getElementsByName(id802d)[3].disabled=true;
      //  document.getElementsByName(id802e)[3].disabled=true;
    }


    if(elemento[4].checked){
document.getElementsByName(id802a)[4].disabled=false;
        document.getElementsByName(id802b)[4].disabled=false;
        document.getElementsByName(id802c)[4].disabled=false;
        document.getElementsByName(id802d)[4].disabled=false;
      //  document.getElementsByName(id802e)[4].disabled=false;
    }else{
document.getElementsByName(id802a)[4].checked=false;
        document.getElementsByName(id802b)[4].checked=false;
        document.getElementsByName(id802c)[4].checked=false;
        document.getElementsByName(id802d)[4].checked=false;
      //  document.getElementsByName(id802e)[4].checked=false;

document.getElementsByName(id802a)[4].disabled=true;
        document.getElementsByName(id802b)[4].disabled=true;
        document.getElementsByName(id802c)[4].disabled=true;
        document.getElementsByName(id802d)[4].disabled=true;
      //  document.getElementsByName(id802e)[4].disabled=true;
    }
}
    return mensaje;
}

function postSubmit(){

}
function postCarga(){
    if(document.getElementById('hid_id_editar')==null){

        habilita('cmb_2_8_12_1_0', false,true);
            habilita('cmb_2_8_13_1_0',false,true);
            habilita('txt_2_8_13_2_0',false,true);
            habilita('txt_2_8_14_1_0',false,true);
            habilita('cmb_2_8_15_1_0',false,true);
            habilita('txt_2_8_16_1_0',false,true);
            habilita('cmb_2_8_17_1_0',false,true);
            habilita('cmb_2_8_18_1_0',false,true);
            habilita('cmb_2_8_19_1_0',false,true);
           habilita('cmb_2_8_20_1_0',false,true);
            habilita('cmb_2_8_20_2_0',false,true);
            habilita('cmb_2_8_20_3_0',false,true);
            habilita('cmb_2_8_20_4_0',false,true);
            habilita('cmb_2_8_21_1_0',false,true);
            habilita('cmb_2_8_22_1_0',false,true);
            habilita('cmb_2_8_23_1_0',false,true);
            habilita('cmb_2_8_24_1_0',false,true);
            habilita('cmb_2_8_25_1_0',false,true);



        document.getElementsByName(id801)[0].disabled=true;
        document.getElementsByName(id801)[1].disabled=true;
        document.getElementsByName(id801)[2].disabled=true;
        document.getElementsByName(id801)[3].disabled=true;
        document.getElementsByName(id801)[4].disabled=true;



        document.getElementsByName(id802a)[0].disabled=true;
        document.getElementsByName(id802b)[0].disabled=true;
        document.getElementsByName(id802c)[0].disabled=true;
        document.getElementsByName(id802d)[0].disabled=true;
     //   document.getElementsByName(id802e)[0].disabled=true;

        document.getElementsByName(id802a)[1].disabled=true;
        document.getElementsByName(id802b)[1].disabled=true;
        document.getElementsByName(id802c)[1].disabled=true;
        document.getElementsByName(id802d)[1].disabled=true;
     //   document.getElementsByName(id802e)[1].disabled=true;

        document.getElementsByName(id802a)[2].disabled=true;
        document.getElementsByName(id802b)[2].disabled=true;
        document.getElementsByName(id802c)[2].disabled=true;
        document.getElementsByName(id802d)[2].disabled=true;
    //    document.getElementsByName(id802e)[2].disabled=true;

    document.getElementsByName(id802a)[3].disabled=true;
        document.getElementsByName(id802b)[3].disabled=true;
        document.getElementsByName(id802c)[3].disabled=true;
        document.getElementsByName(id802d)[3].disabled=true;
     //   document.getElementsByName(id802e)[3].disabled=true;


 document.getElementsByName(id802a)[4].disabled=true;
        document.getElementsByName(id802b)[4].disabled=true;
        document.getElementsByName(id802c)[4].disabled=true;
        document.getElementsByName(id802d)[4].disabled=true;
     //   document.getElementsByName(id802e)[4].disabled=true;

        //habilita(id806,false,true);
        //habilita(id807,false,true);
    }
}

function tiempoEstrellitas(elemento,indice){
    var mensaje='';
    if(!validacionSubmit){
    if($(elemento.name).value=='1' || $(elemento.name).value=='2')
        habilita('txt_2_8_13_2_0',false,true);

    else
        habilita('txt_2_8_13_2_0',true,false);
    }
    return mensaje;
}

function quienledaEstrellitas(elemento,indice){
    var mensaje='';
if(!validacionSubmit){
    if($(elemento.name).value=='1' || $(elemento.name).value=='2')
        habilita('txt_2_8_13_2_0',false,true);

    else
        habilita('txt_2_8_13_2_0',true,false);
}
    return mensaje;
}

function preparacionEstrellitas(elemento,indice){
    var mensaje='';
if(!validacionSubmit){
    if($(elemento.name).value=='1')
        habilita('cmb_2_8_22_1_0',true,false);
    else
        habilita('cmb_2_8_22_1_0',false,true);
}
    return mensaje;
}