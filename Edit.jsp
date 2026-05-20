<%@page import="code.DB"%>
<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>
<head>
<style>
    div#fh5co-main
    {
        background: url('images/back.jpg');
        background-size: 1100px;
    }
    aside#fh5co-aside
    {
        background: url('images/BG.jpg');
        background-size: 1234px;
    }
</style>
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
            var timerStart = Date.now();
        </script>
	</head>
	<body>
	<div id="fh5co-page">
		<a href="#" class="js-fh5co-nav-toggle fh5co-nav-toggle"><i></i></a>
		<aside id="fh5co-aside" role="complementary" class="border js-fullheight">

			<h1 id="fh5co-logo"><a href="index.jsp"><img src="images/Logo_1.png" alt="Free HTML5 Bootstrap Website Template" style="width: 129px;"></a></h1>
			<nav id="fh5co-main-menu" role="navigation">
				<ul>
					<li><a href="AdminHome.jsp">Staff Home</a></li>
					<li class="fh5co-active"><a href="ViewAllUsers.jsp">All Users</a></li>
                                        <li><a href="EnterDetails.jsp">Entry</a></li>
                                        <li><a href="GenerateQR.jsp" >Generate QR</a></li>
                                        <li><a href="Stud_Present.jsp">Attendance</a></li>
                                        <li><a href="index.jsp">Logout</a></li>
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
				<h2 class="fh5co-heading animate-box" data-animate-effect="fadeInLeft" style="color: crimson;">Update Students Details</h2>
				<div class="row animate-box" data-animate-effect="fadeInLeft">
                                    <form action="Edit_Action.jsp">
                                    <table align="center" style="
                                        text-align: center;
                                        color: black;
                                        width: 369px;
                                        line-height: 4;
                                        font-weight: bold;
                                        background: whitesmoke;
                                        border-radius: 11px;
                                    ">
                                        <%
                                            String sname=request.getParameter("username");
                                            String sip=request.getParameter("ip");
                                            String sreg=request.getParameter("reg");
                                            
                                        %>
                                        <input type="hidden" name="id" value="<%=request.getParameter("id")%>">
                                                <tr><td colspan="2" align="center">Your Attendance Details</td></tr>
                                                <tr>
                                                    <td>User Name</td>
                                                    <td><input tpye="text" name="sname" value="<%=sname%>" style="text-align: center;color: navy;text-transform: capitalize;"></td>
                                                </tr>
                                                <tr>
                                                    <td>Reg No.</td>
                                                    <td><input tpye="text" name="sreg" value="<%=sreg%>" readonly style="text-align: center;color: navy;text-transform: capitalize;"></td>
                                                </tr>
                                                <tr>
                                                    <td>Your IP</td>
                                                    <td><input tpye="text" name="sip" value="<%=sip%>" style="text-align: center;color: navy;text-transform: capitalize;"></td>
                                                </tr>
                                                <tr>
                                                    <td colspan="2" align="center"><input type="submit" class="btn btn-primary btn-md" value="Update"></td>
                                                </tr>
                                    </table>
                                    </form>
                                                <br><br><br><br><br><br><br><br><br><br><br>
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