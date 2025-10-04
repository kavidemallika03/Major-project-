<%@page import="ActionPage.DBConnection"%>
<%@page import="java.sql.*" %>
<%
    String id = (String) session.getAttribute("sid");
    Connection con = DBConnection.getConnection();
    Statement st = con.createStatement();
    String name = null, email = null, dob = null, state = null, country = null;
    ResultSet rs = st.executeQuery("select * from reg where id='" + id + "'");
    while (rs.next()) {
        name = rs.getString("name");
        email = rs.getString("email");
        dob = rs.getString("dob");
        state = rs.getString("state");
        country = rs.getString("country");
    }
%>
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
                                    <li role="presentation"><a href="user_home.jsp">User Home</a></li>
                                    <li role="presentation"><a href="Profile.jsp" class="active">Profile</a></li>
                                    <li role="presentation"><a href="Tweets.jsp">Compose Tweet</a></li>					
                                    <li role="presentation"><a href="Trending.jsp">Trending</a></li>					
                                    <li role="presentation"><a href="Following.jsp">Following</a></li>					
                                    <li role="presentation"><a href="Followers.jsp">Followers</a></li>					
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

        <section id="about">
            <div class="container">
                <div class="center">
                    <div class="col-md-6 col-md-offset-3">
                        <h2>MY PROFILE</h2>
                        <hr>					

                    </div>
                </div>
            </div>

            <div class="container">
                <div class="row">
                    <div class="col-sm-6 wow fadeInDown" data-wow-duration="1000ms" data-wow-delay="300ms">						
                        <img src="view2.jsp?id=<%=id%>" style="height: 400px; width: 400px">
                    </div><!--/.col-sm-6-->

                    <div class="col-sm-6 wow fadeInDown" data-wow-duration="1000ms" data-wow-delay="600ms">
                        <div class="accordion">
                            <div class="panel-group" id="accordion1">
                                <div class="panel panel-default">
                                    <div class="panel-heading active">
                                        <h3 class="panel-title">
                                            <a class="accordion-toggle" data-toggle="collapse" data-parent="#accordion1" href="#collapseOne1">
                                                Profile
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
                                                            <form action="update_info.jsp" method="get">
                                                                <center>
                                                                    <table style="width:80%">
                                                                        <BR>

                                                                        <tr>
                                                                            <td><label style="color: black; font-size: 18px">User ID:</label></td>
                                                                            <td><input type="text" id="fname" style="width: 300px; height: 36px" name="id" value="<%=id%>" required="" readonly=""><br></td> 
                                                                        </tr>
                                                                        <tr>
                                                                            <td><label style="color: black; font-size: 18px">Name:</label></td>
                                                                            <td><input type="text" id="fname" style="width: 300px; height: 36px" name="name" required="" value="<%=name%>" placeholder="User Name" readonly=""><br></td> 
                                                                        </tr>
                                                                        <tr>
                                                                            <td><label style="color: black; font-size: 18px">Email:</label></td>
                                                                            <td><input type="text" id="fname" style="width: 300px; height: 36px" name="email" required="" value="<%=email%>" placeholder="Email ID" readonly=""><br></td> 
                                                                        </tr>
                                                                        <tr>
                                                                            <td><label style="color: black; font-size: 18px">DOB:</label></td>
                                                                            <td><input type="text" id="fname" style="width: 300px; height: 36px" name="dob" required="" value="<%=dob%>" placeholder="Date of Birth"><br></td> 
                                                                        </tr>
                                                                        <tr>
                                                                            <td><label style="color: black; font-size: 18px">State:</label></td>
                                                                            <td><input type="text" id="fname" style="width: 300px; height: 36px" name="state" required="" value="<%=state%>" placeholder="State"><br></td> 
                                                                        </tr>
                                                                        <tr>
                                                                            <td><label style="color: black; font-size: 18px">Country:</label></td>
                                                                            <td><input type="text" id="fname" style="width: 300px; height: 36px" name="country" required="" value="<%=country%>" placeholder="Country"><br></td> 
                                                                        </tr>
                                                                        <tr>
                                                                            <td></td>
                                                                            <td><input type="submit" value="Update"></td> 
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