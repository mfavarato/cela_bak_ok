function postSubmit(){

}
function postCarga(){

}
function beneficiarioTipo(elemento,indice){
    var mensaje="";
   
    if(!validacionSubmit){
        //activa y desactiva
        var nombre=elemento.name;
        switch($(nombre).value){
            case '1':
                //menor 3 años
                habilita('txt_1_5_4_1_'+indice,false,true);
                habilita('txt_1_5_3_1_'+indice,false,true);
                
                habilita('cmb_1_5_2_1_'+indice,false,true);
                habilita('txt_1_5_5_1_'+indice,false,true);
                habilita('txt_1_5_1_1_'+indice,false,true);
                
                habilita('txt_1_2_10_1_'+indice,true,false);
                habilita('txt_1_2_10_2_'+indice,true,false);
                
                habilita('cmb_1_2_13_1_'+indice,true,false);
                habilita('txt_1_2_14_1_'+indice,true,false);
                habilita('txt_1_2_15_1_'+indice,true,false);
                habilita('txt_1_2_16_1_'+indice,true,false);
                habilita('txt_1_2_17_1_'+indice,true,false);
                habilita('cmb_1_2_18_1_'+indice,true,false);
                habilita('cmb_1_2_19_1_'+indice,true,false);
                
                
                habilita('txt_1_4_1_1_'+indice,false,true);
                
                habilita('txt_1_4_10_1_'+indice,false,true);
                
             //   habilita('cmb_1_5_1_1_'+indice,false,true);
                
            
                habilita('cmb_1_4_2_1_'+indice,false,true);
                habilita('cmb_1_4_2_2_'+indice,false,true);
                habilita('cmb_1_4_3_1_'+indice,false,true);
                
                
                habilita('txt_1_3_11_1_'+indice,true,false);
                
                habilita('txt_1_4_8_1_'+indice,false,true);
                habilita('txt_1_4_9_1_'+indice,false,true);
                habilita('cmb_1_4_4_1_'+indice,false,true);
                habilita('cmb_1_4_5_1_'+indice,false,true);
                habilita('cmb_1_4_6_1_'+indice,false,true);
                
                break;
            case '2':
                //pre escolar
                habilita('txt_1_2_16_1_'+indice,true,false);
                habilita('txt_1_5_5_1_'+indice,false,true);
                habilita('txt_1_2_14_1_'+indice,true,false);
               // habilita('cmb_1_5_1_1_'+indice,false,true);
                habilita('cmb_1_2_13_1_'+indice,true,false);
                habilita('cmb_1_5_2_1_'+indice,false,true);
                habilita('txt_1_2_17_1_'+indice,true,false);
                habilita('txt_1_5_1_1_'+indice,false,true);
                habilita('txt_1_5_3_1_'+indice,false,true);
            
                habilita('txt_1_4_1_1_'+indice,true,false);
            
                habilita('cmb_1_2_19_1_'+indice,true,false);
            
                habilita('cmb_1_2_18_1_'+indice,true,false);
                habilita('txt_1_2_15_1_'+indice,true,false);
            
                habilita('txt_1_5_4_1_'+indice,false,true);
            
                habilita('txt_1_2_10_1_'+indice,false,true);
                habilita('txt_1_2_10_2_'+indice,false,true);

                habilita('txt_1_4_10_1_'+indice,true,true);
                
                habilita('cmb_1_4_2_1_'+indice,true,false);
                habilita('cmb_1_4_2_2_'+indice,false,true);
                habilita('cmb_1_4_3_1_'+indice,true,false);
                
                    
                     
                habilita('txt_1_3_11_1_'+indice,false,true);

                habilita('cmb_1_4_6_1_'+indice,false,true);
                habilita('cmb_1_3_8_1_'+indice,false,true);
                habilita('cmb_1_3_9_1_'+indice,false,true);
                habilita('cmb_1_3_10_1_'+indice,false,true);
                
                break;
            case '3':
                //escolar
                habilita('txt_1_5_3_1_'+indice,false,true);
              //  habilita('cmb_1_5_1_1_'+indice,false,true);
            
                habilita('txt_1_5_1_1_'+indice,false,true);
            
            
                habilita('txt_1_4_10_1_'+indice,true,true);
            
                habilita('cmb_1_5_2_1_'+indice,false,true);
                habilita('txt_1_5_4_1_'+indice,false,true);
                habilita('txt_1_2_15_1_'+indice,true,false);
                habilita('txt_1_2_17_1_'+indice,true,false);
                habilita('cmb_1_2_19_1_'+indice,true,false);
                habilita('txt_1_2_14_1_'+indice,true,false);
                habilita('cmb_1_2_18_1_'+indice,true,false);
                habilita('txt_1_5_5_1_'+indice,false,true);
                habilita('txt_1_4_1_1_'+indice,true,false);
                habilita('txt_1_2_16_1_'+indice,true,false);
                habilita('cmb_1_2_13_1_'+indice,true,false);

                habilita('txt_1_2_10_1_'+indice,false,true);
                habilita('txt_1_2_10_2_'+indice,false,true);
                
                habilita('cmb_1_4_2_1_'+indice,false,true);
                habilita('cmb_1_4_2_2_'+indice,true,false);
                habilita('cmb_1_4_3_1_'+indice,false,true);
                
                habilita('txt_1_3_11_1_'+indice,false,true);

                habilita('cmb_1_4_6_1_'+indice,false,true);
                habilita('cmb_1_3_8_1_'+indice,false,true);
                habilita('cmb_1_3_9_1_'+indice,false,true);
                habilita('cmb_1_3_10_1_'+indice,false,true);
                break;
            case '4':
                //madre gestante
                habilita('txt_1_2_10_1_'+indice,false,true);
                habilita('txt_1_2_10_2_'+indice,false,true);
                
                habilita('cmb_1_2_13_1_'+indice,false,true);
                habilita('txt_1_2_14_1_'+indice,false,true);
                habilita('txt_1_2_15_1_'+indice,false,true);
                habilita('txt_1_2_16_1_'+indice,false,true);
                habilita('txt_1_2_17_1_'+indice,false,true);
                habilita('cmb_1_2_18_1_'+indice,false,true);
                habilita('cmb_1_2_19_1_'+indice,false,true);
                
               
//                habilita('cmb_1_5_1_1_'+indice,true,false);
                habilita('txt_1_5_1_1_'+indice,true,false);
                habilita('cmb_1_5_2_1_'+indice,true,false);
                habilita('txt_1_5_3_1_'+indice,true,false);
                habilita('txt_1_5_4_1_'+indice,true,false);
                habilita('txt_1_5_5_1_'+indice,true,false);
                
                habilita('txt_1_4_10_1_'+indice,false,true);
                habilita('txt_1_4_1_1_'+indice,false,true);
                habilita('cmb_1_4_2_1_'+indice,false,true);
                habilita('cmb_1_4_2_2_'+indice,false,true);
                habilita('cmb_1_4_3_1_'+indice,false,true);
                            
                habilita('txt_1_3_11_1_'+indice,true,false);

                                  
                habilita('txt_1_4_8_1_'+indice,false,true);
                habilita('txt_1_4_9_1_'+indice,false,true);
                habilita('cmb_1_4_4_1_'+indice,false,true);
                habilita('cmb_1_4_5_1_'+indice,false,true);
                habilita('cmb_1_4_6_1_'+indice,false,true);
                
                break;

          case '5':
                //madre gestante
                habilita('txt_1_2_10_1_'+indice,false,true);
                habilita('txt_1_2_10_2_'+indice,false,true);

                habilita('cmb_1_2_13_1_'+indice,false,true);
                habilita('txt_1_2_14_1_'+indice,false,true);
                habilita('txt_1_2_15_1_'+indice,false,true);
                habilita('txt_1_2_16_1_'+indice,false,true);
                habilita('txt_1_2_17_1_'+indice,false,true);
                habilita('cmb_1_2_18_1_'+indice,false,true);
                habilita('cmb_1_2_19_1_'+indice,false,true);


//                habilita('cmb_1_5_1_1_'+indice,true,false);
                habilita('txt_1_5_1_1_'+indice,true,false);
                habilita('cmb_1_5_2_1_'+indice,false,true);
                habilita('txt_1_5_3_1_'+indice,false,true);
                habilita('txt_1_5_4_1_'+indice,true,false);
                habilita('txt_1_5_5_1_'+indice,true,false);

                habilita('txt_1_4_10_1_'+indice,false,true);
                habilita('txt_1_4_1_1_'+indice,false,true);
                habilita('cmb_1_4_2_1_'+indice,false,true);
                habilita('cmb_1_4_2_2_'+indice,false,true);
                habilita('cmb_1_4_3_1_'+indice,false,true);

                habilita('txt_1_3_11_1_'+indice,true,false);


                habilita('txt_1_4_8_1_'+indice,false,true);
                habilita('txt_1_4_9_1_'+indice,false,true);
                habilita('cmb_1_4_4_1_'+indice,false,true);
                habilita('cmb_1_4_5_1_'+indice,false,true);
                habilita('cmb_1_4_6_1_'+indice,false,true);

                break;

                
        }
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
                habilita('txt_1_2_3_1_'+indice,true,true);
                habilita('txt_1_2_4_1_'+indice,false,false);
                habilita('txt_1_2_5_1_'+indice,false,false);
                habilita('txt_1_2_6_1_'+indice,false,false);
                habilita('cmb_1_2_7_1_'+indice,false,false);
                habilita('txt_1_2_8_1_'+indice,false,false);
                //document.getElementById('txt_1_2_9_1_0').value='0';
                //document.getElementById('txt_1_2_9_2_0').value='0'; 
                break;
            case '6':
                //no tiene
                habilita('txt_1_2_3_1_'+indice,false,true);
                habilita('txt_1_2_4_1_'+indice,true,false);
                habilita('txt_1_2_5_1_'+indice,true,false);
                habilita('txt_1_2_6_1_'+indice,true,false);
                habilita('cmb_1_2_7_1_'+indice,true,false);
                habilita('txt_1_2_8_1_'+indice,true,false);
                break;
            default:
                //otros tipos
                habilita('txt_1_2_3_1_'+indice,true,false);
                habilita('txt_1_2_4_1_'+indice,true,false);
                habilita('txt_1_2_5_1_'+indice,true,false);
                habilita('txt_1_2_6_1_'+indice,true,false);
                habilita('cmb_1_2_7_1_'+indice,true,false);
                habilita('txt_1_2_8_1_'+indice,true,false);
                break;
        }
    }
    
    calculaCodigo();
    //validar dependientes?
    return mensaje;
}


