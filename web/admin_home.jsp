<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Fake User Identification on Social Networks</title>

        <!-- Bootstrap -->
        <link href="css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="css/font-awesome.min.css">
        <link rel="stylesheet" href="css/font-awesome.css">
        <link rel="stylesheet" href="css/animate.css">
        <link href="css/style.css" rel="stylesheet" />	
    </head>
    <body>
        <header>
            <nav class="navbar navbar-default navbar-fixed-top" role="navigation">
                <div class="navigation">
                    <div class="container">					
                        <div class="navbar-header">
                            <button type="button" class="navbar-toggle collapsed" data-toggle="collapse" data-target=".navbar-collapse.collapse">
                                <span class="sr-only">Toggle navigation</span>
                                <span class="icon-bar"></span>
                                <span class="icon-bar"></span>
                                <span class="icon-bar"></span>
                            </button>
                            <div class="navbar-brand">
                                <a href="index.html"><h1>TWITTER</h1></a>
                            </div>
                        </div>

                        <div class="navbar-collapse collapse">							
                            <div class="menu">
                                <ul class="nav nav-tabs" role="tablist">
                                    <li role="presentation"><a href="admin_home.jsp" class="active">Admin Home</a></li>
                                    <li role="presentation"><a href="user_de.jsp">User Details</a></li>
                                    <li role="presentation"><a href="view_user_tweets.jsp">User Tweet's</a></li>					
                                    <li role="presentation"><a href="classification.jsp">Classification</a></li>					
                                    <li role="presentation"><a href="fake_user.jsp">Fake User </a></li>					
                                    <li role="presentation"><a href="index.jsp">Logout</a></li>					
                                </ul>
                            </div>
                        </div>						
                    </div>
                </div>	
            </nav>			
        </header>

        <div id="home">
            <div class="slider">
                <div class="">
                    <div id="about-slider">
                        <div id="carousel-slider" class="carousel slide" data-ride="carousel">
                            <!-- Indicators -->
                            <ol class="carousel-indicators visible-xs">
                                <li data-target="#carousel-slider" data-slide-to="0" class="active"></li>
                                <li data-target="#carousel-slider" data-slide-to="1"></li>
                                <li data-target="#carousel-slider" data-slide-to="2"></li>
                            </ol>

                            <div class="carousel-inner">
                                <div class="item active">
                                    <center><h2 style="font-family: fantasy">Spammer Detection and Fake User Identification on Social Networks</h2></center><br>
                                    <img src="img/slide2.jpg" class="img-responsive" alt=""> 

                                </div>
                                <div class="item">
                                    <center><h2 style="font-family: fantasy">Spammer Detection and Fake User Identification on Social Networks</h2></center><br>
                                    <img src="img/slide1.jpg" class="img-responsive" alt=""> 
                                </div> 
                                <div class="item">
                                    <center><h2 style="font-family: fantasy">Spammer Detection and Fake User Identification on Social Networks</h2></center><br>
                                    <img src="img/slide3.jpg" class="img-responsive" alt=""> 
                                </div> 
                            </div>
                            <a class="left carousel-control hidden-xs" href="#carousel-slider" data-slide="prev">
                                <i class="fa fa-angle-left"></i> 
                            </a>

                            <a class=" right carousel-control hidden-xs"href="#carousel-slider" data-slide="next">
                                <i class="fa fa-angle-right"></i> 
                            </a>
                        </div> <!--/#carousel-slider-->
                    </div><!--/#about-slider-->
                </div>
            </div>
        </div>








        <div class="sub-footer">
            <div class="container">



            </div>				
        </div>


        <!-- jQuery (necessary for Bootstrap's JavaScript plugins) -->
        <script src="js/jquery.js"></script>	
        <!-- Include all compiled plugins (below), or include individual files as needed -->
        <script src="js/bootstrap.min.js"></script>
        <script src="js/wow.min.js"></script>
        <script src="js/jquery.easing.min.js"></script>	
        <script src="js/jquery.isotope.min.js"></script> 
        <script src="js/functions.js"></script>
    </body>
</html>