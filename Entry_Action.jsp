<%@page import="java.sql.PreparedStatement"%>
<%@page import="code.DB"%>
<%
    String username=request.getParameter("name");
    String mac=request.getParameter("mac");
    String reg=request.getParameter("reg");
    
    PreparedStatement query1=new DB().Con().prepareStatement("insert into students_details(username,reg,ip)values('"+username+"','"+reg+"','"+mac+"') ");
    query1.executeUpdate();
    out.println("<script type=\"text/javascript\">"); 			
    out.println("alert(\"Enrolled Successfully\")");
    out.println("</script>");

    RequestDispatcher rd=request.getRequestDispatcher("EnterDetails.jsp");   
    rd.include(request, response);



%>