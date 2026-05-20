<%@page import="code.DB"%>
<%@page import="pack.IP_Mac"%>
<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>
<style>
/*    div#fh5co-main
    {
        background: url('images/back.jpg');
        background-size: 1100px;
    }
    aside#fh5co-aside
    {
        background: url('images/BG.jpg');
        background-size: 1234px;
    }*/
</style>
<html>
    <head>
	<meta charset="utf-8">
	<meta http-equiv="X-UA-Compatible" content="IE=edge">
	<title>Attendance Management System using QR Code</title>
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<meta name="description" content="Free HTML5 Website Template by FreeHTML5.co" />
	<meta name="keywords" content="free html5, free template, free bootstrap, free website template, html5, css3, mobile first, responsive" />
	<meta name="author" content="FreeHTML5.co" />
        <!-- Facebook and Twitter integration -->
	<meta property="og:title" content=""/>
	<meta property="og:image" content=""/>
	<meta property="og:url" content=""/>
	<meta property="og:site_name" content=""/>
	<meta property="og:description" content=""/>
	<link rel="shortcut icon" href="favicon.ico">
	<link href='https://fonts.googleapis.com/css?family=Roboto:400,300,600,400italic,700' rel='stylesheet' type='text/css'>
	<link href='https://fonts.googleapis.com/css?family=Montserrat:400,700' rel='stylesheet' type='text/css'>
	<!-- Animate.css -->
        <!-- Page Include For Page TIme Speed-->

        <link rel="stylesheet" href="css/animate.css">
	<!-- Icon moon Icon Fonts-->
	<link rel="stylesheet" href="css/icomoon.css">
	<!-- Bootstrap  -->
	<link rel="stylesheet" href="css/bootstrap.css">
	<!-- Owl Carousel -->
	<link rel="stylesheet" href="css/owl.carousel.min.css">
	<link rel="stylesheet" href="css/owl.theme.default.min.css">
	<!-- Theme style  -->
	<link rel="stylesheet" href="css/style.css">

	<!-- Modernizr JS -->
	<script src="js/modernizr-2.6.2.min.js"></script>
        <script type="text/javascript">
        var beforeload = (new Date()).getTime();
        function getPageLoadTime()
        {
            //calculate the current time in afterload
            var afterload = (new Date()).getTime();
            // now use the beforeload and afterload to calculate the seconds
            seconds = (afterload-beforeload) / 1000;
            // Place the seconds in the innerHTML to show the results
            $("#load_time").text('Page load time ::  ' + seconds + ' sec(s).');
            //document.write("<input type=text value=dd name=hai>");
        }
        window.onload = getPageLoadTime;
        </script>
	</head>
	<body>
	<div id="fh5co-page">
		<a href="#" class="js-fh5co-nav-toggle fh5co-nav-toggle"><i></i></a>
		<aside id="fh5co-aside" role="complementary" class="border js-fullheight">
			<h1 id="fh5co-logo"><a href="index.jsp"><img src="images/Logo_1.png" alt="Free HTML5 Bootstrap Website Template" style="width: 129px;"></a></h1>
			<nav id="fh5co-main-menu" role="navigation">
				<ul>
                                    <li><a href="IP.jsp">IP</a></li>
                                   <li class="fh5co-active"><a href="Attendance.jsp" >Attendance</a></li>
                                    <li><a href="#" >Logout</a></li>
				</ul>
			</nav>
			<div class="fh5co-footer">
				<ul>
					<li><a href="#"><i class="icon-facebook"></i></a></li>
					<li><a href="#"><i class="icon-twitter"></i></a></li>
					<li><a href="#"><i class="icon-instagram"></i></a></li>
					<li><a href="#"><i class="icon-linkedin"></i></a></li>
				</ul>
			</div>

		</aside>

		<div id="fh5co-main">
                    
			<div class="fh5co-narrow-content">
				<h2 class="fh5co-heading animate-box" data-animate-effect="fadeInLeft" style="color: brown;">Attendance Management System using QR Code</h2>
				<div class="row animate-box" data-animate-effect="fadeInLeft">                                    
                                    <form action="Give_Action.jsp">
                                    <table align="center" style="
                                        text-align: center;
                                        color: navy;
                                        width: 369px;
                                        line-height: 4;
                                        font-weight: bold;
                                        background: bisque;
                                        border-radius: 11px;
                                    ">
                                        <%
                                            //alg part
                                            String currentIp=request.getParameter("c_ip");
                                            System.out.println("Current IP   "+currentIp);
                                            PreparedStatement query1=new DB().Con().prepareStatement("select * from students_details");
                                            ResultSet rs=query1.executeQuery();
                                            String sname="",sreg="",ip="";
                                            int flag=0;
                                            while(rs.next())
                                            {
                                                if(currentIp.equalsIgnoreCase(rs.getString("ip")))
                                                {
                                                    flag++;
                                                    sname=rs.getString("username");
                                                    sreg=rs.getString("reg");
                                                    ip=rs.getString("ip");
                                                }
                                            }
                                            System.out.println("DB IP   "+ip);
                                            if(flag!=0) 
                                            {
                                                %>
                                                <tr><td colspan="2" align="center">Your Attendance Details</td></tr>
                                                <tr>
                                                    <td>User Name</td>
                                                    <td><input tpye="text" name="sname" value="<%=sname%>" readonly style="text-align: center;color: crimson;text-transform: capitalize;"></td>
                                                </tr>
                                                <tr>
                                                    <td>Reg No.</td>
                                                    <td><input tpye="text" name="sreg" value="<%=sreg%>" readonly style="text-align: center;color: crimson;text-transform: capitalize;"></td>
                                                </tr>
                                                <tr>
                                                    <td>Your IP</td>
                                                    <td><input tpye="text" name="sip" value="<%=ip%>" readonly style="text-align: center;color: crimson;text-transform: capitalize;"></td>
                                                </tr>
                                                <tr>
                                                    <td colspan="2" align="center"><input type="submit" class="btn btn-primary btn-md" value="Put Attendance"></td>
                                                </tr>
                                            <%
                                            }
                                            else
                                            {
                                                %>
                                                <tr><td colspan="2" align="center">Sorry Your IP Not Configure for Attendance</td></tr>
                                                <%
                                            }
                                            %>
                                              </table>  
                                              </form>
                                        </div>
					<div class="clearfix visible-md-block"></div>
				</div>
			</div>
                </div>
	</div>
	<!-- jQuery -->
	<script src="js/jquery.min.js"></script>
	<!-- jQuery Easing -->
	<script src="js/jquery.easing.1.3.js"></script>
	<!-- Bootstrap -->
	<script src="js/bootstrap.min.js"></script>
	<!-- Carousel -->
	<script src="js/owl.carousel.min.js"></script>
	<!-- Stellar -->
	<script src="js/jquery.stellar.min.js"></script>
	<!-- Waypoints -->
	<script src="js/jquery.waypoints.min.js"></script>
	<!-- Counters -->
	<script src="js/jquery.countTo.js"></script>
	<!-- MAIN JS -->
	<script src="js/main.js"></script>
	</body>
</html>

