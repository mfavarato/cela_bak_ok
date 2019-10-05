/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.general;

import datos.general.T_TABDETFacadeLocal;
import datos.incidente.Estado;
import datos.incidente.PtovtaFacadeLocal;
import datos.incidente.RoomFacadeLocal;
import datos.incidente.Ticket;
import datos.incidente.TicketFacadeLocal;
import datos.seguridad.UsuarioFacadeLocal;
import fw1war.mantenimiento.BufferedDataSource;
import fw1war.seguridad.Login;
import fw1war.utiles.Conexion;
import java.io.BufferedInputStream;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.sql.Blob;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Locale;
import java.util.Date;
import java.util.List;
import java.util.Properties;
import javax.activation.DataHandler;
import javax.activation.DataSource;
import javax.activation.FileDataSource;
import javax.mail.Address;
 
import javax.mail.Authenticator;
import javax.mail.BodyPart;
import javax.mail.Message;
import javax.mail.MessagingException;
import javax.mail.Multipart;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.AddressException;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeBodyPart;
import javax.mail.internet.MimeMessage;
import javax.mail.internet.MimeMultipart;
import javax.persistence.EntityManager;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
 
public class EnviarMail {
    //Conexión
    private Conexion conexion = new Conexion();
    java.util.Locale locale=new Locale("es","PE");
    
    //Facades
    T_TABDETFacadeLocal tabdetFacadeLocal = conexion.lookupT_TABDETFacadeLocal();    
    RoomFacadeLocal roomFacadeLocal = conexion.lookupRoomFacadeLocal();
    PtovtaFacadeLocal ptovtaFacadeLocal  = conexion.lookupPtovtaFacadeLocal();    
    UsuarioFacadeLocal usuarioFacadeLocal = conexion.lookupUsuarioFacadeLocal();
    TicketFacadeLocal ticketFacadeLocal  = conexion.lookupTicketFacadeLocal();    
   
    private Ticket ticket;
    private List<datos.incidente.Ticket> contactos ;   
    private List<datos.incidente.Ticket> puntos ;   
    private datos.seguridad.Usuario persona1 ;
    private datos.seguridad.Usuario persona2 ;
    private datos.seguridad.Usuario persona3 ;
    private datos.seguridad.Usuario persona4 ;
    // orden por responsable
    int[] contactoId = new int[5];
    Integer contactoId1 ;
    Integer contactoId2 ;
    Integer contactoId3 ;
    String varios ;
    Integer centroId ;
    Integer roomId ;
    Integer floorId ;
    String brand;
    String mailTo ;
    String mailCc ;
    String mailBcc ;
    String subject ;
    String centro ;
    String room ;
    String trabajo ;
    Date fecProg ;
    byte[] bytearray1 ;
    byte[] bytearray2 ;
    byte[] bytearray3 ;
    //Address[] cc = new Address[10];
    ArrayList email= new ArrayList();
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
    public EnviarMail() {
    }    
    
