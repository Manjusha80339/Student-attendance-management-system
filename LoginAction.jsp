<%@page import="code.DB"%>
<%@page import="java.sql.*"%>
<%
    String name=request.getParameter("name");
    String pass=request.getParameter("pass");
    PreparedStatement query1=new DB().Con().prepareStatement("select * from register where name='"+name+"' and pass='"+pass+"' ");
    ResultSet rs=query1.executeQuery();
    if(rs.next())
    {
        out.println("<script type=\"text/javascript\">"); 			
        out.println("alert(\"Welcome "+name+"\")");
        out.println("</script>");
        session.setAttribute("email", rs.getString("email"));
        session.setAttribute("name", rs.getString("name"));
        session.setAttribute("pass", rs.getString("pass"));
        session.setAttribute("mobile", rs.getString("mobile"));
        session.setAttribute("address", rs.getString("address"));
        session.setAttribute("userid", rs.getString("id"));
        session.setAttribute("dob", rs.getString("dob"));
        RequestDispatcher rd=request.getRequestDispatcher("UserHome.jsp");   
        rd.include(request, response);
    }
    else
    {
        out.println("<script type=\"text/javascript\">"); 			
        out.println("alert(\"Sorry Invalid Password\")");
        out.println("</script>");

        RequestDispatcher rd=request.getRequestDispatcher("User.jsp");   
        rd.include(request, response);
    }
    
    
%>