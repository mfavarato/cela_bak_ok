function postSubmit(){

}
function postCarga(){

}
function numeroDocumento(elemento, indice){
    var mensaje="";
    
    //número documento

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
            document.getElementById('txt_100_1_2_1_0').value=jsonContent.reniecs[0].ApellidoPaterno;
            document.getElementById('txt_100_1_3_1_0').value=jsonContent.reniecs[0].ApellidoMaterno;
            document.getElementById('txt_100_1_4_1_0').value=jsonContent.reniecs[0].Nombre;

                
        }else{
                
            mensaje+='El número de DNI no existe.\n';

        }
 
    }

    return mensaje;
}