    public void sendmail(HttpServletRequest req, HttpServletResponse res, HttpSession ses) throws IOException {
        // SMTP info
        String host = "mail.grupokorussac.com";  
        String mailFrom = "operaciones@grupokorussac.com";
        String password = "operaciones00";
 
        // message info
        contactos =   ticketFacadeLocal.groupByContactoId();
        for (Ticket contacto : contactos) {            
            contactoId1= contacto.getPtoVtaptoVtaId().getContactoId1();
            contactoId2= contacto.getPtoVtaptoVtaId().getContactoId2();
            contactoId3= contacto.getPtoVtaptoVtaId().getContactoId3();
            // mas contactos
            varios=contacto.getPtoVtaptoVtaId().getVarios(); 
            for(int i = 0; i < varios.length()/3 ; i++){  
                contactoId[i]= Integer.parseInt(varios.substring(3*i, 3*(i+1)));
            }            
                ///// lee adjunto1
                byte[] adjunto1 =  contacto.getPtoVtaptoVtaId().getRoomroomId().getAdjunto1();
                if (adjunto1 != null ) {
                    ByteArrayInputStream bis1 = new ByteArrayInputStream(adjunto1);
                    ByteArrayOutputStream bao1 = new ByteArrayOutputStream();            
                    int read1;
                    while((read1 = bis1.read(adjunto1)) >= 0){
                       bao1.write(adjunto1, 0, read1);
                    }    
                    bao1.close(); 
                    bis1.close(); 
                    bytearray1 = bao1.toByteArray();
                }else{    
                    bytearray1 = null;
                }    
                ///// lee adjunto2
                byte[] adjunto2 =  contacto.getPtoVtaptoVtaId().getRoomroomId().getAdjunto2();
                if (adjunto2 != null ) {
                    ByteArrayInputStream bis2 = new ByteArrayInputStream(adjunto2);
                    ByteArrayOutputStream bao2 = new ByteArrayOutputStream();            
                    int read2;
                    while((read2 = bis2.read(adjunto2)) >= 0){
                       bao2.write(adjunto2, 0, read2);
                    }    
                    bao2.close(); 
                    bis2.close(); 
                    bytearray2 = bao2.toByteArray();
                }else{    
                    bytearray2 = null;
                }    
                ///// lee adjunto3
                byte[] adjunto3 =  contacto.getPtoVtaptoVtaId().getRoomroomId().getAdjunto3();
                if (adjunto3 != null ) {
                    ByteArrayInputStream bis3 = new ByteArrayInputStream(adjunto3);
                    ByteArrayOutputStream bao3 = new ByteArrayOutputStream();            
                    int read3;
                    while((read3 = bis3.read(adjunto3)) >= 0){
                       bao3.write(adjunto3, 0, read3);
                    }    
                    bao3.close(); 
                    bis3.close(); 
                    bytearray3 = bao3.toByteArray();
                }else{    
                    bytearray3 = null;
                }    
            /////////
            persona1 = usuarioFacadeLocal.findByUsuario(contactoId1);
            mailTo  = (persona1!=null ? persona1.getEmail(): null) ;
            persona2 = usuarioFacadeLocal.findByUsuario(contactoId2);            
            mailCc  = (persona2!=null ? persona2.getEmail(): null) ;
            persona3 = usuarioFacadeLocal.findByUsuario(contactoId3);            
            mailBcc = (persona3!=null ? persona3.getEmail(): null) ;  
            // mas destinatarios
            email.clear();// inicializa email
            for(int i = 0; i < varios.length()/3 ; i++){  
                persona4 = usuarioFacadeLocal.findByUsuario(contactoId[i]);
                if (persona4.getEmail() != null) {
                    email.add(persona4.getEmail());                    
                }
            }                        
            subject = "GRUPO KORUS S.A.C. - Permiso de ingreso";
            StringBuffer cuerpo = new StringBuffer("<p>Estimado(a) "+persona1.getNombres()+" "+persona1.getApellidoPaterno()+"</p>");       
            cuerpo.append("<p>Remito los permisos a gestionar para realizar los siguientes trabajos:</p>");
            // quiebre x room
            int quiebre=0; 
            int i=0; 
            for (Ticket punto : ticketFacadeLocal.puntosDeVenta(contactoId1)) {  //ordenado x room
                centro = punto.getPtoVtaptoVtaId().getCentrocentroId().getDescripcion();
                room = punto.getPtoVtaptoVtaId().getRoomroomId().getDescripcion();
                brand = punto.getPtoVtaptoVtaId().getFloorfloorId().getDescripcion();
                trabajo = punto.getTrabajo();  
                fecProg = punto.getFecprog();
                Calendar cal1 = Calendar.getInstance();
                cal1.setTime(fecProg);
                ///
                cuerpo.append("<p>"+ centro +" "+ room+" "+brand +"</p>");
                cuerpo.append("<li>Trabajo: "+ trabajo+"</li>" );
                //cuerpo.append("<li>Dia: " + String.format("%1$tA %1$td %1$tB" , cal)+"</li>" );
                //cuerpo.append("<li>Dia: " + sdf.format(fecProg));
                cuerpo.append("<li>Dia 1: " + sdf.format(cal1.getTime())+"</li>" );
                cal1.add(Calendar.DAY_OF_WEEK, 1);
                cuerpo.append("<li>Dia 2: " + isWorkingDay(cal1)+"</li>" );
                cal1.add(Calendar.DAY_OF_WEEK, 1);
                cuerpo.append("<li>Dia 3: " + isWorkingDay(cal1)+"</li>" );
                cuerpo.append("<li>Horario: antes de apertura y despues de cierre</li>");
            }
            cuerpo.append("<p></p>");
            cuerpo.append("<p>Solicito tu apoyo para la aprobacion de los mismos.</p>");
            cuerpo.append("<p>Adjunto el SCTR y la lista de personal autorizado.</p>");
            cuerpo.append("<p></p>");
            cuerpo.append("<img src='cid:image'>"); // firma
            cuerpo.append("<p>P.D. Las tildes y caracteres especiales se omiten para evitar fallas en el envio.</p>");
            
            
            //// envia mensaje
            try {
                sendEmailWithAttachments(host, mailFrom, password, mailTo, mailCc, mailBcc,
                    subject, cuerpo.toString());
                    for (Ticket punto : ticketFacadeLocal.puntosDeVenta(contactoId1)) {  
                        punto.setEstadoestadoId(new Estado(400)); // pendiente de autorizacion
                        //punto.setObservaciones("Permiso solicitado por email"); // pendiente de autorizacion
                        punto.setFecenv(new Date());
                        ticketFacadeLocal.edit(punto);
                    }          
                req.setAttribute("mensaje", "correos enviados satisfactoriamente" );
                res.sendRedirect("listaSolicitar.jsp");                
            } catch (Exception ex) {
                req.setAttribute("mensaje", "upsss !!! ... houston tenemos un problema  " + ex);
                ex.printStackTrace();
            }
       }     
    }

