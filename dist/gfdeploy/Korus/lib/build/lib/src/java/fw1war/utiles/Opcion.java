/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.utiles;

import org.json.JSONException;
import org.json.JSONObject;

/**
 *
 * @author Mario
 */
public class Opcion {

    private String Valor;
    private String Descripcion;

    public JSONObject toJSONObject() throws JSONException {
        JSONObject jsonObj = new JSONObject();
        jsonObj.put("Valor", this.Valor);
        jsonObj.put("Descripcion", this.Descripcion);
        
        return jsonObj;
    }

    public String getValor() {
        return Valor;
    }

    public void setValor(String Valor) {
        this.Valor = Valor;
    }

    public String getDescripcion() {
        return Descripcion;
    }

    public void setDescripcion(String Descripcion) {
        this.Descripcion = Descripcion;
    }
}
