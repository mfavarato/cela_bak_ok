/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package fw1war.general;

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
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.List;
import java.util.Properties;
import javax.activation.DataHandler;
import javax.activation.DataSource;
import javax.activation.FileDataSource;
 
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
 
public class EmailAttachmentSender {
    //Conexión
    private Conexion conexion = new Conexion();
    //Facades
    RoomFacadeLocal roomFacadeLocal = conexion.lookupRoomFacadeLocal();
    PtovtaFacadeLocal ptovtaFacadeLocal  = conexion.lookupPtovtaFacadeLocal();    
    UsuarioFacadeLocal usuarioFacadeLocal = conexion.lookupUsuarioFacadeLocal();
    TicketFacadeLocal ticketFacadeLocal  = conexion.lookupTicketFacadeLocal();    
   
    private List<datos.incidente.Ticket> contactos ;   
    private List<datos.incidente.Ticket> puntos ;   
    private datos.seguridad.Usuario persona ;
    private datos.seguridad.Usuario persona2 ;
    private datos.seguridad.Usuario persona3 ;
    // orden por responsable
    Integer contactoId1 ;
    Integer contactoId2 ;
    Integer contactoId3 ;
    Integer centroId ;
    Integer roomId ;
    Integer floorId ;
    String mailTo ;
    String mailCc ;
    String mailBcc ;
    String subject ;
    String centro ;
    String room ;
    String brand ;
    String trabajo ;
    Date fecProg ;
    byte[] bytearray ;
    byte[] bytearray1 ;
    byte[] bytearray2 ;
    byte[] bytearray3 ;
    
    private Ticket ticket;
    public static String nl = System.lineSeparator();
    
    public static String ciaName = Login.ciaName;
        
    public EmailAttachmentSender() {
    }
    
 
    public  void sendEmailWithAttachments(String host,
            final String userName, final String password, String toAddress, String ccAddress, String bccAddress,
            String subject, String texto, String[] attachFiles)
            throws AddressException, MessagingException {
        // sets SMTP server properties
        Properties properties = new Properties();
        properties.put("mail.smtp.host", host);
        properties.put("mail.smtp.auth", "true");
        properties.put("mail.smtp.starttls.enable", "true");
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
        
        msg.setSubject(subject);
        msg.setSentDate(new Date());
 
        // first part  (the html)
        MimeMultipart multipart = new MimeMultipart("related");
        BodyPart messageBodyPart = new MimeBodyPart();
        messageBodyPart.setContent(texto, "text/html");
        multipart.addBodyPart(messageBodyPart);
        // second part (the image) firma
        messageBodyPart = new MimeBodyPart();
        DataSource fds = new FileDataSource("d:/firma/jsandoval.gif");
        messageBodyPart.setDataHandler(new DataHandler(fds));
        messageBodyPart.setHeader("Content-ID", "<image>");
        multipart.addBodyPart(messageBodyPart);
        //// añade adjunto carta.pdf
        MimeBodyPart attachPart1 = new MimeBodyPart(); 
        BufferedDataSource bds1 = new BufferedDataSource(bytearray1, "Carta.pdf"); 
        attachPart1.setDataHandler(new DataHandler(bds1)); 
        attachPart1.setFileName(bds1.getName()); 
        multipart.addBodyPart(attachPart1); 
        //añade adjunto lista.pdf
        MimeBodyPart attachPart2 = new MimeBodyPart(); 
        BufferedDataSource bds2 = new BufferedDataSource(bytearray2, "Lista.pdf"); 
        attachPart2.setDataHandler(new DataHandler(bds2)); 
        attachPart2.setFileName(bds2.getName()); 
        multipart.addBodyPart(attachPart2); // 
        //añade adjunto SCTR.pdf
        MimeBodyPart attachPart3 = new MimeBodyPart(); 
        BufferedDataSource bds3 = new BufferedDataSource(bytearray3, "SCTR.pdf"); 
        attachPart3.setDataHandler(new DataHandler(bds3)); 
        attachPart3.setFileName(bds3.getName()); 
        multipart.addBodyPart(attachPart3); // 
        
        // sets the multi-part as e-mail's content
        msg.setContent(multipart); 
        // sends the e-mail
        Transport.send(msg, msg.getAllRecipients()); 
    }
 
