<%@page import="java.util.Calendar"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="code.DB"%>
<%
    //Time and Date Coding
        String am_pm;
        java.text.DateFormat df = new java.text.SimpleDateFormat("dd MMM yyyy");
        Calendar cal = Calendar.getInstance();
        java.text.DateFormat tim = new java.text.SimpleDateFormat("hh:mm");
        Calendar cal2 = Calendar.getInstance();
        if(cal2.get(Calendar.AM_PM) == 0) 
            am_pm = "AM";
        else
            am_pm = "PM";
        String date=df.format(cal.getTime());
        String st =tim.format(cal2.getTime());
        String Time = st +" "+ am_pm;
        System.out.println("Date : "+date+"       Time :  "+Time);
    //End
        
    String sname=request.getParameter("sname");
    String sip=request.getParameter("sip");
    String sreg=request.getParameter("sreg");
    
    PreparedStatement query1=new DB().Con().prepareStatement
        ("insert into attendance(s_reg,s_name,s_ip,time,date)"
                + "values"
                + "('"+sname+"','"+sreg+"','"+sip+"','"+Time+"','"+date+"') ");
    query1.executeUpdate();
    
    out.println("<script type=\"text/javascript\">"); 			
    out.println("alert(\"Successfully Updated\")");
    out.println("</script>");

    RequestDispatcher rd=request.getRequestDispatcher("Attendance.jsp");   
    rd.include(request, response);



%>