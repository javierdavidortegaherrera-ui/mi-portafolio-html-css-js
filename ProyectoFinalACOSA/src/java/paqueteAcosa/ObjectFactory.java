
package paqueteAcosa;

import javax.xml.bind.JAXBElement;
import javax.xml.bind.annotation.XmlElementDecl;
import javax.xml.bind.annotation.XmlRegistry;
import javax.xml.namespace.QName;


/**
 * This object contains factory methods for each 
 * Java content interface and Java element interface 
 * generated in the paqueteAcosa package. 
 * <p>An ObjectFactory allows you to programatically 
 * construct new instances of the Java representation 
 * for XML content. The Java representation of XML 
 * content can consist of schema derived interfaces 
 * and classes representing the binding of schema 
 * type definitions, element declarations and model 
 * groups.  Factory methods for each of these are 
 * provided in this class.
 * 
 */
@XmlRegistry
public class ObjectFactory {

    private final static QName _GetFB_QNAME = new QName("http://paqueteAcosa/", "getFB");
    private final static QName _GetFBResponse_QNAME = new QName("http://paqueteAcosa/", "getFBResponse");
    private final static QName _GetImagenArticulo1_QNAME = new QName("http://paqueteAcosa/", "getImagenArticulo1");
    private final static QName _GetImagenArticulo1Response_QNAME = new QName("http://paqueteAcosa/", "getImagenArticulo1Response");
    private final static QName _GetImagenArticulo2_QNAME = new QName("http://paqueteAcosa/", "getImagenArticulo2");
    private final static QName _GetImagenArticulo2Response_QNAME = new QName("http://paqueteAcosa/", "getImagenArticulo2Response");
    private final static QName _GetImagenArticulo3_QNAME = new QName("http://paqueteAcosa/", "getImagenArticulo3");
    private final static QName _GetImagenArticulo3Response_QNAME = new QName("http://paqueteAcosa/", "getImagenArticulo3Response");
    private final static QName _GetImagenArticulo4_QNAME = new QName("http://paqueteAcosa/", "getImagenArticulo4");
    private final static QName _GetImagenArticulo4Response_QNAME = new QName("http://paqueteAcosa/", "getImagenArticulo4Response");
    private final static QName _GetInstagram_QNAME = new QName("http://paqueteAcosa/", "getInstagram");
    private final static QName _GetInstagramResponse_QNAME = new QName("http://paqueteAcosa/", "getInstagramResponse");
    private final static QName _GetTelegram_QNAME = new QName("http://paqueteAcosa/", "getTelegram");
    private final static QName _GetTelegramResponse_QNAME = new QName("http://paqueteAcosa/", "getTelegramResponse");
    private final static QName _GetWhatsApp_QNAME = new QName("http://paqueteAcosa/", "getWhatsApp");
    private final static QName _GetWhatsAppResponse_QNAME = new QName("http://paqueteAcosa/", "getWhatsAppResponse");

    /**
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: paqueteAcosa
     * 
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link GetFB }
     * 
     */
    public GetFB createGetFB() {
        return new GetFB();
    }

    /**
     * Create an instance of {@link GetFBResponse }
     * 
     */
    public GetFBResponse createGetFBResponse() {
        return new GetFBResponse();
    }

    /**
     * Create an instance of {@link GetImagenArticulo1 }
     * 
     */
    public GetImagenArticulo1 createGetImagenArticulo1() {
        return new GetImagenArticulo1();
    }

    /**
     * Create an instance of {@link GetImagenArticulo1Response }
     * 
     */
    public GetImagenArticulo1Response createGetImagenArticulo1Response() {
        return new GetImagenArticulo1Response();
    }

    /**
     * Create an instance of {@link GetImagenArticulo2 }
     * 
     */
    public GetImagenArticulo2 createGetImagenArticulo2() {
        return new GetImagenArticulo2();
    }

    /**
     * Create an instance of {@link GetImagenArticulo2Response }
     * 
     */
    public GetImagenArticulo2Response createGetImagenArticulo2Response() {
        return new GetImagenArticulo2Response();
    }

    /**
     * Create an instance of {@link GetImagenArticulo3 }
     * 
     */
    public GetImagenArticulo3 createGetImagenArticulo3() {
        return new GetImagenArticulo3();
    }

    /**
     * Create an instance of {@link GetImagenArticulo3Response }
     * 
     */
    public GetImagenArticulo3Response createGetImagenArticulo3Response() {
        return new GetImagenArticulo3Response();
    }

    /**
     * Create an instance of {@link GetImagenArticulo4 }
     * 
     */
    public GetImagenArticulo4 createGetImagenArticulo4() {
        return new GetImagenArticulo4();
    }

