<%@tag description="put the tag description here" pageEncoding="ISO-8859-1"%>

<%-- The list of normal or fragment attributes can be specified here: --%>
<%@attribute name="tipobeneficiario"%>


<%-- any content can be specified here e.g.: --%>

<script type="text/javascript">
    function tipobeneficiario(elemento){
        //microredes

        var cmb_tipobeneficiario=elemento.name;
        



        document.getElementById('cmb_annoEscolar').options.length=1;
        if($(cmb_tipobeneficiario).value=='2'){
            
             document.getElementById("cmb_annoEscolar").options[1]=new Option(" 3 ","3", false, false);
             document.getElementById("cmb_annoEscolar").options[2]=new Option(" 4 ","4", false, false);
             document.getElementById("cmb_annoEscolar").options[3]=new Option(" 5 ","5", false, false);
        }
        if($(cmb_tipobeneficiario).value=='3'){
             document.getElementById("cmb_annoEscolar").options[1]=new Option(" 1 ","1", false, false);
             document.getElementById("cmb_annoEscolar").options[2]=new Option(" 2 ","2", false, false);
             document.getElementById("cmb_annoEscolar").options[3]=new Option(" 3 ","3", false, false);
             document.getElementById("cmb_annoEscolar").options[4]=new Option(" 4 ","4", false, false);
             document.getElementById("cmb_annoEscolar").options[5]=new Option(" 5 ","5", false, false);
             document.getElementById("cmb_annoEscolar").options[6]=new Option(" 6 ","6", false, false);
        }
        if($(cmb_tipobeneficiario).value=='0' | $(cmb_tipobeneficiario).value=='1' | $(cmb_tipobeneficiario).value=='4'){
            document.getElementById("cmb_annoEscolar").disable=true;
        }

    }
</script>