/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package fw1war.utiles;
import java.util.Calendar;
import java.util.Timer;
import java.util.TimerTask;


public class Notificador extends TimerTask {

  public void run() {
    System.out.println("Generando notificaciones");
    //TODO generate report
  }

}
class MainApplication {
  public static void main(String[] args) {
    Timer timer = new Timer();
    Calendar date = Calendar.getInstance();
    date.set(Calendar.HOUR, 0);
    date.set(Calendar.MINUTE, 0);
    date.set(Calendar.SECOND, 0);
    date.set(Calendar.MILLISECOND, 0);
    // Schedule to run every day in midnight
    timer.schedule(
      new Notificador(),
      date.getTime(),
      1000 * 60 * 60 * 24 * 1
    );
  }
}