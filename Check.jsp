<%@page import="code.DB"%>
<%@page import="java.sql.*"%>
<%
    String name=request.getParameter("name");
    String pass=request.getParameter("pass");
    String mobile=request.getParameter("phone");
    String email=request.getParameter("email");
    String address=request.getParameter("address");
    String dob=request.getParameter("dob");

    PreparedStatement query1=new DB().Con().prepareStatement("insert into register(name,pass,mobile,email,address,dob)values('"+name+"','"+pass+"','"+mobile+"','"+email+"','"+address+"','"+dob+"') ");
    query1.executeUpdate();
    out.println("<script type=\"text/javascript\">"); 			
    out.println("alert(\"Register Successfully\")");
    out.println("</script>");

    RequestDispatcher rd=request.getRequestDispatcher("Register.jsp");   
    rd.include(request, response);
%>