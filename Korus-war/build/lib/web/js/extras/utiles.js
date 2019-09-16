validarDecimalEsMayor///////////////Para duplicar filas
function reiniciaFila(idTabla){
    var tblBody = document.getElementById(idTabla).tBodies[0];
    for(var i=1;i<=tblBody.rows.length-1;i++){
         tblBody.deleteRow(i);
    }
     document.getElementById('txt_'+idTabla).value=0;
     
}
function borrarFila(idTabla){
    var tblBody = document.getElementById(idTabla).tBodies[0];
    var filaBorrar=tblBody.rows.length-1;
    if(filaBorrar==0){
        alert('No está permitido borrar la última fila.');
    }else{
        tblBody.deleteRow(filaBorrar);
        document.getElementById('txt_'+idTabla).value=(filaBorrar-1);
        //alert(tblBody.rows.length);
    }
}
function agregarFila(idTabla, borrar){
    var tblBody = document.getElementById(idTabla).tBodies[0];
    var filaAgregar=tblBody.rows.length;
    var newNode = tblBody.rows[tblBody.rows.length-1].cloneNode(true);
	
    //inputs
    var inputs = newNode.getElementsByTagName("input");
    for( var i=0; i < inputs.length; ++i)
    {
        var cod=inputs[i].id;
        inputs[i].id = cod.substring(0,cod.length-1) +filaAgregar;
        inputs[i].name =inputs[i].id;
        
        if(borrar==true){
            if (inputs[i].type == "text" || inputs[i].type == "textarea"){
                inputs[i].value = "";  
            }else if (inputs[i].type == "radio"){
                inputs[i].checked = false;
            }else if (inputs[i].type == "checkbox"){
                inputs[i].checked = false;
            }  
        }
        
        /*if (inputs[i].type == "text" || inputs[i].type == "textarea"){
                inputs[i].value = "";  
        }else if (inputs[i].type == "select-one"){
                inputs[i].selectedIndex = 0;
        }else if (inputs[i].type == "checkbox"){
                inputs[i].checked = false;
        }*/
        // alert(inputs[i].id);
    }
    //combos
    var combos = newNode.getElementsByTagName("select");
    for( var i=0; i < combos.length; ++i)
    {
        var cod=combos[i].id;
        combos[i].id = cod.substring(0,cod.length-1) +filaAgregar;
        combos[i].name =combos[i].id;
        if(borrar==true){
            combos[i].options[0].selected=true; 
        }
       
        //alert(combos[i].id);
    }
    //spry
    var sprys = newNode.getElementsByTagName("span");
    for( var i=0; i < sprys.length; ++i)
    {
        var cod=sprys[i].id;
        if(cod!=null && cod.length>0 && cod.substring(0,4)=="spry"){
            sprys[i].id = cod.substring(0,cod.length-1) +filaAgregar;
            //alert(sprys[i].id);
        }
		
    }

    tblBody.appendChild(newNode);
    agregaFilaSpry(idTabla,filaAgregar);
    
    document.getElementById('txt_'+idTabla).value=filaAgregar;
    
    //reiniciaFila(idTabla,filaAgregar);

}


/////////Si cumple la selección del componente
function cumpleSeleccion(nombre,patron){
    if(nombre.indexOf('txt')>-1){
        
    }else if(nombre.indexOf('rc')>-1){
        var elemento=document.getElementsByName(nombre);
        var cumple_seleccion=false;
        if(patron=='*'){
            //*
            for(var i=0; i < elemento.length; i++){
                if(elemento[i].checked){
                    cumple_seleccion=true;
                }
            }
        }else{
            //1
            if(elemento[patron].checked){
                cumple_seleccion=true;
            }
        }
        return cumple_seleccion;
    }else if(nombre.indexOf('cmb')>-1){
        var elemento=document.getElementById(nombre);
        var cumple_seleccion=false;
        if(patron=='*'){
            //* alguno menos 0
            for(var i=1; i < elemento.length; i++){
                if(elemento.options[i].selected){
                    cumple_seleccion=true;
                }
            }
        }else {
            //1
            if(elemento.options[patron].selected){
                cumple_seleccion=true;
            }
        }
        if(elemento.options[0].selected){
            if(modo=='+'){
                cumple_seleccion=false; 
            }else if(modo=='-'){
                cumple_seleccion=true; 
            }
       
        }
        return cumple_seleccion;
    }
}



///////////////Existe algún seleccionado
function existeSeleccion(nombre){
    if(nombre.indexOf('txt')>-1){
        
    }else if(nombre.indexOf('rc')>-1){
        var elemento=document.getElementsByName(nombre);
        var cumple_seleccion=false;
        for(var i=0; i < elemento.length; i++){
            if(elemento[i].checked){
                cumple_seleccion=true;
            }
        }
        return cumple_seleccion;
    }else if(nombre.indexOf('cmb')>-1){
        var elemento=document.getElementById(nombre);
        var cumple_seleccion=false;
        //* alguno menos 0
        for(var i=1; i < elemento.length; i++){
            if(elemento.options[i].selected){
                cumple_seleccion=true;
            }
        }
        return cumple_seleccion;
    }
}




/////////Obtener seleccionado index
function obtenerIndexSeleccionado(nombre){
    if(nombre.indexOf('txt')>-1){
        
    }else if(nombre.indexOf('rc')>-1){
        var elemento=document.getElementsByName(nombre);
        for(var i=0; i < elemento.length; i++){
            if(elemento[i].checked){
                return i;
            }
        }
        return -1;  
    }else if(nombre.indexOf('cmb')>-1){
        var elemento=document.getElementsByName(nombre);
        return elemento.selectedIndex;
    }
}





/////////Obtener seleccionado valor
function obtenerValorSeleccionadoRc(nombre){
    if(nombre.indexOf('rc')>-1){
        var elemento=document.getElementsByName(nombre);
        for(var i=0; i < elemento.length; i++){
            if(elemento[i].checked){
                return elemento.value;
            }
        }
        return -1;
    }
}



/////////Poner valor seleccionado
function ponerValorSeleccionado(nombre, valor){
    if(nombre.indexOf('txt')>-1){
        
    }else if(nombre.indexOf('rc')>-1){
        var elemento=document.getElementsByName(nombre);
        for(var i=0; i<elemento.length; i++){
            if(elemento[i].value==valor){
                elemento[i].checked=true;
            }
            if(valor=='-1'){
                elemento[i].checked=false;
            }
        } 
    }else if(nombre.indexOf('cmb')>-1){
        var elemento=document.getElementById(nombre);
        for(var i=0; i<elemento.options.length; i++){
            if(elemento.options[i].value==valor){
                elemento.options[i].selected=true;
            }
        }
    }
}