    /**
     * Create an instance of {@link GetImagenArticulo4Response }
     * 
     */
    public GetImagenArticulo4Response createGetImagenArticulo4Response() {
        return new GetImagenArticulo4Response();
    }

    /**
     * Create an instance of {@link GetInstagram }
     * 
     */
    public GetInstagram createGetInstagram() {
        return new GetInstagram();
    }

    /**
     * Create an instance of {@link GetInstagramResponse }
     * 
     */
    public GetInstagramResponse createGetInstagramResponse() {
        return new GetInstagramResponse();
    }

    /**
     * Create an instance of {@link GetTelegram }
     * 
     */
    public GetTelegram createGetTelegram() {
        return new GetTelegram();
    }

    /**
     * Create an instance of {@link GetTelegramResponse }
     * 
     */
    public GetTelegramResponse createGetTelegramResponse() {
        return new GetTelegramResponse();
    }

    /**
     * Create an instance of {@link GetWhatsApp }
     * 
     */
    public GetWhatsApp createGetWhatsApp() {
        return new GetWhatsApp();
    }

    /**
     * Create an instance of {@link GetWhatsAppResponse }
     * 
     */
    public GetWhatsAppResponse createGetWhatsAppResponse() {
        return new GetWhatsAppResponse();
    }

    /**
     * Create an instance of {@link JAXBElement }{@code <}{@link GetFB }{@code >}}
     * 
     */
    @XmlElementDecl(namespace = "http://paqueteAcosa/", name = "getFB")
    public JAXBElement<GetFB> createGetFB(GetFB value) {
        return new JAXBElement<GetFB>(_GetFB_QNAME, GetFB.class, null, value);
    }

    /**
     * Create an instance of {@link JAXBElement }{@code <}{@link GetFBResponse }{@code >}}
     * 
     */
    @XmlElementDecl(namespace = "http://paqueteAcosa/", name = "getFBResponse")
    public JAXBElement<GetFBResponse> createGetFBResponse(GetFBResponse value) {
        return new JAXBElement<GetFBResponse>(_GetFBResponse_QNAME, GetFBResponse.class, null, value);
    }

    /**
     * Create an instance of {@link JAXBElement }{@code <}{@link GetImagenArticulo1 }{@code >}}
     * 
     */
    @XmlElementDecl(namespace = "http://paqueteAcosa/", name = "getImagenArticulo1")
    public JAXBElement<GetImagenArticulo1> createGetImagenArticulo1(GetImagenArticulo1 value) {
        return new JAXBElement<GetImagenArticulo1>(_GetImagenArticulo1_QNAME, GetImagenArticulo1 .class, null, value);
    }

    /**
     * Create an instance of {@link JAXBElement }{@code <}{@link GetImagenArticulo1Response }{@code >}}
     * 
     */
    @XmlElementDecl(namespace = "http://paqueteAcosa/", name = "getImagenArticulo1Response")
    public JAXBElement<GetImagenArticulo1Response> createGetImagenArticulo1Response(GetImagenArticulo1Response value) {
        return new JAXBElement<GetImagenArticulo1Response>(_GetImagenArticulo1Response_QNAME, GetImagenArticulo1Response.class, null, value);
    }

    /**
     * Create an instance of {@link JAXBElement }{@code <}{@link GetImagenArticulo2 }{@code >}}
     * 
     */
    @XmlElementDecl(namespace = "http://paqueteAcosa/", name = "getImagenArticulo2")
    public JAXBElement<GetImagenArticulo2> createGetImagenArticulo2(GetImagenArticulo2 value) {
        return new JAXBElement<GetImagenArticulo2>(_GetImagenArticulo2_QNAME, GetImagenArticulo2 .class, null, value);
    }

    /**
     * Create an instance of {@link JAXBElement }{@code <}{@link GetImagenArticulo2Response }{@code >}}
     * 
     */
    @XmlElementDecl(namespace = "http://paqueteAcosa/", name = "getImagenArticulo2Response")
    public JAXBElement<GetImagenArticulo2Response> createGetImagenArticulo2Response(GetImagenArticulo2Response value) {
        return new JAXBElement<GetImagenArticulo2Response>(_GetImagenArticulo2Response_QNAME, GetImagenArticulo2Response.class, null, value);
    }

    /**
     * Create an instance of {@link JAXBElement }{@code <}{@link GetImagenArticulo3 }{@code >}}
     * 
     */
    @XmlElementDecl(namespace = "http://paqueteAcosa/", name = "getImagenArticulo3")
    public JAXBElement<GetImagenArticulo3> createGetImagenArticulo3(GetImagenArticulo3 value) {
        return new JAXBElement<GetImagenArticulo3>(_GetImagenArticulo3_QNAME, GetImagenArticulo3 .class, null, value);
    }