function beneficiarioNumeroDocumento(elemento, indice){
    var mensaje="";
    
    //número documento
    mensaje+=validaFormatoTipoDocumento($('cmb_1_2_2_1_0').value,elemento.value);
    
    if(!validacionSubmit){
        //obtiene datos del beneficiario cuando es DNI
        if($('cmb_1_2_2_1_0').value=='1' && mensaje==''){
            var url = '../utiles/reniec.jsp'; 
            var pars = 'Dni='+elemento.value; 
            new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
                onComplete: function(originalRequest){
                   jsonRaw = originalRequest.responseText;
                    jsonContent = eval('(' + jsonRaw + ')');
                } 
            });
        
            if(jsonContent.reniecs[0].ApellidoPaterno!=''){
                document.getElementById('txt_1_2_4_1_0').value=jsonContent.reniecs[0].ApellidoPaterno;
                document.getElementById('txt_1_2_5_1_0').value=jsonContent.reniecs[0].ApellidoMaterno;
                document.getElementById('txt_1_2_6_1_0').value=jsonContent.reniecs[0].Nombre;
                ponerValorSeleccionado('cmb_1_2_7_1_0',jsonContent.reniecs[0].Sexo);
                document.getElementById('txt_1_2_8_1_0').value=jsonContent.reniecs[0].FechaNacimiento;   
                
                habilita('txt_1_2_4_1_'+indice,false,false);
                habilita('txt_1_2_5_1_'+indice,false,false);
                habilita('txt_1_2_6_1_'+indice,false,false);
                habilita('cmb_1_2_7_1_'+indice,false,false);
                habilita('txt_1_2_8_1_'+indice,false,false);
                
                //validación sexo
                mensaje+=validacion1_2_7_1_(document.getElementById('cmb_1_2_7_1_0'),indice);
                //validación fecha nacimiento
                mensaje+=validacion1_2_8_1_(document.getElementById('txt_1_2_8_1_0'),indice);
            
                if(mensaje!=''){
                    mensaje+='[cmb_1_2_2_1_0]';//devuelve el control al tipo de documento
                }
                
            }else{
                habilita('txt_1_2_4_1_'+indice,true,false);
                habilita('txt_1_2_5_1_'+indice,true,false);
                habilita('txt_1_2_6_1_'+indice,true,false);
                habilita('cmb_1_2_7_1_'+indice,true,false);
                habilita('txt_1_2_8_1_'+indice,true,false);
                document.getElementById('txt_1_2_9_1_0').value='0';
                document.getElementById('txt_1_2_9_2_0').value='0';
                
                mensaje+='El número de DNI no existe.\n';
                mensaje+='[txt_1_2_4_1_0]';//devuelve el control al apellido paterno
            }
            
        }
    }
    calculaCodigo();
    return mensaje;
}