///////Aplica estilo
function aplicaEstiloRc(nombre, estilo){
    //alert('a1');
    var elemento=document.getElementsByName(nombre);
    //alert(nombre);
    //alert(elemento.length);
    for(var i=0; i < elemento.length; i++){
        elemento[i].style.border=estilo;
        //alert(i);
    }
}





///////////// Habilitar
function habilita(nombre,estado,borrarDatos) { 
    
    if(nombre.indexOf('txt')>-1){
        var elemento=document.getElementById(nombre);
        if(!estado){
            elemento.className='deshabilitado';
            elemento.disabled=true;
        
        }else{
            elemento.disabled=false;
            elemento.className='textfieldValidState';
        }
        if(borrarDatos){
            elemento.value='';  
        }
    }else if(nombre.indexOf('rc')>-1){
        //alert('*');
        var elemento=document.getElementsByName(nombre);
        //alert(elemento.length);
        if(!estado){
            for(var i=0; i < elemento.length; i++){
                elemento.className='deshabilitado';
                elemento[i].disabled=true;
            }

        }else{
            for(var i=0; i < elemento.length; i++){
                elemento[i].disabled=false;
                elemento.className='textfieldValidState';
            }

        }
    
        if(borrarDatos){
            for(var i=0; i < elemento.length; i++){
                elemento[i].checked=false;
            }
        }
    }else if(nombre.indexOf('cmb')>-1){
        var elemento=document.getElementById(nombre);
        if(!estado){
            elemento.className='deshabilitado';
            elemento.disabled=true;
        }else{
            elemento.disabled=false;
            elemento.className='textfieldValidState';
        }
        if(borrarDatos){
            elemento.options[0].selected=true;
        }
    }
}




//////////Si esta activo
function estaActivo(nombre) { 
    if(nombre.indexOf('txt')>-1){
        var elemento=document.getElementById(nombre);
        if(elemento.disabled){
            return false;
        }else{
            return true;
        } 
    }else if(nombre.indexOf('rc')>-1){
        var elemento=document.getElementsByName(nombre);
        var algunActivo=false;
        for(var i=0; i < elemento.length; i++){
            if(elemento[i].disabled==false){
                algunActivo=true;
            }
        }
        if(algunActivo){
            return true;
        }else{
            return false;
        }
    }else if(nombre.indexOf('cmb')>-1){
        var elemento=document.getElementById(nombre);
        if(elemento.disabled){
            return false;
        }else{
            return true;
        }
    }
}


///////Mensaje
function mensajeValidacion(mensaje, nombreLabel, elemento){
    var nombre;
    if(elemento.name==null){
        nombre=elemento[0].name;
    }else{
        nombre=elemento.name;
    }
    //alert(nombre);
    if(nombre.indexOf('txt')>-1){
        if(mensaje!=''){
            alert(document.getElementById(nombreLabel).innerText +':\n'+ quitarNombreElemento(mensaje));
            
            if(!elemento.disabled){
                if(mensaje.indexOf('[')>0){
                    elemento.style.border = '1px black solid';
                    procesaNuevoFocus(mensaje);
                }else{
                    elemento.style.border = '5px red solid';
                    elemento.select();
                    elemento.focus();   
                }
          
            }
            return false;
        }else{
            elemento.style.border = '1px black solid';
            return true;
        }
    }else if(nombre.indexOf('rc')>-1){
        if(mensaje!=''){
            alert(document.getElementById(nombreLabel).innerText +':\n'+ quitarNombreElemento(mensaje));
            // alert('a');
            if(!elemento[0].disabled){
                //alert('b');
                if(mensaje.indexOf('[')>0){
                    elemento.style.border = '1px black solid';
                    procesaNuevoFocus(mensaje);
                }else{
                    //alert('c');
                    aplicaEstiloRc(elemento[0].name,'5px red solid');
                    elemento[0].focus(); 
                    //alert('d');                    
                }
            }
            return false;
        }else{
            aplicaEstiloRc(elemento[0].name,'1px black solid');
            return true;
        }
    }else if(nombre.indexOf('cmb')>-1){
        if(mensaje!=''){
            alert(document.getElementById(nombreLabel).innerText +':\n'+ quitarNombreElemento(mensaje));

            if(!elemento.disabled){
                if(mensaje.indexOf('[')>0){
                    elemento.style.border = '1px black solid';
                    procesaNuevoFocus(mensaje);
                }else{
                    //alert('a');
                    elemento.style.border = '2px red solid';
                    //alert('b');
                    elemento.focus();   
                }
            }
            //alert('c');
            return false;
        }else{
            elemento.style.border = '1px black solid';
            return true;
        }
    }
}
function quitarNombreElemento(mensaje){
    if(mensaje.indexOf('[')>0){
        var nombre=mensaje.substring(mensaje.indexOf('[')+1, mensaje.indexOf(']'))
        return mensaje.replace('['+nombre+']','');
    }else{
        return mensaje;
    }
    
}
function procesaNuevoFocus(mensaje){
    var nombre=mensaje.substring(mensaje.indexOf('[')+1, mensaje.indexOf(']'))
    //alert(nombre);
    if(nombre.indexOf('txt')>-1){
        var elemento=document.getElementById(nombre);
        elemento.style.border = '5px red solid';
        elemento.select();
        elemento.focus();
        elementoValidadoActual=nombre;
    }else if(nombre.indexOf('rc')>-1){
        var elemento=document.getElementsByName(nombre);
        aplicaEstiloRc(elemento[0].name,'5px red solid');
        elemento[0].focus();
        elementoValidadoActual=nombre;
    }else if(nombre.indexOf('cmb')>-1){
        var elemento=document.getElementById(nombre);
        elemento.style.border = '2px red solid';
        elemento.focus();
        elementoValidadoActual=nombre;
    }
}


///////Validación si es del tipo correcto
function esEntero(strValor){
    if( isNaN(parseInt(strValor,10)) ){
        return false;
    }else{
        var expreg=/(^-?\d+$)/;
        if ( expreg.test( strValor ) ){
            return true
        }else{
            return false
        }
    }
}

function esDecimal(strValor, decimales){
    if( isNaN(parseFloat(strValor)) ){
        return false;
    }else{
        var expreg=/(^-?\d+$)|(^-?\d+\.\d+$)/;
        if ( expreg.test( strValor ) ){
            return true
        }else{
            return false
        }
    }
}


//Fecha válida
/**
 * definimos las varables globales que van a contener la fecha completa, cada una de sus partes
 * y los dias correspondientes al mes de febrero segun sea el año bisiesto o no
 */
var a, mes, dia, anyo, febrero;    
/**
 * funcion para comprobar si una año es bisiesto
 * argumento anyo > año extraido de la fecha introducida por el usuario
 */