    public void sendmail(HttpServletRequest req, HttpServletResponse res, HttpSession ses) throws IOException {
        // SMTP info
    try {
        String host     = "mail.grupokorussac.com";  
        String mailFrom = "operaciones@grupokorussac.com";
        String password = "operaciones00";
        contactos =   ticketFacadeLocal.groupByContactoId();
 
        // attachments
        String[] attachFiles = new String[3];
        attachFiles[0] = "d:/korus/CARTA COMPROMISO - RIPLEY.pdf";
        attachFiles[1] = "d:/korus/LISTA PERSONAL - KORUS.pdf";
        attachFiles[2] = "d:/korus/SCTR JULIO.pdf";
 
        // message info
        for (Ticket contacto : contactos) {            
            contactoId1= contacto.getPtoVtaptoVtaId().getContactoId1();
            contactoId2= contacto.getPtoVtaptoVtaId().getContactoId2();
            contactoId3= contacto.getPtoVtaptoVtaId().getContactoId3();
                ///// lee CARTA adjunto1 de la BD
                byte[] adjunto1 =  contacto.getPtoVtaptoVtaId().getRoomroomId().getAdjunto1();
                bytearray1 = toByteArray(adjunto1, false);
                byte[] adjunto2 =  contacto.getPtoVtaptoVtaId().getRoomroomId().getAdjunto2();
                bytearray2 = toByteArray(adjunto2, true);
                byte[] adjunto3 =  contacto.getPtoVtaptoVtaId().getRoomroomId().getAdjunto2();
                bytearray3 = toByteArray(adjunto3, true);
            /////////
            persona = usuarioFacadeLocal.findByUsuario(contactoId1);
            mailTo  = (persona!=null ? persona.getEmail(): null) ;
            persona2 = usuarioFacadeLocal.findByUsuario(contactoId2);            
            mailCc  = (persona2!=null ? persona2.getEmail(): null) ;
            persona3 = usuarioFacadeLocal.findByUsuario(contactoId3);            
            mailBcc = (persona3!=null ? persona3.getEmail(): null) ;  
            subject = "GRUPO KORUS S.A.C. - Permiso de ingreso";
            StringBuffer cuerpo = new StringBuffer("<p>Estimado(a) "+persona.getNombres()+" "+persona.getApellidoPaterno()+"</p>");       
            cuerpo.append("<p>Remito los permisos a gestionar para las siguientes fechas:</p>");
            // quiebre x room
            int quiebre=0; 
            int i=0; 
            for (Ticket punto : ticketFacadeLocal.puntosDeVenta(contactoId1)) {  //ordenado x room
                if (quiebre != punto.getPtoVtaptoVtaId().getRoomroomId().getRoomId() ) {
                    // Adjunta SCTR
                }
                centro = punto.getPtoVtaptoVtaId().getCentrocentroId().getDescripcion();
                room = punto.getPtoVtaptoVtaId().getRoomroomId().getDescripcion();
                brand = punto.getPtoVtaptoVtaId().getFloorfloorId().getDescripcion();
                trabajo = punto.getTrabajo();  
                fecProg = punto.getFecprog();
                Calendar cal = Calendar.getInstance();
                cal.setTime(fecProg);
                ///
                cuerpo.append("<p>Centro: "+ centro +" Room: "+ room+" Brand: "+brand +"</p>");
                cuerpo.append("<li>Trabajo: "+ trabajo+"</li>" );
                cuerpo.append("<li>Día: " + String.format("%1$tA %1$td %1$tB" , cal)+"</li>" );
                cuerpo.append("<li>Horario:  antes y después de apertura</li>");
            }
            cuerpo.append("<p></p>");
            cuerpo.append("<p>Solicito tu apoyo para la aprobación de los mismos</p>");
            cuerpo.append("<p>Quedo atenta a cualquier extensión</p>");
            cuerpo.append("<p></p>");
            cuerpo.append("<img src='cid:image'>"); // firma
            //// envia mensaje
            try {
                sendEmailWithAttachments(host, mailFrom, password, mailTo, mailCc, mailBcc,
                    subject, cuerpo.toString(), attachFiles);
                for (Ticket punto : ticketFacadeLocal.puntosDeVenta(contactoId1)) {  
                    punto.setEstadoestadoId(new Estado(400)); // pendiente de autorizacion
                    punto.setObservaciones("Permiso solicitado por email"); // pendiente de autorizacion
                    punto.setFecenv(new Date());
                    ticketFacadeLocal.edit(punto);
                }          
                req.setAttribute("mensaje", "correo enviados satisfactoriamente" );
                res.sendRedirect("listaSolicitar.jsp");
                
            } catch (Exception ex) {
                req.setAttribute("mensaje", "upsss !!! ... houston tenemos un problema." );
                ex.printStackTrace();
            }
       }     
    } catch (Exception ex) {
        req.setAttribute("mensaje", "Faltan archivos adjuntos... " );
        ex.printStackTrace();
    }
}
    public byte[] toByteArray(byte[] adjunto, boolean flag) throws IOException {
            if (flag) {
                ByteArrayInputStream bis = new ByteArrayInputStream(adjunto);
                ByteArrayOutputStream bao = new ByteArrayOutputStream();            
                int read;
                while((read = bis.read(adjunto)) >= 0){
                   bao.write(adjunto, 0, read);
                }    
                bao.close(); 
                bis.close(); 
                bytearray = bao.toByteArray(); 
            }else{
                bytearray = null; 
            }            
            return bytearray;
    }
}