function beneficiarioSexo(elemento,indice){
    var mensaje='';
    var tipoBeneficiario=$('cmb_1_2_1_1_0').value;
    if(tipoBeneficiario==1){
    }else if(tipoBeneficiario==2){
    }else if(tipoBeneficiario==3){
    }else if(tipoBeneficiario==4){
        //madre gestante debe ser mujer
        if($('cmb_1_2_7_1_0').value==1){
            mensaje+='La madre gestante no puede ser hombre.\n';
        }
    }
    return mensaje;
}

function beneficiarioFechaNacimiento(elemento,indice){
    var mensaje='';

    if(trim(elemento.value)!=''){
        var ahora=new Date();
        var fecha=new Date();
        fecha.setUTCFullYear(elemento.value.substr(6,4));
        fecha.setUTCMonth(elemento.value.substr(3,2)-1);
        fecha.setUTCDate(elemento.value.substr(0,2));
        var annos=qryHowOldYears(ahora,fecha);
        var meses=qryHowOldMonths(ahora,fecha);

        document.getElementById('txt_1_2_9_1_0').value=annos;
        document.getElementById('txt_1_2_9_2_0').value=meses;
        
        //validación años
        mensaje+=validacion1_2_9_1_(document.getElementById('txt_1_2_9_1_0'),indice);
        
        //si es madre gestante o lactante y si es menor de 17 activa tutor
        if(mensaje==''){
            if($('cmb_1_2_1_1_0').value=='4'|| $('cmb_1_2_1_1_0').value=='5'){
                if(annos<=17){
                    habilita('cmb_1_2_13_1_'+indice,true,false);
                    habilita('txt_1_2_14_1_'+indice,true,false);
                    habilita('txt_1_2_15_1_'+indice,true,false);
                    habilita('txt_1_2_16_1_'+indice,true,false);
                    habilita('txt_1_2_17_1_'+indice,true,false);
                    habilita('cmb_1_2_18_1_'+indice,true,false);
                    habilita('cmb_1_2_19_1_'+indice,true,false);
                }else{
                    habilita('cmb_1_2_13_1_'+indice,false,true);
                    habilita('txt_1_2_14_1_'+indice,false,true);
                    habilita('txt_1_2_15_1_'+indice,false,true);
                    habilita('txt_1_2_16_1_'+indice,false,true);
                    habilita('txt_1_2_17_1_'+indice,false,true);
                    habilita('cmb_1_2_18_1_'+indice,false,true);
                    habilita('cmb_1_2_19_1_'+indice,false,true);
                
                 
                }
            }
        }
    }else{
        document.getElementById('txt_1_2_9_1_0').value='0';
        document.getElementById('txt_1_2_9_2_0').value='0'; 
    }
    return mensaje;
}