    public  void sendEmailWithAttachments(String host, final String userName, final String password, String toAddress, String ccAddress, String bccAddress,
        String subject, String texto) throws AddressException, MessagingException {
        String firma = tabdetFacadeLocal.findFilas("FIRMA").get(0).getValor();
        // sets SMTP server properties
        Properties properties = new Properties();
        properties.put("mail.transport.protocol", "smtp");        
        properties.put("mail.smtp.host", host);
        //properties.put("mail.smtp.port", "25"); // local        
        //properties.put("mail.smtp.port", "465");   // gmail
        //properties.put("mail.smtps.port", "587"); // jelastic
        properties.put("mail.smtp.port", "25"); // local        
        properties.put("mail.smtp.auth", "true");
        properties.put("mail.user", userName);
        properties.put("mail.password", password);

        // creates a new session with an authenticator
        Authenticator auth = new Authenticator() {
            public PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(userName, password);
            }
        };
        Session session = Session.getInstance(properties, auth);
 
        // creates a new e-mail message
        Message msg = new MimeMessage(session);
 
        msg.setFrom(new InternetAddress(userName));
        InternetAddress[] toAddresses = { new InternetAddress(toAddress) };
        msg.setRecipients(Message.RecipientType.TO, toAddresses);
        
        
        if (bccAddress != null ) {
            msg.addRecipient(Message.RecipientType.BCC, new InternetAddress(bccAddress));
        } else if (ccAddress != null) {
            msg.addRecipient(Message.RecipientType.CC, new InternetAddress(ccAddress));        
        }
        // mas destinatarios
        InternetAddress[] address = new InternetAddress[email.size()];
        for (int i = 0; i < email.size(); i++) {
            address[i] = new InternetAddress((String) email.get(i));
        }
        msg.addRecipients(Message.RecipientType.CC, address);        
        
        msg.setSubject(subject);
        msg.setSentDate(new Date()); 
        // first part  (el texto)
        MimeMultipart multipart = new MimeMultipart("related");
        BodyPart messageBodyPart = new MimeBodyPart();
        messageBodyPart.setContent(texto, "text/html");
        multipart.addBodyPart(messageBodyPart);        
        // second part (la firma) 
        messageBodyPart = new MimeBodyPart();
        DataSource fds = new FileDataSource(firma);
        messageBodyPart.setDataHandler(new DataHandler(fds));
        messageBodyPart.setHeader("Content-ID", "<image>");
        multipart.addBodyPart(messageBodyPart);        
        //// añade adjunto carta.pdf
        if (bytearray1 != null ) {
            MimeBodyPart attachPart1 = new MimeBodyPart(); 
            BufferedDataSource bds1 = new BufferedDataSource(bytearray1, "Carta.pdf"); 
            attachPart1.setDataHandler(new DataHandler(bds1)); 
            attachPart1.setFileName(bds1.getName()); 
            multipart.addBodyPart(attachPart1); 
        }        
        //añade adjunto lista.pdf
        if (bytearray2 != null ) {
            MimeBodyPart attachPart2 = new MimeBodyPart(); 
            BufferedDataSource bds2 = new BufferedDataSource(bytearray2, "Lista.pdf"); 
            attachPart2.setDataHandler(new DataHandler(bds2)); 
            attachPart2.setFileName(bds2.getName()); 
            multipart.addBodyPart(attachPart2); // 
        }        
        //añade adjunto SCTR.pdf
        if (bytearray3 != null ) {
            MimeBodyPart attachPart3 = new MimeBodyPart(); 
            BufferedDataSource bds3 = new BufferedDataSource(bytearray3, "SCTR.pdf"); 
            attachPart3.setDataHandler(new DataHandler(bds3)); 
            attachPart3.setFileName(bds3.getName()); 
            multipart.addBodyPart(attachPart3); // 
        }        
        // sets the multi-part as e-mail's content
        msg.setContent(multipart); 
        // sends the e-mail
        Transport.send(msg, msg.getAllRecipients()); 
    } 
    private String isWorkingDay(Calendar cal) {
        // set calendar time with given date
        int dayOfWeek = cal.get(Calendar.DAY_OF_WEEK);
        // check if it is Saturday(day=7) or Sunday(day=1)
        if ((dayOfWeek == 1)) {
                cal.add(Calendar.DAY_OF_WEEK, 1);
        }
        //return String.format("%1$tA %1$td %1$tB" , cal);
        return sdf.format(cal.getTime()) ;
    }    
}