function anyoBisiesto(anyo){
    /**
     * si el año introducido es de dos cifras lo pasamos al periodo de 1900. Ejemplo: 25 > 1925
     */
    if (anyo < 100)
        var fin = anyo + 1900;
    else
        var fin = anyo ;

    /*
     * primera condicion: si el resto de dividir el año entre 4 no es cero > el año no es bisiesto
     * es decir, obtenemos año modulo 4, teniendo que cumplirse anyo mod(4)=0 para bisiesto
     */
    if (fin % 4 != 0)
        return false;
    else{
        if (fin % 100 == 0){
            /**
             * si el año es divisible por 4 y por 100 y divisible por 400 > es bisiesto
             */
            if (fin % 400 == 0){
                return true;
            }
            /**
             * si es divisible por 4 y por 100 pero no lo es por 400 > no es bisiesto
             */
            else {
                return false;
            }
        }
        /**
         * si es divisible por 4 y no es divisible por 100 > el año es bisiesto
         */
        else{
            return true;
        }
    }
}
    
    
/**
 * funcion principal de validacion de la fecha
 * argumento fecha > cadena de texto de la fecha introducida por el usuario
 */
function esFecha(elemento){
    var mensaje="";
    a=elemento.value;
    if (mask(a,'##/##/####')==1  || mask(a,'#/#/####')==1 || mask(a,'##/#/####')==1 || mask(a,'#/##/####')==1)  {
        dia=a.split("/")[0];
        mes=a.split("/")[1];
        anyo=a.split("/")[2];
        if( (isNaN(dia)==true) || (isNaN(mes)==true) || (isNaN(anyo)==true) )  {
            mensaje+="La fecha introducida debe estar formada s\u00F3lo por n\u00FAmeros.\n";
        }
        if(anyoBisiesto(anyo)){
            febrero=29;
        }else{
            febrero=28; 
        }
           
        //Mes dentro del rango
        if ((mes<1) || (mes>12)) {
            mensaje+="El mes introducido no es v\u00E1lido. El mes debe ser entre 1 y 12.\n";
        }
        //dia dentro del rango
        if ((mes==2) && ((dia<1) || (dia>febrero))){
            mensaje+="El d\u00EDa introducido no es v\u00E1lido.\n";
        }
        if (((mes==1) || (mes==3) || (mes==5) || (mes==7) || (mes==8) || (mes==10) || (mes==12)) && ((dia<1) || (dia>31))) {
            mensaje+="El d\u00EDa introducido no es v\u00E1lido.\n";
        }
        if (((mes==4) || (mes==6) || (mes==9) || (mes==11)) && ((dia<1) || (dia>30))) {
            mensaje+="El d\u00EDa introducido no es v\u00E1lido.\n";
        }
        //Año dentro del rango
        if ((anyo<1900) || (anyo>2050)){
            mensaje+="El a\u00F1o introducido no es v\u00E1lido.\n";
        } 
    }else{
        mensaje+="El formato de fecha no es v\u00E1lido, debe ser dd/mm/aaaa.\n";
    }
    return mensaje;
}    

function onKeyPressFecha(e, elemento)
{
    var keynum 
    var keychar 

	
    if(window.event) // IE 
    { 
	keynum = e.keyCode 
    } 
    else if(e.which) // Netscape/Firefox/Opera 
    { 
	keynum = e.which 
    } 
    keychar = String.fromCharCode(keynum) ;
    //alert(keychar);
    if(keynum==8 || keynum==46){
        return true;
    }
	
    var valorAntiguo=elemento.value;
    var conteo=veces(valorAntiguo, '/');

    var myregexp2 = new RegExp(/[^0-9]/);
    var mymatch2 = myregexp2.exec(keychar);
    if(mymatch2!=null && mymatch2.length>0){
        return false;
    }

	
    if(valorAntiguo.length==2 || valorAntiguo.length==5){
        if(conteo<2){
            elemento.value=elemento.value+'/';
        }
    }

    return true;

}
function veces(cadena, caracter){
    var conteo=0;
    for(var i=0;i<cadena.length;i++){
        //alert(cadena.charAt(i));
        if(cadena.charAt(i)==caracter){
            conteo=conteo+1;
        }
    }
    return conteo;
}

function esHora(strNombreDelCampo){
    //compara en formato 00:00
    a=document.getElementById(strNombreDelCampo).value
    if (mask(a,'##:##')==1  || mask(a,'#:#')==1 || mask(a,'##:#')==1 || mask(a,'#:##')==1)  {
		
        hora=a.split(":")[0];
        minutos=a.split(":")[1];

        if( (isNaN(hora)==true) || (isNaN(minutos)==true) )  {
            alert("La hora introducida debe estar formada s\u00F3lo por n\u00FAmeros.");
            return false;
        }
			
        //Hora dentro del rango
        if ((hora<0) || (hora>23)) {
            alert("La hora no es v\u00E1lida. Debe estar en el rango de 0-23");
            return false;
        }
        //Minutos dentro del rango
        if ((minutos<0) || (minutos>59)) {
            alert("Los minutos no son v\u00E1lidos. Debe estar en el rango de 0-59");
            return false;
        }

        return true;
    }else{
        alert("El formato de hora no es v\u00E1lido, debe ser 00:00");
        return false;
    }
}    