function beneficiarioAnnos(elemento,indice){
    var mensaje='';
    //alert(elemento.value);
    var tipoBeneficiario=$('cmb_1_2_1_1_0').value;
    //alert(tipoBeneficiario);
    if(tipoBeneficiario==1){
        //menor de 3 años debe tener edad menor a 3
        if(parseInt(elemento.value,10)<0){
            if(parseInt($('txt_1_2_9_2_0').value,10)<3){
                mensaje+='La edad no puede ser menor a 3 meses para menores de 3 años.\n';
            }
            
        }
        if(parseInt(elemento.value,10)>=3){
            mensaje+='La edad no puede ser mayor a 3 para menores a 3 años.\n';
        }
    }else if(tipoBeneficiario==2 ){
        if(parseInt(elemento.value,10)<3){
            mensaje+='La edad no puede ser menor a 3 para pre-escolares.\n';
        }
        if(parseInt(elemento.value,10)>=8){
            mensaje+='La edad no puede ser mayor a 8 para pre-escolares.\n';
        }
    }else if(tipoBeneficiario==3){
        if(parseInt(elemento.value,10)<5){
            mensaje+='La edad no puede ser menor a 5 para escolares.\n';
        }
        if(parseInt(elemento.value,10)>25){
            mensaje+='La edad no puede ser mayor a 25 para escolares.\n';
        }
    }else if(tipoBeneficiario==4 || tipoBeneficiario==5){
        //madre gestante debe ser mayor a 12
        if(parseInt(elemento.value,10)<12){
            mensaje+='La madre gestante no puede ser menor a 12 años.\n';
        }
        if(parseInt(elemento.value,10)>50){
            mensaje+='La madre gestante no puede ser mayor a 50 años.\n';
        }
    }
    //alert(mensaje);
    //
    //-----------------------------------------------------------------------------------------
    
                

    if(!validacionSubmit && mensaje==''){
    
    var url = '../utiles/duplicado.jsp';
            var pars = 'beneficiarioNombres='+$('txt_1_2_6_1_0').value+'&beneficiarioApellidoPaterno='+$('txt_1_2_4_1_0').value+
                '&beneficiarioApellidoMaterno='+$('txt_1_2_5_1_0').value+
             //   '&beneficiarioFechaNacimiento='+$('txt_1_2_8_1_0').value+
                '&beneficiarioSexo='+$('cmb_1_2_7_1_0').value+
                    '&beneficiarioFecha='+$('txt_1_2_8_1_0').value;

            new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars,
                onComplete: function(originalRequest){
                    jsonRaw = originalRequest.responseText;
                    jsonContent = eval('(' + jsonRaw + ')');
                }
            });
      

    var bennombres=jsonContent.beneficiarios[0].beneficiarioNombres;
    var benbaja=jsonContent.beneficiarios[0].tipobajaid;
    var benprograma=jsonContent.beneficiarios[0].programa;
    var bencentro=jsonContent.beneficiarios[0].centroatencion;
    var benestado=jsonContent.beneficiarios[0].estadoid;
    var benid=jsonContent.beneficiarios[0].id;
    var bencod=jsonContent.beneficiarios[0].codigo_2;
    var benglo=jsonContent.beneficiarios[0].glosabaja;
            if(bennombres!='' && (document.getElementById('hid_codigo_2')==null||document.getElementById('hid_codigo_2').value!=bencod)){

                //========================UBIGEOO========
               url = '../utiles/centropoblado.jsp';
            pars = 'UbigeoId='+jsonContent.beneficiarios[0].ubigeo;

            new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars,
                onComplete: function(originalRequest){
                    jsonRaw = originalRequest.responseText;
                    jsonContent = eval('(' + jsonRaw + ')');
                }
            });

