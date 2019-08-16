/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package datos.ventas;

import java.util.Date;
import java.util.List;
import javax.ejb.Local;

/**
 *
 * @author wiljo
 */
@Local
public interface T_VTAPEDIDOFacadeLocal {

    void create(T_VTAPEDIDO t_VTAPEDIDO);

    void edit(T_VTAPEDIDO t_VTAPEDIDO);

    void remove(T_VTAPEDIDO t_VTAPEDIDO);

    public T_VTAPEDIDO find(int idPedido);

    public List<T_VTAPEDIDO> findTodos()  ;

    List<T_VTAPEDIDO> findRange(int[] range);

    int count();
    
    List<T_VTAPEDIDO> findByPeriodo (Date desde, Date hasta);
    
    List<T_VTAPEDIDO> findAllreg();
}
