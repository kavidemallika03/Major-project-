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
        <style>
            input[type=text], select,input[type=password] {
                width: 25%;
                padding: 12px 20px;
                margin: 8px 0;
                color: black;
                display: inline-block;
                border: 1px solid #ccc;
                border-radius: 4px;
                box-sizing: border-box;
            }

            input[type=submit] {
                width: 300px;
                height: 50px;
                background-color: #000;
                color: white;
                padding: 14px 20px;
                margin: 8px 0;
                border: none;
                border-radius: 4px;
                cursor: pointer;
            }



            input[type=submit]:hover {
                background-color: #EA4C89;
            }


        </style>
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
                                    <li role="presentation"><a href="index.jsp" >Home</a></li>
                                    <li role="presentation"><a href="user.jsp" class="active">User Login</a></li>
                                    <li role="presentation"><a href="admin.jsp">Admin Login</a></li>						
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

        <section id="about">
            <div class="container">
                <div class="center">
                    <div class="col-md-6 col-md-offset-3">
                        <h2>USER LOGIN</h2>
                        <hr>					

                    </div>
                </div>
            </div>

            <div class="container">
                <div class="row">
                    <div class="col-sm-6 wow fadeInDown" data-wow-duration="1000ms" data-wow-delay="300ms">						
                        <img src="img/reg.jpg" style="height: 600px; width: 400px">
                    </div><!--/.col-sm-6-->

                    <div class="col-sm-6 wow fadeInDown" data-wow-duration="1000ms" data-wow-delay="600ms">
                        <div class="accordion">
                            <div class="panel-group" id="accordion1">
                                <div class="panel panel-default">
                                    <div class="panel-heading active">
                                        <h3 class="panel-title">
                                            <a class="accordion-toggle" data-toggle="collapse" data-parent="#accordion1" href="#collapseOne1">
                                                User Login
                                                <i class="fa fa-angle-right pull-right"></i>
                                            </a>
                                        </h3>
                                    </div>
                                    <div id="collapseOne1" class="panel-collapse collapse in">
                                        <div class="panel-body">
                                            <div class="media accordion-inner">

                                                <div class="media-body">

                                                    <div style="width:100%; margin:0 auto;">

                                                        <div style="width: 50%; float: left">
                                                            <form action="user_code.jsp" method="get">
                                                                <center>
                                                                    <table style="width:80%">
                                                                        <BR>
                                                                        <tr>
                                                                            <td><label style="color: black; font-size: 18px">Name:</label></td>
                                                                            <td><input type="text" id="fname" style="width: 300px; height: 36px" name="name" placeholder="User Name"><br></td> 
                                                                        </tr>
                                                                        <tr>
                                                                            <td><label style="color: black; font-size: 18px">Password:</label></td>
                                                                            <td><input type="password" style="width: 300px; height: 36px" id="fname" name="pass" placeholder="Password"><br></td> 
                                                                        </tr>
                                                                        <tr>
                                                                            <td></td>
                                                                            <td><input type="submit" value="Login"></td> 
                                                                        </tr>

                                                                    </table>
                                                                </center>

                                                            </form>

                                                            <br>
                                                            <BR><BR>

                                                        </div>

                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="panel panel-default">
                                    <div class="panel-heading">
                                        <h3 class="panel-title">
                                            <a class="accordion-toggle" data-toggle="collapse" data-parent="#accordion1" href="#collapseTwo1">
                                                USER REGISTER
                                                <i class="fa fa-angle-right pull-right"></i>
                                            </a>
                                        </h3>
                                    </div>
                                    <div id="collapseTwo1" class="panel-collapse collapse">
                                        <div class="panel-body">
                                            <div style="width:100%; margin:0 auto;">

                                                <div style="width: 50%; float: left">
                                                    <form method="post" action="Register" enctype="multipart/form-data">
                                                        <center>
                                                            <table style="width:80%">
                                                                <BR>

                                                                <tr>
                                                                    <td><label style="color: black; font-size: 18px">Name:</label></td>
                                                                    <td><input type="text" id="fname" style="width: 300px; height: 36px" name="name" required="" placeholder="User Name"><br></td> 
                                                                </tr>
                                                                <tr>
                                                                    <td><label style="color: black; font-size: 18px">Email:</label></td>
                                                                    <td><input type="text" id="fname" style="width: 300px; height: 36px" name="email" required="" placeholder="Email ID"><br></td> 
                                                                </tr>
                                                                <tr>
                                                                    <td><label style="color: black; font-size: 18px">Password:</label></td>
                                                                    <td><input type="password" style="width: 300px; height: 36px" id="fname" name="pass" required="" placeholder="Password"><br></td> 
                                                                </tr>
                                                                <tr>
                                                                    <td><label style="color: black; font-size: 18px">DOB:</label></td>
                                                                    <td><input type="text" id="fname" style="width: 300px; height: 36px" name="dob" required="" placeholder="Date of Birth"><br></td> 
                                                                </tr>
                                                                <tr>
                                                                    <td><label style="color: black; font-size: 18px">State:</label></td>
                                                                    <td><input type="text" id="fname" style="width: 300px; height: 36px" name="state" required="" placeholder="State"><br></td> 
                                                                </tr>
                                                                <tr>
                                                                    <td><label style="color: black; font-size: 18px">Country:</label></td>
                                                                    <td><input type="text" id="fname" style="width: 300px; height: 36px" name="country" required="" placeholder="Country"><br></td> 
                                                                </tr>
                                                                <tr>
                                                                    <td><label style="color: black; font-size: 18px">Select Images:</label></td>
                                                                    <td><input type="file" id="fname" style="width: 300px; height: 36px" name="photo" required="" ><br></td> 
                                                                </tr>
                                                                <tr>
                                                                    <td></td>
                                                                    <td><input type="submit" value="Register"></td> 
                                                                </tr>
                                                            </table>
                                                        </center>
                                                    </form>
                                                    <br>
                                                    <BR><BR>

                                                </div>

                                            </div>
                                        </div>
                                    </div>
                                </div>




                            </div><!--/#accordion1-->
                        </div>
                    </div>

                </div><!--/.row-->
            </div><!--/.container-->
        </section><!--/#about-->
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