//////Validación avanzada de textos
function validarNombreApellidos(valor){
    //longitud
    if(valor.length<2){
        //alert('Nombre inválido.');
        return false;
    }

    //Sí es dos y repetidos
    if(valor.length==2){
        if(valor.substr(0,1)==valor.substr(1,1)){
            //alert('Nombre inválido, repetidos.');
            return false;
        }
    }

    //Sí contiene vocales
    if(!(/[aeiouáéíóuAEIOUÁÉÍÓÚ]/.test(valor))){
        alert('No contiene vocales');
        return false;
    }

    //Sólo letras permitidas
    var myregexp2 = new RegExp(/[^a-zA-Z'\sáéíóúñÁÉÍÓÚÑ]/);
    var mymatch2 = myregexp2.exec(valor);
    if(mymatch2!=null && mymatch2.length>0){
        alert('Contiene carácteres inválidos');
        return false;
    }

//    //Letras no repetidas
//    var myregexp = new RegExp(/(.)\1/);
//    var mymatch = myregexp.exec(valor);
//    if(mymatch!=null && mymatch.length>0){
//        var invalido=true;
////        if((/[^m]mm[^m]/.test(valor)) || (/[^M]MM[^M]/.test(valor)) ){
////            invalido=false;
////        }else  if((/[^r]rr[^r]/.test(valor)) || (/[^R]RR[^R]/.test(valor)) ){
////            invalido=false;
////        }else  if((/[^l]ll[^l]/.test(valor)) || (/[^L]LL[^L]/.test(valor)) ){
////            invalido=false;
////        }else  if((/[^n]nn[^n]/.test(valor)) || (/[^N]NN[^N]/.test(valor)) ){
////            invalido=false;
////        }else  if((/[^c]cc[^c]/.test(valor)) || (/[^C]CC[^C]/.test(valor)) ){
////            invalido=false;
////        }else  if((/[^s]ss[^s]/.test(valor)) || (/[^S]SS[^S]/.test(valor)) ){
////            invalido=false;
////        }else  if((/[^t]tt[^t]/.test(valor)) || (/[^T]TT[^T]/.test(valor)) ){
////            invalido=false;
////        }else  if((/[^o]oo[^o]/.test(valor)) || (/[^O]OO[^O]/.test(valor)) ){
////            invalido=false;
////        }else  if((/[^p]pp[^p]/.test(valor)) || (/[^P]PP[^P]/.test(valor)) ){
////            invalido=false;
////        }else  if((/[^e]ee[^e]/.test(valor)) || (/[^E]EE[^E]/.test(valor)) ){
////            invalido=false;
////        }else  if((/[^a]aa[^a]/.test(valor)) || (/[^A]AA[^A]/.test(valor)) ){
////            invalido=false;
////        }
////        if((/cc[^c]/.test(valor)) || (/CC[^C]/.test(valor)) ){
////            invalido=false;
////        }
////        if((/ll[^l]/.test(valor)) || (/LL[^L]/.test(valor)) ){
////            invalido=false;
////        }
//        if(invalido){
//            alert('Carácteres repetidos incorrectos '+mymatch[0]);
//            return false;
//        }
//    }
//
    
    //Repetición de ''
    if(/''/.test(valor)){
        alert('Contiene carácteres inválidos repetidos:\'');
        return false;
    }

    //Repetición de espacios
    if(/\s\s/.test(valor)){
        alert('Contiene espacios repetidos');
        return false;
    }
	
    //Secuencias inválidas
    var	lower   = "abcdefghijklmnopqrstuvwxyz",
    upper   = lower.toUpperCase(),
    numbers = "0123456789",
    qwerty  = "qwertyuiopasdfghjklzxcvbnm",
    start   = 4 - 1,
    seq     = "_" + valor.slice(0, start);
    for (i = start; i < valor.length; i++) {
        seq = seq.slice(1) + valor.charAt(i);
        if (lower.indexOf(seq)   > -1 ||
            upper.indexOf(seq)   > -1 ||
            numbers.indexOf(seq) > -1 ||
            qwerty.indexOf(seq) > -1) {
            alert('Secuencia incorrecta');
            return false;
        }
    }

    return true;
}
function validarDireccion(valor){
    //longitud
    if(valor.length<2){
        //alert('Dirección inválida.');
        return false;
    }

    //Sí es dos y repetidos
    if(valor.length==2){
        if(valor.substr(0,1)==valor.substr(1,1)){
            alert('Dirección inválida, repetidos');
            return false;
        }
    }

    //Sí contiene vocales
    if(!(/[aeiouáéíóuAEIOUÁÉÍÓÚ]/.test(valor))){
        alert('No contiene vocales');
        return false;
    }

    //Sólo letras permitidas
    var myregexp2 = new RegExp(/[^a-zA-Z0-9'\sáéíóúñ\x5C\x2FÁÉÍÓÚÑ:\.-]/);
    var mymatch2 = myregexp2.exec(valor);
    if(mymatch2!=null && mymatch2.length>0){
        alert('Contiene carácteres inválidos');
        return false;
    }

//    //Letras no repetidas
//    var myregexp = new RegExp(/(.)\1/);
//    var mymatch = myregexp.exec(valor);
//    if(mymatch!=null && mymatch.length>0){
//        var invalido=true;
////        if((/[^m]mm[^m]/.test(valor)) || (/[^M]MM[^M]/.test(valor)) ){
////            invalido=false;
////        }else  if((/[^r]rr[^r]/.test(valor)) || (/[^R]RR[^R]/.test(valor)) ){
////            invalido=false;
////        }else  if((/[^l]ll[^l]/.test(valor)) || (/[^L]LL[^L]/.test(valor)) ){
////            invalido=false;
////        }else  if((/[^n]nn[^n]/.test(valor)) || (/[^N]NN[^N]/.test(valor)) ){
////            invalido=false;
////        }else  if((/[^c]cc[^c]/.test(valor)) || (/[^C]CC[^C]/.test(valor)) ){
////            invalido=false;
////        }else  if((/[^s]ss[^s]/.test(valor)) || (/[^S]SS[^S]/.test(valor)) ){
////            invalido=false;
////        }else  if((/[^t]tt[^t]/.test(valor)) || (/[^T]TT[^T]/.test(valor)) ){
////            invalido=false;
////        }else  if((/[^o]oo[^o]/.test(valor)) || (/[^O]OO[^O]/.test(valor)) ){
////            invalido=false;
////        }else  if((/[^p]pp[^p]/.test(valor)) || (/[^P]PP[^P]/.test(valor)) ){
////            invalido=false;
////        }else  if((/[^e]ee[^e]/.test(valor)) || (/[^E]EE[^E]/.test(valor)) ){
////            invalido=false;
////        }else  if((/[^a]aa[^a]/.test(valor)) || (/[^A]AA[^A]/.test(valor)) ){
////            invalido=false;
////        }else  if(/\d\d/.test(valor)){
////            invalido=false;
////        }
////        if((/cc[^c]/.test(valor)) || (/CC[^C]/.test(valor)) ){
////            invalido=false;
////        }
////        if((/ll[^l]/.test(valor)) || (/LL[^L]/.test(valor)) ){
////            invalido=false;
////        }
//        if(invalido){
//            alert('Carácteres repetidos incorrectos '+mymatch[0]);
//            return false;
//        }
//    }
 
    
    //Repetición de ''
    if(/''/.test(valor)){
        alert('Contiene carácteres inválidos repetidos:\'');
        return false;
    }

    //Repetición de espacios
    if(/\s\s/.test(valor)){
        alert('Contiene espacios repetidos');
        return false;
    }
	
    //Secuencias inválidas
    var	lower   = "abcdefghijklmnopqrstuvwxyz",
    upper   = lower.toUpperCase(),
    qwerty  = "qwertyuiopasdfghjklzxcvbnm",
    start   = 4 - 1,
    seq     = "_" + valor.slice(0, start);
    for (i = start; i < valor.length; i++) {
        seq = seq.slice(1) + valor.charAt(i);
        if (lower.indexOf(seq)   > -1 ||
            upper.indexOf(seq)   > -1 ||
            qwerty.indexOf(seq) > -1) {
            alert('Secuencia incorrecta');
            return false;
        }
    }

    return true;
}
function validarNumeroYAlfanumerico(valor){
   
    //permite numero y numeros-letras
    var myregexp2 = new RegExp(/[a-zA-Z0-9'áéíóúñÁÉÍÓÚÑ]/);
    var mymatch2 = myregexp2.exec(valor);
    if(mymatch2!=null && mymatch2.length>0){
        myregexp2 = new RegExp(/[0-9]/);
        mymatch2 = myregexp2.exec(valor);
        if(mymatch2!=null && mymatch2.length>0){
        }else{
            //alert('Contiene sólo letras.');
            return false;
        }
    }else{
        //alert('Contiene letras inválidas.');
        return false;
    }

    //para caracteres invalidos
    myregexp2 = new RegExp(/[^a-zA-Z0-9áéíóúñÁÉÍÓÚÑ]/);
    mymatch2 = myregexp2.exec(valor);
    if(mymatch2!=null && mymatch2.length>0){
        //alert('Contiene letras inválidas.');
        return false;
    }
    
    return true;
}
function validarDigitos(valor){
    //Sólo letras permitidas
    var myregexp2 = new RegExp(/[^0-9]/);
    var mymatch2 = myregexp2.exec(valor);
    if(mymatch2!=null && mymatch2.length>0){
        //alert('Contiene letras inválidas.');
        return false;
    }

    return true;
}


function validarEnteroEsMayor(valor, min){
    if(parseInt(valor,10)>=min){
        return false;
    }
    return true;
}
function validarEnteroEsMenor(valor, max){
    if(parseInt(valor,10)<=max){
        return false;
    }
    return true;
}
function validarDecimalEsMayor(valor, min){
    if(parseFloat(valor)>=parseFloat(min)){
        return false;
    }
    return true;
}
function validarDecimalEsMenor(valor, max){
    if(parseFloat(valor)<=parseFloat(max)){
        return false;
    }
    return true;
}

function validaFormatoTipoDocumento(tipo,valor){
    //alert(tipo);
    var mensaje="";
    if(/-/.test(valor)){
        mensaje+="El número de documento contiene carácteres inválidos.\n";
    }
    if(tipo=='1'){
        //dni
        if(valor.length!=8){
            mensaje+="El DNI debe tener 8 dígitos.\n";
        }
    }else if(tipo=='2'){
        //partida
    }else{
        if(valor.length<4){
            mensaje+="El número de documento debe tener al menos 4 dígitos.\n";
        }
    }
    return mensaje;
}

function compararFechas(fecha1,fecha2,operador){
    if(fecha2=='AHORA' || fecha2=='MANANA'){
        var ahora=new Date();
        fecha2=ahora.getUTCDate()+'/'+(ahora.getUTCMonth()+1)+'/'+ahora.getUTCFullYear();
        //alert(fecha2);
    }
    /*
		getTime() - Number of milliseconds since 1/1/1970 @ 12:00 AM 
		getSeconds() - Number of seconds (0-59) 
		getMinutes() - Number of minutes (0-59) 
		getHours() - Number of hours (0-23) 
		getDay() - Day of the week(0-6). 0 = Sunday, ... , 6 = Saturday 
		getDate() - Day of the month (0-31) 
		getMonth() - Number of month (0-11) 
		getFullYear() - The four digit year (1970-9999) 
     */
    //Con tokens
    arr_partes_fecha1 = fecha1.split("/");
    arr_partes_fecha2 = fecha2.split("/");

    var date1 = new Date(arr_partes_fecha1[2],arr_partes_fecha1[1]-1,arr_partes_fecha1[0]);
    var date2 = new Date(arr_partes_fecha2[2],arr_partes_fecha2[1]-1,arr_partes_fecha2[0]);
		
    if (operador=='>'){
        if (date1 > date2){return true}
    }
    if (operador=='='){
        //if (date1.toString()== date2.toString()){return true}
        if (date1.getDate()== date2.getDate()  && date1.getMonth()== date2.getMonth()  && date1.getFullYear()== date2.getFullYear()){return true}
    }
    if (operador=='<'){
        if (date1 < date2){return true}
    }		
    return false;
}
		
function compararHoras(hora1,hora2,operador){
    //Con tokens
    arr_partes_hora1 = hora1.split(":");
    arr_partes_hora2 = hora2.split(":");

    var fecha1 = new Date(2005,1,1, arr_partes_hora1[0], arr_partes_hora1[1],0,0);
    var fecha2 = new Date(2005,1,1, arr_partes_hora2[0],arr_partes_hora2[1],0,0);
		
    if (operador=='>'){
        if (fecha1 > fecha2){return true}
    }
    if (operador=='='){
        //if (date1.toString()== date2.toString()){return true}
        if (fecha1.getHours()== fecha2.getHours()  && fecha1.getMinutes()== fecha2.getMinutes()){return true}
    }
    if (operador=='<'){
        if (fecha1 < fecha2){return true}
    }		
    
    return false;
}


function trim(inputString) {
    // Removes leading and trailing spaces from the passed string. Also removes
    // consecutive spaces and replaces it with one space. If something besides
    // a string is passed in (null, custom object, etc.) then return the input.
    if (typeof inputString != "string") { return inputString; }
    var retValue = inputString;
    var ch = retValue.substring(0, 1);
    while (ch == " ") { // Check for spaces at the beginning of the string
        retValue = retValue.substring(1, retValue.length);
        ch = retValue.substring(0, 1);
    }
    ch = retValue.substring(retValue.length-1, retValue.length);
    while (ch == " ") { // Check for spaces at the end of the string
        retValue = retValue.substring(0, retValue.length-1);
        ch = retValue.substring(retValue.length-1, retValue.length);
    }
    while (retValue.indexOf("  ") != -1) { // Note that there are two spaces in the string - look for multiple spaces within the string
        retValue = retValue.substring(0, retValue.indexOf("  ")) + retValue.substring(retValue.indexOf("  ")+1, retValue.length); // Again, there are two spaces in each of the strings
    }
    return retValue; // Return the trimmed string back to the user
} // Ends the "trim" function

// ---------------------------------------------------------------------------|
// qryHowOld                                                                  |
// Description: How old someone is in the format:                             |
// XXX Years XX Months X Weeks X Days                                         |
// Birth Date could be specified like Date.UTC(2002,8,16,17,42,0)             |
//                                                                            |
// Arguments:                                                                 |
//    varAsOfDate: as of date                                                 |
//    varBirthDate: birth date                                                |
//                                                                            |
function qryHowOld(varAsOfDate, varBirthDate)
{
    var dtAsOfDate;
    var dtBirth;
    var dtAnniversary;
    var intSpan;
    var intYears;
    var intMonths;
    var intWeeks;
    var intDays;
    var intHours;
    var intMinutes;
    var intSeconds;
    var strHowOld;

    // get born date
    dtBirth = new Date(varBirthDate);
   
    // get as of date
    dtAsOfDate = new Date(varAsOfDate);

    // if as of date is on or after born date
    if ( dtAsOfDate >= dtBirth )
    {

        // get time span between as of time and birth time
        intSpan = ( dtAsOfDate.getUTCHours() * 3600000 +
            dtAsOfDate.getUTCMinutes() * 60000 +
            dtAsOfDate.getUTCSeconds() * 1000    ) -
            ( dtBirth.getUTCHours() * 3600000 +
            dtBirth.getUTCMinutes() * 60000 +
            dtBirth.getUTCSeconds() * 1000       )

        // start at as of date and look backwards for anniversary 

        // if as of day (date) is after birth day (date) or
        //    as of day (date) is birth day (date) and
        //    as of time is on or after birth time
        if ( dtAsOfDate.getUTCDate() > dtBirth.getUTCDate() ||
            ( dtAsOfDate.getUTCDate() == dtBirth.getUTCDate() && intSpan >= 0 ) )
        {

            // most recent day (date) anniversary is in as of month
            dtAnniversary = 
                new Date( Date.UTC( dtAsOfDate.getUTCFullYear(),
            dtAsOfDate.getUTCMonth(),
            dtBirth.getUTCDate(),
            dtBirth.getUTCHours(),
            dtBirth.getUTCMinutes(),
            dtBirth.getUTCSeconds() ) );

        }

        // if as of day (date) is before birth day (date) or
        //    as of day (date) is birth day (date) and
        //    as of time is before birth time
        else
        {

            // most recent day (date) anniversary is in month before as of month
            dtAnniversary = 
                new Date( Date.UTC( dtAsOfDate.getUTCFullYear(),
            dtAsOfDate.getUTCMonth() - 1,
            dtBirth.getUTCDate(),
            dtBirth.getUTCHours(),
            dtBirth.getUTCMinutes(),
            dtBirth.getUTCSeconds() ) );

            // get previous month
            intMonths = dtAsOfDate.getUTCMonth() - 1;
            if ( intMonths == -1 )
                intMonths = 11;

            // while month is not what it is supposed to be (it will be higher)
            while ( dtAnniversary.getUTCMonth() != intMonths )

            // move back one day
                dtAnniversary.setUTCDate( dtAnniversary.getUTCDate() - 1 );

        }

        // if anniversary month is on or after birth month
        if ( dtAnniversary.getUTCMonth() >= dtBirth.getUTCMonth() )
        {

            // months elapsed is anniversary month - birth month
            intMonths = dtAnniversary.getUTCMonth() - dtBirth.getUTCMonth();

            // years elapsed is anniversary year - birth year
            intYears = dtAnniversary.getUTCFullYear() - dtBirth.getUTCFullYear();

        }

        // if birth month is after anniversary month
        else
        {

            // months elapsed is months left in birth year + anniversary month
            intMonths = (11 - dtBirth.getUTCMonth()) + dtAnniversary.getUTCMonth() + 1;

            // years elapsed is year before anniversary year - birth year
            intYears = (dtAnniversary.getUTCFullYear() - 1) - dtBirth.getUTCFullYear();

        }

        // to calculate weeks, days, hours, minutes and seconds
        // we can take the difference from anniversary date and as of date

        // get time span between two dates in milliseconds
        intSpan = dtAsOfDate - dtAnniversary;

        // get number of weeks
        intWeeks = Math.floor(intSpan / 604800000);

        // subtract weeks from time span
        intSpan = intSpan - (intWeeks * 604800000);
      
        // get number of days
        intDays = Math.floor(intSpan / 86400000);

        // subtract days from time span
        intSpan = intSpan - (intDays * 86400000);

        // get number of hours
        intHours = Math.floor(intSpan / 3600000);
    
        // subtract hours from time span
        intSpan = intSpan - (intHours * 3600000);

        // get number of minutes
        intMinutes = Math.floor(intSpan / 60000);

        // subtract minutes from time span
        intSpan = intSpan - (intMinutes * 60000);

        // get number of seconds
        intSeconds = Math.floor(intSpan / 1000);

        // create output string     
        if ( intYears > 0 )
            if ( intYears > 1 )
                strHowOld = intYears.toString() + ' Years';
        else
            strHowOld = intYears.toString() + ' Year';
        else
            strHowOld = '';

        if ( intMonths > 0 )
            if ( intMonths > 1 )
                strHowOld = strHowOld + ' ' + intMonths.toString() + ' Months';
        else
            strHowOld = strHowOld + ' ' + intMonths.toString() + ' Month';
           
        if ( intWeeks > 0 )
            if ( intWeeks > 1 )
                strHowOld = strHowOld + ' ' + intWeeks.toString() + ' Weeks';
        else
            strHowOld = strHowOld + ' ' + intWeeks.toString() + ' Week';

        if ( intDays > 0 )
            if ( intDays > 1 )
                strHowOld = strHowOld + ' ' + intDays.toString() + ' Days';
        else
            strHowOld = strHowOld + ' ' + intDays.toString() + ' Day';

        if ( intHours > 0 )
            if ( intHours > 1 )
                strHowOld = strHowOld + ' ' + intHours.toString() + ' Hours';
        else
            strHowOld = strHowOld + ' ' + intHours.toString() + ' Hour';
 
        if ( intMinutes > 0 )
            if ( intMinutes > 1 )
                strHowOld = strHowOld + ' ' + intMinutes.toString() + ' Minutes';
        else
            strHowOld = strHowOld + ' ' + intMinutes.toString() + ' Minute';

        if ( intSeconds > 0 )
            if ( intSeconds > 1 )
                strHowOld = strHowOld + ' ' + intSeconds.toString() + ' Seconds';
        else
            strHowOld = strHowOld + ' ' + intSeconds.toString() + ' Second';

    }
    else
        strHowOld = 'Not Born Yet'

    // return string representation
    return strHowOld
}   
//                                                                            |
// qryHowOld                                                                  |
// ---------------------------------------------------------------------------|

    
    
    
    
    
function qryHowOldYears(varAsOfDate, varBirthDate)
{
    var dtAsOfDate;
    var dtBirth;
    var dtAnniversary;
    var intSpan;
    var intYears;
    var intMonths;
    var intWeeks;
    var intDays;
    var intHours;
    var intMinutes;
    var intSeconds;
    var strHowOld;

    // get born date
    dtBirth = new Date(varBirthDate);
   
    // get as of date
    dtAsOfDate = new Date(varAsOfDate);

    // if as of date is on or after born date
    if ( dtAsOfDate >= dtBirth )
    {

        // get time span between as of time and birth time
        intSpan = ( dtAsOfDate.getUTCHours() * 3600000 +
            dtAsOfDate.getUTCMinutes() * 60000 +
            dtAsOfDate.getUTCSeconds() * 1000    ) -
            ( dtBirth.getUTCHours() * 3600000 +
            dtBirth.getUTCMinutes() * 60000 +
            dtBirth.getUTCSeconds() * 1000       )

        // start at as of date and look backwards for anniversary 

        // if as of day (date) is after birth day (date) or
        //    as of day (date) is birth day (date) and
        //    as of time is on or after birth time
        if ( dtAsOfDate.getUTCDate() > dtBirth.getUTCDate() ||
            ( dtAsOfDate.getUTCDate() == dtBirth.getUTCDate() && intSpan >= 0 ) )
        {

            // most recent day (date) anniversary is in as of month
            dtAnniversary = 
                new Date( Date.UTC( dtAsOfDate.getUTCFullYear(),
            dtAsOfDate.getUTCMonth(),
            dtBirth.getUTCDate(),
            dtBirth.getUTCHours(),
            dtBirth.getUTCMinutes(),
            dtBirth.getUTCSeconds() ) );

        }

        // if as of day (date) is before birth day (date) or
        //    as of day (date) is birth day (date) and
        //    as of time is before birth time
        else
        {

            // most recent day (date) anniversary is in month before as of month
            dtAnniversary = 
                new Date( Date.UTC( dtAsOfDate.getUTCFullYear(),
            dtAsOfDate.getUTCMonth() - 1,
            dtBirth.getUTCDate(),
            dtBirth.getUTCHours(),
            dtBirth.getUTCMinutes(),
            dtBirth.getUTCSeconds() ) );

            // get previous month
            intMonths = dtAsOfDate.getUTCMonth() - 1;
            if ( intMonths == -1 )
                intMonths = 11;

            // while month is not what it is supposed to be (it will be higher)
            while ( dtAnniversary.getUTCMonth() != intMonths )

            // move back one day
                dtAnniversary.setUTCDate( dtAnniversary.getUTCDate() - 1 );

        }

        // if anniversary month is on or after birth month
        if ( dtAnniversary.getUTCMonth() >= dtBirth.getUTCMonth() )
        {

            // months elapsed is anniversary month - birth month
            intMonths = dtAnniversary.getUTCMonth() - dtBirth.getUTCMonth();

            // years elapsed is anniversary year - birth year
            intYears = dtAnniversary.getUTCFullYear() - dtBirth.getUTCFullYear();

        }

        // if birth month is after anniversary month
        else
        {

            // months elapsed is months left in birth year + anniversary month
            intMonths = (11 - dtBirth.getUTCMonth()) + dtAnniversary.getUTCMonth() + 1;

            // years elapsed is year before anniversary year - birth year
            intYears = (dtAnniversary.getUTCFullYear() - 1) - dtBirth.getUTCFullYear();

        }

        // to calculate weeks, days, hours, minutes and seconds
        // we can take the difference from anniversary date and as of date

        // get time span between two dates in milliseconds
        intSpan = dtAsOfDate - dtAnniversary;

        // get number of weeks
        intWeeks = Math.floor(intSpan / 604800000);

        // subtract weeks from time span
        intSpan = intSpan - (intWeeks * 604800000);
      
        // get number of days
        intDays = Math.floor(intSpan / 86400000);

        // subtract days from time span
        intSpan = intSpan - (intDays * 86400000);

        // get number of hours
        intHours = Math.floor(intSpan / 3600000);
    
        // subtract hours from time span
        intSpan = intSpan - (intHours * 3600000);

        // get number of minutes
        intMinutes = Math.floor(intSpan / 60000);

        // subtract minutes from time span
        intSpan = intSpan - (intMinutes * 60000);

        // get number of seconds
        intSeconds = Math.floor(intSpan / 1000);

        // create output string     
        if ( intYears > 0 )
            if ( intYears > 1 )
                strHowOld = intYears.toString() ;
        else
            strHowOld = intYears.toString() ;
        else
            strHowOld = '0';

 

    }
    else
        strHowOld = '0'

    // return string representation
    return strHowOld
}   

    
    
function qryHowOldMonths(varAsOfDate, varBirthDate)
{
    var dtAsOfDate;
    var dtBirth;
    var dtAnniversary;
    var intSpan;
    var intYears;
    var intMonths;
    var intWeeks;
    var intDays;
    var intHours;
    var intMinutes;
    var intSeconds;
    var strHowOld;
    var strHowOldM;


    // get born date
    dtBirth = new Date(varBirthDate);
   
    // get as of date
    dtAsOfDate = new Date(varAsOfDate);

    // if as of date is on or after born date
    if ( dtAsOfDate >= dtBirth )
    {

        // get time span between as of time and birth time
        intSpan = ( dtAsOfDate.getUTCHours() * 3600000 +
            dtAsOfDate.getUTCMinutes() * 60000 +
            dtAsOfDate.getUTCSeconds() * 1000    ) -
            ( dtBirth.getUTCHours() * 3600000 +
            dtBirth.getUTCMinutes() * 60000 +
            dtBirth.getUTCSeconds() * 1000       )

        // start at as of date and look backwards for anniversary 

        // if as of day (date) is after birth day (date) or
        //    as of day (date) is birth day (date) and
        //    as of time is on or after birth time
        if ( dtAsOfDate.getUTCDate() > dtBirth.getUTCDate() ||
            ( dtAsOfDate.getUTCDate() == dtBirth.getUTCDate() && intSpan >= 0 ) )
        {

            // most recent day (date) anniversary is in as of month
            dtAnniversary = 
                new Date( Date.UTC( dtAsOfDate.getUTCFullYear(),
            dtAsOfDate.getUTCMonth(),
            dtBirth.getUTCDate(),
            dtBirth.getUTCHours(),
            dtBirth.getUTCMinutes(),
            dtBirth.getUTCSeconds() ) );

        }

        // if as of day (date) is before birth day (date) or
        //    as of day (date) is birth day (date) and
        //    as of time is before birth time
        else
        {

            // most recent day (date) anniversary is in month before as of month
            dtAnniversary = 
                new Date( Date.UTC( dtAsOfDate.getUTCFullYear(),
            dtAsOfDate.getUTCMonth() - 1,
            dtBirth.getUTCDate(),
            dtBirth.getUTCHours(),
            dtBirth.getUTCMinutes(),
            dtBirth.getUTCSeconds() ) );

            // get previous month
            intMonths = dtAsOfDate.getUTCMonth() - 1;
            if ( intMonths == -1 )
                intMonths = 11;

            // while month is not what it is supposed to be (it will be higher)
            while ( dtAnniversary.getUTCMonth() != intMonths )

            // move back one day
                dtAnniversary.setUTCDate( dtAnniversary.getUTCDate() - 1 );

        }

        // if anniversary month is on or after birth month
        if ( dtAnniversary.getUTCMonth() >= dtBirth.getUTCMonth() )
        {

            // months elapsed is anniversary month - birth month
            intMonths = dtAnniversary.getUTCMonth() - dtBirth.getUTCMonth();

            // years elapsed is anniversary year - birth year
            intYears = dtAnniversary.getUTCFullYear() - dtBirth.getUTCFullYear();

        }

        // if birth month is after anniversary month
        else
        {

            // months elapsed is months left in birth year + anniversary month
            intMonths = (11 - dtBirth.getUTCMonth()) + dtAnniversary.getUTCMonth() + 1;

            // years elapsed is year before anniversary year - birth year
            intYears = (dtAnniversary.getUTCFullYear() - 1) - dtBirth.getUTCFullYear();

        }

        // to calculate weeks, days, hours, minutes and seconds
        // we can take the difference from anniversary date and as of date

        // get time span between two dates in milliseconds
        intSpan = dtAsOfDate - dtAnniversary;

        // get number of weeks
        intWeeks = Math.floor(intSpan / 604800000);

        // subtract weeks from time span
        intSpan = intSpan - (intWeeks * 604800000);
      
        // get number of days
        intDays = Math.floor(intSpan / 86400000);

        // subtract days from time span
        intSpan = intSpan - (intDays * 86400000);

        // get number of hours
        intHours = Math.floor(intSpan / 3600000);
    
        // subtract hours from time span
        intSpan = intSpan - (intHours * 3600000);

        // get number of minutes
        intMinutes = Math.floor(intSpan / 60000);

        // subtract minutes from time span
        intSpan = intSpan - (intMinutes * 60000);

        // get number of seconds
        intSeconds = Math.floor(intSpan / 1000);

        // create output string     
        if ( intYears > 0 )
            if ( intYears > 1 )
                strHowOld = intYears.toString() + ' Years';
        else
            strHowOld = intYears.toString() + ' Year';
        else
            strHowOld = '';

        if ( intMonths > 0 )
            if ( intMonths > 1 )
                strHowOldM =  '' + intMonths.toString() ;
        else
            strHowOldM = '' + intMonths.toString();
           
        if ( intWeeks > 0 )
            if ( intWeeks > 1 )
                strHowOld = strHowOld + ' ' + intWeeks.toString() + ' Weeks';
        else
            strHowOld = strHowOld + ' ' + intWeeks.toString() + ' Week';

        if ( intDays > 0 )
            if ( intDays > 1 )
                strHowOld = strHowOld + ' ' + intDays.toString() + ' Days';
        else
            strHowOld = strHowOld + ' ' + intDays.toString() + ' Day';

        if ( intHours > 0 )
            if ( intHours > 1 )
                strHowOld = strHowOld + ' ' + intHours.toString() + ' Hours';
        else
            strHowOld = strHowOld + ' ' + intHours.toString() + ' Hour';
 
        if ( intMinutes > 0 )
            if ( intMinutes > 1 )
                strHowOld = strHowOld + ' ' + intMinutes.toString() + ' Minutes';
        else
            strHowOld = strHowOld + ' ' + intMinutes.toString() + ' Minute';

        if ( intSeconds > 0 )
            if ( intSeconds > 1 )
                strHowOld = strHowOld + ' ' + intSeconds.toString() + ' Seconds';
        else
            strHowOld = strHowOld + ' ' + intSeconds.toString() + ' Second';

    }
    else
        strHowOldM = '0'

    // return string representation
    if(strHowOldM==null){
        strHowOldM = '0';
    }
    return strHowOldM
}   
//                                                                            |
// qryHowOld                                                                  |
// ---------------------------------------------------------------------------|

    
    
    
    
    
///Funciones útiles para fecha
function mask (InString, Mask)  {
    LenStr = InString.length;
    LenMsk = Mask.length;
    if ((LenStr==0) || (LenMsk==0))
        return(0);
    if (LenStr!=LenMsk)
        return(0);
    TempString=""
    for (Count=0; Count<=InString.length; Count++)  {
        StrChar = InString.substring(Count, Count+1);
        MskChar = Mask.substring(Count, Count+1);
        if (MskChar=='#') {
            if(!isNumberChar(StrChar))
                return(0);
        }else if (MskChar=='?') {
            if(!isAlphabeticChar(StrChar))
                return(0);
        }else if (MskChar=='!') {
            if(!isNumOrChar(StrChar))
                return(0);
        }else if (MskChar=='*') {
        }else {
            if (MskChar!=StrChar)
                return(0);
        }
    }
    return (1);
}

function isAlphabeticChar (InString)  {
    if(InString.length!=1)
        return (false);
    InString=InString.toLowerCase();
    RefString="abcdefghijklmnopqrstuvwxyz";
    if (RefString.indexOf (InString.toLowerCase(), 0)==-1)
        return (false);
    return (true);
}

function isNumberChar (InString)  {
    if(InString.length!=1)
        return (false);
    RefString="1234567890";
    if (RefString.indexOf (InString, 0)==-1)
        return (false);
    return (true);
}

function isNumOrChar (InString)  {
    if(InString.length!=1)
        return (false);
    InString=InString.toLowerCase();
    RefString="1234567890abcdefghijklmnopqrstuvwxyz";
    if (RefString.indexOf (InString, 0)==-1) 
        return (false);
    return (true);
}
	
function isPhone(InString)  {
    RefString="/1234567890*-#()";
    var i;
    for (i = 0; i < InString.length; i++)
    {   
        var c = InString.charAt(i);
        if (RefString.indexOf(c, 0)==-1){
            return (false);
        } 
    }
    return (true);
}

function emailCheck(str) {

    var at="@"
    var dot="."
    var lat=str.indexOf(at)
    var lstr=str.length
    var ldot=str.indexOf(dot)
		
    if (str.indexOf(at)==-1){
        return false
    }

    if (str.indexOf(at)==-1 || str.indexOf(at)==0 || str.indexOf(at)==lstr){
        return false
    }

    if (str.indexOf(dot)==-1 || str.indexOf(dot)==0 || str.indexOf(dot)==lstr){
        return false
    }

    if (str.indexOf(at,(lat+1))!=-1){
        return false
    }

    if (str.substring(lat-1,lat)==dot || str.substring(lat+1,lat+2)==dot){
        return false
    }

    if (str.indexOf(dot,(lat+2))==-1){
        return false
    }
		
    if (str.indexOf(" ")!=-1){
        return false
    }

    return true					
}


function insertAtCursor(myField, myValue) {
    //IE support
    if (document.selection) {
        myField.focus();
        sel = document.selection.createRange();
        sel.text = myValue;
    }else if (myField.selectionStart || myField.selectionStart == '0') {
        var startPos = myField.selectionStart;
        var endPos = myField.selectionEnd;
        myField.value = myField.value.substring(0, startPos)
            + myValue
            + myField.value.substring(endPos, myField.value.length);
    } else {
        myField.value += myValue;
    }
}



