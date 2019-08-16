/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package datos.incidente;

import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import java.util.Base64;

/**
 *
 * @author user
 */
@Stateless
public class ImagenesFacade extends AbstractFacade<Imagenes> implements ImagenesFacadeLocal {

    @PersistenceContext(unitName = "cela-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public ImagenesFacade() {
        super(Imagenes.class);
    }
    public List<Imagenes> findByTicketid(Integer ticketId) {
      Query q = em.createQuery("select c from Imagenes c "+
              " where c.ticketid.ticketId=:id1");
      q.setParameter("id1", ticketId);
      return q.getResultList();
    }    
    public List<Imagenes> findByCod(Integer ticketId, Integer tipo) {
      Query q = em.createQuery("select c from Imagenes c "+
              " where c.ticketid.ticketId=:id1 and c.tipo=:id2");
      q.setParameter("id1", ticketId);
      q.setParameter("id2", tipo);
      return q.getResultList();
    }    
    public List<Imagenes> findByPed(Integer numped, Integer tipo) {
      Query q = em.createQuery("select c from Imagenes c "+
              " where c.numped=:id1 and c.tipo=:id2");
      q.setParameter("id1", numped);
      q.setParameter("id2", tipo);
      return q.getResultList();
    }    
}