var depa=jsonContent.centrospoblados[0].departamento;
var prov=jsonContent.centrospoblados[0].provincia;
var dist=jsonContent.centrospoblados[0].distrito;


                //===========================================

                    
                    if((benbaja!='3'&benbaja!='4'&benbaja!='5')||
                    benbaja==''){
                    mensaje='';
                    mensaje +="\n ATENCION\n";
                    mensaje +="\n Este Beneficiario ya se encuentra registrado \n";
                    mensaje +="\n Su Estado actual es INACTIVO";
                    mensaje +="\n Estuvo en el sub-programa";
                    if(benprograma=='1')
                        mensaje +=" MENOR DE TRES AÑOS";
                    if(benprograma=='2')
                        mensaje +=" PRE-ESCOLAR";
                    if(benprograma=='3')
                        mensaje +=" ESCOLAR";
                    if(benprograma=='4')
                        mensaje +=" MADRE GESTANTE";
                    if(benprograma=='5')
                        mensaje +=" MADRE LACTANTE";
                    mensaje +="\n Centro de Atención:  "+bencentro;
                    mensaje +="\n Departamento:  "+ depa;
                    mensaje +="\n Provincia:  "+ prov;
                    mensaje +="\n Distrito:  "+ dist;
                    mensaje +="\n Codigo de registro:  "+bencod;

                    mensaje +="\n Ha sido:  "+benglo;
                    //-------------------------------------------------------
                    if(benestado!='1'&&confirm(mensaje+"\n ¿DESEA ACTUALIZARLO?")){
                      location.href="../registro/formularioRegistro.jsp?cod=1&id="+benid;
                      mensaje='';
                     }
                     if(benestado=='1' && document.getElementById('hid_id_editar')==null){
                             mensaje='\nATENCION : ESTE BENEFICIARIO SE ENCUENTRA ACTIVO EN EL SISTEMA\n';
                             mensaje +="\n Centro de Atención:  "+bencentro;
                             mensaje +="\n Departamento:  "+ depa;
                             mensaje +="\n Provincia:  "+ prov;
                             mensaje +="\n Distrito:  "+ dist;
                             mensaje +="\n Codigo de registro:  "+bencod;
                             if(confirm(mensaje+"\n ¿DESEA ACTUALIZARLO?")){
                                  location.href="../registro/formularioRegistro.jsp?cod=1&id="+benid;
                                   mensaje='';
                              }
                     }

                     }else{                       
                         //if(jsonContent.beneficiarios[0].estadoid=='1'){
                             
                          //   mensaje='\nATENCION : ESTE BENEFICIARIO SE ENCUENTRA ACTIVO EN EL SISTEMA\n';
                           //  if(confirm(mensaje+"\n ¿DESEA ACTUALIZARLO?")){
                            //      location.href="../registro/formularioRegistro.jsp?cod=1&id="+jsonContent.beneficiarios[0].id;
                            //       mensaje='';
                            //  }
                        // }                        
                         if(benbaja=='4'){
                              mensaje='';
                         mensaje+='\n Este beneficiario ha sido dado de baja por:\n';
                             mensaje+='\nSANCION ADMINISTRATIVA\n';
                             
                         }
                         if(benbaja=='5'){
                              mensaje='';
                         mensaje+='\n Este beneficiario ha sido dado de baja por:\n';
                             mensaje+='\nFALLECIMIENTO\n';                             
                         }
                     
                     }

           }
    }
    return mensaje;
}
function beneficiarioNumeroDelHijo(){
    var mensaje='';
    calculaCodigo();
    return mensaje;
}

function beneficiarioTieneHistoriaClinica(elemento,indice){
    var mensaje="";
    var nombre=elemento.name;
    switch($(nombre).value){
        case '1':
            //si
            habilita('txt_1_2_11_2_'+indice,true,false);
            break;
        case '2':
            //no
            habilita('txt_1_2_11_2_'+indice,false,true);
            break;
        case '0':
            //no
            habilita('txt_1_2_11_2_'+indice,false,true);
            break;
    }
    return mensaje;
}

function beneficiarioTieneSis(elemento,indice){
    var mensaje="";
    var nombre=elemento.name;
    switch($(nombre).value){
        case '1':
            //si
            habilita('txt_1_2_12_2_'+indice,true,false);
            break;
        case '2':
            //no
            habilita('txt_1_2_12_2_'+indice,false,true);
            break;
        case '0':
            //no
            habilita('txt_1_2_12_2_'+indice,false,true);
            break;
    }
    return mensaje;
}
        
        
        
        

