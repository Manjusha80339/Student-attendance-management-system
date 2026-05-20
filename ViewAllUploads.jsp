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
					<li><a href="ViewAllUsers.jsp">All Users</a></li>
					<li><a href="Uploads.jsp">Upload Files</a></li>
                                        <li class="fh5co-active"><a href="ViewAllUploads.jsp">All Uploads</a></li>
                                        <li><a href="TopRanking.jsp" >Top Ranking</a></li>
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
				<h2 class="fh5co-heading animate-box" data-animate-effect="fadeInLeft" style="color: crimson;" align="center">View All Users Uploaded Files</h2>
				<div class="row animate-box" data-animate-effect="fadeInLeft">
                                    <table style="text-align: center;width: 936px;color: navy;font-weight: bold; line-height: unset;" border="1">
                                        <tr style="font-weight: bolder;font-size: larger;color: black;">
                                            <td>ID</td>
                                            <td>Category</td>
                                            <td>Product Name</td>
                                            <td>Quality</td>
                                            <td>Staff Rank</td>
                                            <td>File</td>
                                            <td>Date</td>
                                            <td>Time</td>
                                        </tr>
                                        <%
                                            PreparedStatement query1=new DB().Con().prepareStatement("select * from uploads");
                                            ResultSet rs=query1.executeQuery();
                                            while(rs.next())
                                            {
                                                %>
                                                    <tr>
                                                        <td><%=rs.getString("id")%></td>
                                                        <td><%=rs.getString("category")%></td>
                                                        <td><%=rs.getString("product_name")%></td>
                                                        <td><%=rs.getString("quantity")%></td>
                                                        <td><%=rs.getString("admin_rank")%></td>
                                                        <td><img src="Uploads/<%=rs.getString("file")%>"style="width: 62px;height: 40px;"></td>
                                                        <td><%=rs.getString("date")%></td>
                                                        <td><%=rs.getString("time")%></td>
                                                    </tr>
                                                <%
                                            }
                                        %>
                                    </table>	
                                        <br><br><br><br>
                                        <p align='center'>all product views based on the admin uploaded products</p>
                                        <br><br><br><br><br>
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