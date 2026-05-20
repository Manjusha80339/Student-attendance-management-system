<%@page import="java.net.InetAddress"%>
<%@page import="pack.QRCode"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="code.DB"%>
<%@page import="java.sql.PreparedStatement"%>
<%
    String url=request.getParameter("url");
    QRCode js = new QRCode();
    String txt=url.replace("localhost", InetAddress.getLocalHost().getHostAddress());
    //Scanner ss=new Scanner(System.in);
    js.qr(txt,"E:\\attendance\\SRC\\web\\QR_Code\\One.png");
    
    out.println("<script type=\"text/javascript\">"); 			
    out.println("alert(\"QR Generated\")");
    out.println("</script>");
    RequestDispatcher rd=request.getRequestDispatcher("GenerateQR.jsp");
    rd.include(request, response);
    
%>