function tutorTipoDocumento(elemento,indice){
    var mensaje="";
    var nombre=elemento.name;
    switch($(nombre).value){
        case '1':
            //dni
            habilita('txt_1_2_14_1_'+indice,true,false);
            habilita('txt_1_2_15_1_'+indice,false,false);
            habilita('txt_1_2_16_1_'+indice,false,false);
            habilita('txt_1_2_17_1_'+indice,false,false);
            habilita('cmb_1_2_18_1_'+indice,false,false);
            break;
        case '6':
            //no tiene
            habilita('txt_1_2_14_1_'+indice,false,true);
            habilita('txt_1_2_15_1_'+indice,true,false);
            habilita('txt_1_2_16_1_'+indice,true,false);
            habilita('txt_1_2_17_1_'+indice,true,false);
            habilita('cmb_1_2_18_1_'+indice,true,false);
            break;
        default:
            //otros tipos
            habilita('txt_1_2_14_1_'+indice,true,false);
            habilita('txt_1_2_15_1_'+indice,true,false);
            habilita('txt_1_2_16_1_'+indice,true,false);
            habilita('txt_1_2_17_1_'+indice,true,false);
            habilita('cmb_1_2_18_1_'+indice,true,false);
            break;
    }
    calculaCodigo();
    //validar dependientes?
    return mensaje;
}


function tutorNumeroDocumento(elemento, indice){
    var mensaje="";
    
    //número documento
    mensaje+=validaFormatoTipoDocumento($('cmb_1_2_13_1_0').value,elemento.value);
    
    //datos del tutor (sólo para DNI)
    if(!validacionSubmit){
        if($('cmb_1_2_13_1_0').value=='1' && mensaje==''){
            var url = '../utiles/reniec.jsp'; 
            var pars = 'Dni='+elemento.value; 
            new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
                onComplete: function(originalRequest){
                    jsonRaw = originalRequest.responseText;
                    jsonContent = eval('(' + jsonRaw + ')');
                } 
            });
        
            if(jsonContent.reniecs[0].ApellidoPaterno!=''){
                document.getElementById('txt_1_2_15_1_0').value=jsonContent.reniecs[0].ApellidoPaterno;
                document.getElementById('txt_1_2_16_1_0').value=jsonContent.reniecs[0].ApellidoMaterno;
                document.getElementById('txt_1_2_17_1_0').value=jsonContent.reniecs[0].Nombre;
                ponerValorSeleccionado('cmb_1_2_18_1_0',jsonContent.reniecs[0].Sexo);
                habilita('txt_1_2_15_1_'+indice,false,false);
                habilita('txt_1_2_16_1_'+indice,false,false);
                habilita('txt_1_2_17_1_'+indice,false,false);
                habilita('cmb_1_2_18_1_'+indice,false,false);
            }else{
                habilita('txt_1_2_15_1_'+indice,true,false);
                habilita('txt_1_2_16_1_'+indice,true,false);
                habilita('txt_1_2_17_1_'+indice,true,false);
                habilita('cmb_1_2_18_1_'+indice,true,false);                
                mensaje+='El número de DNI no existe.\n';
                mensaje+='[txt_1_2_15_1_0]';//devuelve el control al apellido paterno
            }
            

        }
    }
    calculaCodigo();
    return mensaje;
    
}



/////////Domicilio
function domicilioDepartamento(elemento, indice){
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
        document.getElementById('cmb_1_3_2_1_0').options.length=1;
        for (i = 0; i < jsonContent.provincias.length; i++) {    
            document.getElementById('cmb_1_3_2_1_0').options[i+1]=new Option(jsonContent.provincias[i].Descripcion, jsonContent.provincias[i].ProvinciaId , false, false);
        }

      
        
        if($(elemento.name).value!='0'){
            //poner el dato del centro educativo
            if(estaActivo('cmb_1_4_4_1_0')){
                if($(elemento.name).value!=$('cmb_1_4_4_1_0').value){
                    if($('cmb_1_4_4_1_0').value=='0'){
                        ponerValorSeleccionado('cmb_1_4_4_1_0', $(elemento.name).value);
                        departamentoEducando(document.getElementById('cmb_1_4_4_1_0'), '0');   
                    }
                                  
                }
            }
        }
        
        
    }
    return mensaje;
}
function domicilioProvincia(elemento, indice){
    var mensaje="";
    if(!validacionSubmit){
        var url = '../utiles/distritos.jsp'; 
        var pars = 'ProvinciaId='+$(elemento.name).value+'&DepartamentoId='+$('cmb_1_3_1_1_0').value; 
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });
    
        document.getElementById('cmb_1_3_3_1_0').options.length=1;
        for (i = 0; i < jsonContent.distritos.length; i++) {    
            document.getElementById('cmb_1_3_3_1_0').options[i+1]=new Option(jsonContent.distritos[i].Descripcion, jsonContent.distritos[i].DistritoId , false, false);
        }

    }
    return mensaje;
}
function domicilioDistrito(elemento, indice){
    var mensaje="";
    if(!validacionSubmit){
        var url = '../utiles/centropoblado.jsp'; 
        var pars = 'UbigeoId='+$('cmb_1_3_1_1_0').value+$('cmb_1_3_2_1_0').value+$(elemento.name).value; 
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });
    
        document.getElementById('cmb_1_3_4_1_0').options.length=1;
        for (i = 0; i < jsonContent.centrospoblados.length; i++) {    
            document.getElementById('cmb_1_3_4_1_0').options[i+1]=new Option(jsonContent.centrospoblados[i].Descripcion, jsonContent.centrospoblados[i].CentroPobladoId , false, false);
        }

    }
    return mensaje;
}

