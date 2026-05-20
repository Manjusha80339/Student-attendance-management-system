<%@page import="code.DB"%>
<%@page import="java.sql.*"%>
<%
    String name=request.getParameter("name");
    String pass=request.getParameter("pass");
    PreparedStatement query1=new DB().Con().prepareStatement("select * from admin where name='"+name+"' and pass='"+pass+"' ");
    ResultSet rs=query1.executeQuery();
    if(rs.next())
    {
        out.println("<script type=\"text/javascript\">"); 			
        out.println("alert(\"Welcome "+name+"\")");
        out.println("</script>");

        RequestDispatcher rd=request.getRequestDispatcher("AdminHome.jsp");   
        rd.include(request, response);
    }
    else
    {
        out.println("<script type=\"text/javascript\">"); 			
        out.println("alert(\"Sorry Invalid Password\")");
        out.println("</script>");
        RequestDispatcher rd=request.getRequestDispatcher("Admin.jsp");   
        rd.include(request, response);
    }
%>