var id_implementada ='cmb_10_4_2_1_0';
var id_porque='rc_10_4_3_1_0';


function implementadaGobiernoLocal(){
    var mensaje="";
    if($(id_implementada).value=='1'){
        habilita(id_porque,true,false);
    }else if($(id_implementada).value=='2'){
        habilita(id_porque,false,true);
    }else{
        habilita(id_porque,false,true);
    }
    return mensaje;
}



function postCarga(){
    

}
function postSubmit(){

}
