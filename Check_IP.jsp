<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>
<style>
    div#fh5co-main
    {
        background: url('images/white.jpg');
        background-size: 1100px;
    }
    aside#fh5co-aside
    {
        background: url('images/Blue.jpg');
        background-size: 1234px;
    }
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
        //alert(seconds);
            
            //document.getElementById("txtSearch").value = seconds;
            //window.location.replace("index.jsp?value="+seconds);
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
					<li><a href="index.jsp" style="color: yellow;font-weight: bold;">Home</a></li>
					<li><a href="Admin.jsp" style="color: yellow;font-weight: bold;">Staff</a></li>
					<li><a href="Register.jsp" style="color: yellow;font-weight: bold;">Register</a></li>
                                        <li><a href="User.jsp" style="color: yellow;font-weight: bold;">User</a></li>
                                        <li class="fh5co-active"><a href="Check_IP.jsp" style="color: yellow;font-weight: bold;">Check IP</a></li>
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
                                    
                                    <br><br><br><br><br>
                                    <table align="center" border="1" style="
                                    width: 358px;
                                    line-height: 4;
                                    background: gainsboro;
                                    color: navy;
                                    font-weight: bold;
                                    text-align: center;
                                    ">
                                        <tr><td colspan="2" align="center">Your Current IP ADDRESS</td></tr>
                                        <tr align="center"><td>IP </td><td><input type="text"  id="userip" style="text-align: center;width: 156px;height: 42px;" readonly></td></tr>
                                    </table>
                                    <br><br><br><br><br><br><br><br><br>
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
        <script>
/**
 * Get the user IP throught the webkitRTCPeerConnection
 * @param onNewIP {Function} listener function to expose the IP locally
 * @return undefined
 */
function getUserIP(onNewIP) 
{ //  onNewIp - your listener function for new IPs
    //compatibility for firefox and chrome
    var myPeerConnection = window.RTCPeerConnection || window.mozRTCPeerConnection || window.webkitRTCPeerConnection;
    var pc = new myPeerConnection({
        iceServers: []
    }),
    noop = function() {},
    localIPs = {},
    ipRegex = /([0-9]{1,3}(\.[0-9]{1,3}){3}|[a-f0-9]{1,4}(:[a-f0-9]{1,4}){7})/g,
    key;

    function iterateIP(ip) {
        if (!localIPs[ip]) onNewIP(ip);
        localIPs[ip] = true;
    }

     //create a bogus data channel
    pc.createDataChannel("");

    // create offer and set local description
    pc.createOffer().then(function(sdp) {
        sdp.sdp.split('\n').forEach(function(line) {
            if (line.indexOf('candidate') < 0) return;
            line.match(ipRegex).forEach(iterateIP);
        });
        
        pc.setLocalDescription(sdp, noop, noop);
    }).catch(function(reason) {
        // An error occurred, so handle the failure to connect
    });

    //listen for candidate events
    pc.onicecandidate = function(ice) 
	{
        if (!ice || !ice.candidate || !ice.candidate.candidate || !ice.candidate.candidate.match(ipRegex)) return;
        ice.candidate.candidate.match(ipRegex).forEach(iterateIP);
    };
}

// Usage

getUserIP(function(ip)
{
    document.getElementById("userip").value = ip;
    //alert("Got IP! :" + ip);
});
</script>

<input type="text" id="david">
        
        
	</body>
</html>

