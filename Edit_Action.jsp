<%@page import="java.util.Calendar"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="code.DB"%>
<%
    String id=request.getParameter("id");
    String sname=request.getParameter("sname");
    String sip=request.getParameter("sip");
    String sreg=request.getParameter("sreg");
    
    PreparedStatement query1=new DB().Con().prepareStatement
        ("update students_details set username='"+sname+"',reg='"+sreg+"',ip='"+sip+"' where id='"+id+"' ");
    query1.executeUpdate();
    
    out.println("<script type=\"text/javascript\">"); 			
    out.println("alert(\"Successfully Updated\")");
    out.println("</script>");

    RequestDispatcher rd=request.getRequestDispatcher("ViewAllUsers.jsp");   
    rd.include(request, response);



%>