function establecimientoSaludCodigo(elemento, indice){
    var mensaje="";
   
    if(!validacionSubmit){
        var url = '../utiles/establecimientosalud.jsp'; 
        var pars = 'EstablecimientoSaludId='+elemento.value; 
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
            onComplete: function(originalRequest){
                jsonRaw = originalRequest.responseText;
                jsonContent = eval('(' + jsonRaw + ')');
            } 
        });
        
        if(jsonContent.establecimientos[0]!=null){
            if(jsonContent.establecimientos[0].EquipoZonalId!=$('txt_1_6_6_1_0').value){
                mensaje+="El establecimiento de salud '"+trim(jsonContent.establecimientos[0].Descripcion)+"' no esta en el ámbito del equipo zonal '"+$('txt_1_6_6_2_0').value+"'.\n"; 
            }
            if(mensaje==''){
                //disa
                document.getElementById('cmb_1_3_8_1_'+indice).options.length=1;
                document.getElementById('cmb_1_3_8_1_'+indice).options[1]=new Option(jsonContent.establecimientos[0].DisaDescripcion, jsonContent.establecimientos[0].DisaId, false, false);
                ponerValorSeleccionado('cmb_1_3_8_1_'+indice, jsonContent.establecimientos[0].DisaId);
                habilita('cmb_1_3_8_1_'+indice,false,false);
                //red
                document.getElementById('cmb_1_3_9_1_'+indice).options.length=1;
                document.getElementById('cmb_1_3_9_1_'+indice).options[1]=new Option(jsonContent.establecimientos[0].RedDescripcion, jsonContent.establecimientos[0].RedId, false, false);
                ponerValorSeleccionado('cmb_1_3_9_1_'+indice, jsonContent.establecimientos[0].RedId);
                habilita('cmb_1_3_9_1_'+indice,false,false);
                //microred
                document.getElementById('cmb_1_3_10_1_'+indice).options.length=1;
                document.getElementById('cmb_1_3_10_1_'+indice).options[1]=new Option(jsonContent.establecimientos[0].MicroRedDescripcion, jsonContent.establecimientos[0].MicroRedId, false, false);
                ponerValorSeleccionado('cmb_1_3_10_1_'+indice, jsonContent.establecimientos[0].MicroRedId);
                //nombre establecimiento salud
                document.getElementById('txt_1_3_11_2_'+indice).value=jsonContent.establecimientos[0].Descripcion;
            }
           
        }else{
            habilita('cmb_1_3_8_1_'+indice,false,true);
            habilita('cmb_1_3_9_1_'+indice,false,true);
            habilita('cmb_1_3_10_1_'+indice,false,true);
                
            mensaje+='El establecimiento de salud no existe.\n';
        }
    }
    return mensaje;
}

//////////Centro Educativo
function educandoCodigoModular(elemento, indice){
    var mensaje="";
   
    if(!validacionSubmit){
        var url = '../utiles/centroeducativo.jsp'; 
        var pars = 'CodigoModular='+elemento.value; 
        new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars, 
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
            if(jsonContent.centroseducativos[0].EquipoZonalId!=$('txt_1_6_6_1_0').value){
                mensaje+="El centro educativo '"+jsonContent.centroseducativos[0].Descripcion+"' no esta en el ámbito del equipo zonal '"+$('txt_1_6_6_2_0').value+"'.\n"; 
            }
            if(mensaje==''){
                //departamento
                document.getElementById('cmb_1_4_4_1_'+indice).options.length=1;
                document.getElementById('cmb_1_4_4_1_'+indice).options[1]=new Option(jsonContent.centroseducativos[0].DepartamentoDescripcion, jsonContent.centroseducativos[0].DepartamentoId, false, false);
                ponerValorSeleccionado('cmb_1_4_4_1_'+indice, jsonContent.centroseducativos[0].DepartamentoId);
                habilita('cmb_1_4_4_1_'+indice,false,false);
                //provincia
                document.getElementById('cmb_1_4_5_1_'+indice).options.length=1;
                document.getElementById('cmb_1_4_5_1_'+indice).options[1]=new Option(jsonContent.centroseducativos[0].ProvinciaDescripcion, jsonContent.centroseducativos[0].ProvinciaId, false, false);
                ponerValorSeleccionado('cmb_1_4_5_1_'+indice, jsonContent.centroseducativos[0].ProvinciaId);
                habilita('cmb_1_4_5_1_'+indice,false,false);
                //distrito
                document.getElementById('cmb_1_4_6_1_'+indice).options.length=1;
                document.getElementById('cmb_1_4_6_1_'+indice).options[1]=new Option(jsonContent.centroseducativos[0].DistritoDescripcion, jsonContent.centroseducativos[0].DistritoId, false, false);
                ponerValorSeleccionado('cmb_1_4_6_1_'+indice, jsonContent.centroseducativos[0].DistritoId);
                habilita('cmb_1_4_6_1_'+indice,false,false);
                //nombre ie
                document.getElementById('txt_1_4_8_1_'+indice).value=jsonContent.centroseducativos[0].Descripcion ;
                //direccion
                document.getElementById('txt_1_4_9_1_'+indice).value=jsonContent.centroseducativos[0].Direccion+' '+jsonContent.centroseducativos[0].NumeroCalle ;
         
            }
            
            
        }else{
            habilita('cmb_1_4_4_1_'+indice,false,true);
            habilita('cmb_1_4_5_1_'+indice,false,true);
            habilita('cmb_1_4_6_1_'+indice,false,true);
            habilita('txt_1_4_8_1_'+indice,false,true);
            habilita('txt_1_4_9_1_'+indice,false,true);
                
            mensaje+='El centro educativo no existe.\n';
        }
    }
    return mensaje;
}


