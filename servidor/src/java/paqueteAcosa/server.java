package paqueteAcosa;

import javax.jws.WebService;
import javax.jws.WebMethod;

@WebService(serviceName = "server")
public class server {

    @WebMethod(operationName = "getFB")
    public String getFB() {
        return "https://www.facebook.com/ACOSAHN";
    }

    @WebMethod(operationName = "getTelegram")
    public String getTelegram() {
        return "https://telegram.me/ACOSAHONDURAS_bot";
    }

    @WebMethod(operationName = "getWhatsApp")
    public String getWhatsApp() {
        return "https://api.whatsapp.com/send?phone=50497461884&text=Hola!%20escribo%20de%20la%20Web%20ACOSA%20SPS,%20quiero%20informaci%C3%B3n%20de:%20pegue%20el%20nombre%20del%20art%C3%ADculo%20aqu%C3%AD:";
    }

    @WebMethod(operationName = "getInstagram")
    public String getInstagram() {
        return "https://www.instagram.com/acosahn/?hl=es";
    }

//    <!----------------------------------------------------------Articulos-------------------------------------------------------->
    @WebMethod(operationName = "getImagenArticulo1")
    public String getImagenArticulo1() {
        return "https://acosa.com.hn/guia-de-regalos-para-el-14-de-febrero-%F0%9F%92%9D/";
    }
    @WebMethod(operationName = "getInforArticulo1")
    public String getInforArticulo1() {
        return "Un regalo ideal para quienes llevan su mundo a todas partes. Perfectas para el trabajo, la universidad o para un viaje especial.";
    }

    @WebMethod(operationName = "getImagenArticulo2")
    public String getImagenArticulo2() {
        return "https://acosa.com.hn/que-impresora-necesito-cual-debo-comprar/";
    }
    @WebMethod(operationName = "getInforArticulo2")
    public String getInforArticulo2() {
        return "Elegir una impresora puede ser complicado con tantas opciones disponibles. Aquí te explicamos de manera sencilla qué tipo de impresora es ideal para ti según tus necesidades y uso.";
    }
    
    @WebMethod(operationName = "getImagenArticulo3")
    public String getImagenArticulo3() {
        return "https://acosa.com.hn/que-laptop-comprar-encuentra-la-mejor-opcion-segun-tus-necesidades/";
    }
    @WebMethod(operationName = "getInforArticulo3")
    public String getInforArticulo3() {
        return "Elegir una laptop puede parecer complicado con tantas opciones disponibles, pero no te preocupes, aquí te explicamos de manera sencilla.";
    }
    
    @WebMethod(operationName = "getImagenArticulo4")
    public String getImagenArticulo4() {
        return "https://acosa.com.hn/tipos-de-cuadernos-cual-elegir/";
    }
    @WebMethod(operationName = "getInforArticulo4")
    public String getInforArticulo4() {
        return "Elegir el cuaderno adecuado puede marcar la diferencia en tu organización y aprendizaje. Hay diferentes tipos según el uso que le darás, así que aquí te explicamos cuáles son los más comunes y cómo elegir el ideal para ti.";
    }
    
}
