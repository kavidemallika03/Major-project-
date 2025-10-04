<%@page import="ActionPage.DBConnection"%>
<%@page import="java.sql.*" %>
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
                                    <li role="presentation"><a href="user_home.jsp">User Home</a></li>
                                    <li role="presentation"><a href="Profile.jsp">Profile</a></li>
                                    <li role="presentation"><a href="Tweets.jsp">Compose Tweet</a></li>					
                                    <li role="presentation"><a href="Trending.jsp">Trending</a></li>					
                                    <li role="presentation"><a href="Following.jsp">Following</a></li>					
                                    <li role="presentation"><a href="Followers.jsp" class="active">Followers</a></li>					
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
                        <h2>FOLLOWERS</h2>
                        <hr>					

                    </div>
                </div>
            </div>
            <style>
                #customers {
                    font-family: "Trebuchet MS", Arial, Helvetica, sans-serif;
                    border-collapse: collapse;
                    width: 50%;
                }

                #customers td, #customers th {
                    border: 1px solid #ddd;
                    padding: 8px;
                }

                #customers tr:nth-child(even){background-color: #f2f2f2;}

                #customers tr:hover {background-color: #ddd;}

                #customers th {
                    padding-top: 12px;
                    padding-bottom: 12px;
                    text-align: left;
                    background-color: #000;
                    color: white;
                }
                th {
                    font-size: 16px;
                }
                td{
                    font-size: 16px;
                    color: #000
                }
            </style>
            <center>

                <table id="customers">
                    <tr>
                        <th>User ID</th>
                        <th>User Name</th>
                        <th>Photo</th>

                    </tr>
                    <tr>
                        <%
                            String id = (String) session.getAttribute("sid");
                            Connection con = DBConnection.getConnection();
                            Statement st = con.createStatement();
                            ResultSet rs = st.executeQuery("select * from follow where fid='" + id + "' and status='following'");
                            while (rs.next()) {

                        %>
                        <td><%=rs.getString("fid")%></td>
                        <td><%=rs.getString("fname")%></td>
                        <td><img src="view1.jsp?id=<%=rs.getString("uid")%>" width="100" height="100"></td>
                

                    </tr>
                    <%}%>
                </table>

            </center>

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