//////////Datos de la madre


function madreControles(elemento,indice){
    var mensaje="";
    var nombre=elemento.name;
    switch($(nombre).value){
        case '1':
            //si
            habilita('txt_1_5_3_1_'+indice,true,false);
            break;
        case '2':
            //no
            habilita('txt_1_5_3_1_'+indice,false,true);
            break;
        case '0':
            //no
            habilita('txt_1_5_3_1_'+indice,false,true);
            break;
    }
    return mensaje;
}
function madreTotalHijos(elemento,indice){
    var mensaje="";
    var nombre=elemento.name;
    switch($('cmb_1_2_1_1_0').value){
        case '4':
            //gestante
            if(parseInt(document.getElementById("txt_1_5_4_1_0").value,10)<0){
                mensaje+="El número de hijos debe ser mayor o igual a cero\n";
            }
            break;
        case '5':
            //dando lactar
            if(parseInt(document.getElementById("txt_1_5_4_1_0").value,10)<1){
                mensaje+="El número de hijos debe ser mayor o igual a uno\n";
            }
            break;
    }
    return mensaje;
}
function madreHijosFallecidos(elemento,indice){
    var mensaje="";
    if(parseInt(document.getElementById("txt_1_5_4_1_0").value,10)>0){
        //if(parseInt(document.getElementById("txt_1_5_5_1_0").value,10)==parseInt(document.getElementById("txt_1_5_6_1_0").value,10)){
        //mensaje+="El número de hijos y el de fallecidos no puede ser igual.\n";
        //}
    }
    return mensaje;
}

        
//Otros
function calculaCodigo(){
    if($('cmb_1_2_1_1_0').value=='4' || $('cmb_1_2_1_1_0').value=='5'){
        //madre gestante
        var tipoDocumento=$("cmb_1_2_2_1_0").value;
        var numeroDocumento=document.getElementById("txt_1_2_3_1_0").value;
        var numeroHijo='0';
        document.getElementById("txt_1_6_3_1_0").value=""+tipoDocumento+"-"+numeroDocumento+"-"+numeroHijo+"";
    }else{
        //otros tipos de beneficiario
        var tipoDocumento=$("cmb_1_2_13_1_0").value;
        var numeroDocumento=document.getElementById("txt_1_2_14_1_0").value;
        var numeroHijo=document.getElementById("txt_1_2_10_2_0").value;
        document.getElementById("txt_1_6_3_1_0").value=""+tipoDocumento+"-"+numeroDocumento+"-"+numeroHijo+"";  
    }

}



//----------------------------------RESPONSABLE DNI-----------------------------------------------------------

function responsableDNI(elemento, indice){

    var mensaje="";
    //número documento
    //mensaje+=validaFormatoTipoDocumento($('cmb_1_2_2_1_0').value,elemento.value);
    if(!validacionSubmit){
        //obtiene datos del beneficiario cuando es DNI

            var url = '../utiles/reniec.jsp';
            var pars = 'Dni='+elemento.value;
            new Ajax.Request( url, { method: 'get',asynchronous: false,parameters: pars,
                onComplete: function(originalRequest){
                    jsonRaw = originalRequest.responseText;
                    jsonContent = eval('(' + jsonRaw + ')');
                }
            });

            if(jsonContent.reniecs[0].ApellidoPaterno!=''){
                document.getElementById('txt_1_6_2_2_0').value=
                jsonContent.reniecs[0].Nombre+' '+
                ' '+jsonContent.reniecs[0].ApellidoPaterno+' '+
                jsonContent.reniecs[0].ApellidoMaterno;
                             
                habilita('txt_1_6_2_2_0',false,false);

            }else{
                
                habilita('txt_1_6_2_2_0',true,false);
               
                mensaje+='El numero de DNI no existe.\n';
                mensaje+='[txt_1_6_2_2_0]';
                
            }

    }
    return mensaje;


}