    /**
     * Create an instance of {@link JAXBElement }{@code <}{@link GetImagenArticulo3Response }{@code >}}
     * 
     */
    @XmlElementDecl(namespace = "http://paqueteAcosa/", name = "getImagenArticulo3Response")
    public JAXBElement<GetImagenArticulo3Response> createGetImagenArticulo3Response(GetImagenArticulo3Response value) {
        return new JAXBElement<GetImagenArticulo3Response>(_GetImagenArticulo3Response_QNAME, GetImagenArticulo3Response.class, null, value);
    }

    /**
     * Create an instance of {@link JAXBElement }{@code <}{@link GetImagenArticulo4 }{@code >}}
     * 
     */
    @XmlElementDecl(namespace = "http://paqueteAcosa/", name = "getImagenArticulo4")
    public JAXBElement<GetImagenArticulo4> createGetImagenArticulo4(GetImagenArticulo4 value) {
        return new JAXBElement<GetImagenArticulo4>(_GetImagenArticulo4_QNAME, GetImagenArticulo4 .class, null, value);
    }

    /**
     * Create an instance of {@link JAXBElement }{@code <}{@link GetImagenArticulo4Response }{@code >}}
     * 
     */
    @XmlElementDecl(namespace = "http://paqueteAcosa/", name = "getImagenArticulo4Response")
    public JAXBElement<GetImagenArticulo4Response> createGetImagenArticulo4Response(GetImagenArticulo4Response value) {
        return new JAXBElement<GetImagenArticulo4Response>(_GetImagenArticulo4Response_QNAME, GetImagenArticulo4Response.class, null, value);
    }

    /**
     * Create an instance of {@link JAXBElement }{@code <}{@link GetInstagram }{@code >}}
     * 
     */
    @XmlElementDecl(namespace = "http://paqueteAcosa/", name = "getInstagram")
    public JAXBElement<GetInstagram> createGetInstagram(GetInstagram value) {
        return new JAXBElement<GetInstagram>(_GetInstagram_QNAME, GetInstagram.class, null, value);
    }

    /**
     * Create an instance of {@link JAXBElement }{@code <}{@link GetInstagramResponse }{@code >}}
     * 
     */
    @XmlElementDecl(namespace = "http://paqueteAcosa/", name = "getInstagramResponse")
    public JAXBElement<GetInstagramResponse> createGetInstagramResponse(GetInstagramResponse value) {
        return new JAXBElement<GetInstagramResponse>(_GetInstagramResponse_QNAME, GetInstagramResponse.class, null, value);
    }

    /**
     * Create an instance of {@link JAXBElement }{@code <}{@link GetTelegram }{@code >}}
     * 
     */
    @XmlElementDecl(namespace = "http://paqueteAcosa/", name = "getTelegram")
    public JAXBElement<GetTelegram> createGetTelegram(GetTelegram value) {
        return new JAXBElement<GetTelegram>(_GetTelegram_QNAME, GetTelegram.class, null, value);
    }

    /**
     * Create an instance of {@link JAXBElement }{@code <}{@link GetTelegramResponse }{@code >}}
     * 
     */
    @XmlElementDecl(namespace = "http://paqueteAcosa/", name = "getTelegramResponse")
    public JAXBElement<GetTelegramResponse> createGetTelegramResponse(GetTelegramResponse value) {
        return new JAXBElement<GetTelegramResponse>(_GetTelegramResponse_QNAME, GetTelegramResponse.class, null, value);
    }

    /**
     * Create an instance of {@link JAXBElement }{@code <}{@link GetWhatsApp }{@code >}}
     * 
     */
    @XmlElementDecl(namespace = "http://paqueteAcosa/", name = "getWhatsApp")
    public JAXBElement<GetWhatsApp> createGetWhatsApp(GetWhatsApp value) {
        return new JAXBElement<GetWhatsApp>(_GetWhatsApp_QNAME, GetWhatsApp.class, null, value);
    }

    /**
     * Create an instance of {@link JAXBElement }{@code <}{@link GetWhatsAppResponse }{@code >}}
     * 
     */
    @XmlElementDecl(namespace = "http://paqueteAcosa/", name = "getWhatsAppResponse")
    public JAXBElement<GetWhatsAppResponse> createGetWhatsAppResponse(GetWhatsAppResponse value) {
        return new JAXBElement<GetWhatsAppResponse>(_GetWhatsAppResponse_QNAME, GetWhatsAppResponse.class, null, value);
    }

}
