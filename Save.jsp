<%@page import="java.sql.ResultSet"%>
<%@page import="code.DB"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.io.FileWriter"%>
<%@page import="java.io.File"%>
<%
    File f=new File("C:\\Attendance_Report\\");
    if(!f.exists())
    {
        f.mkdir();
    }
    File fi=new File("C:\\Attendance_Report\\Attendance.csv");
    if(!fi.exists())
    {
        fi.createNewFile();
    }
    
    FileWriter writer = new FileWriter("C:\\Attendance_Report\\Attendance.csv");
    if(!f.exists())
    {
        f.createNewFile();
    }
    //Header Attributes
    writer.append("S_No");
    writer.append(',');
    writer.append("Reg");
    writer.append(',');
    writer.append("Name");
    writer.append(',');
    writer.append("IP");
    writer.append(',');
    writer.append("Time");
    writer.append(',');
    writer.append("Date");
    writer.append(',');
    writer.append("Status");
    writer.append('\n');
    
    PreparedStatement query1=new DB().Con().prepareStatement("select * from attendance");
    ResultSet rs=query1.executeQuery();
    int i=0;
    while(rs.next())
    {
        i++;
        writer.append(i+"");
        writer.append(',');
        writer.append(rs.getString(2));
        writer.append(',');
        writer.append(rs.getString(3));
        writer.append(',');
        writer.append(rs.getString(4));
        writer.append(',');
        writer.append(rs.getString(5));
        writer.append(',');
        writer.append(rs.getString(6));
        writer.append(',');
        writer.append(rs.getString(7));
        writer.append('\n');
    }
    writer.flush();
    writer.close();
    
    out.println("<script type=\"text/javascript\">"); 			
    out.println("alert(\"Successfully Stored\")");
    out.println("</script>");

    RequestDispatcher rd=request.getRequestDispatcher("AdminHome.jsp");   
    rd.include(request, response);

%>