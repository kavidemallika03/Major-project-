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
                                    <li role="presentation"><a href="user_home.jsp" class="active">User Home</a></li>
                                    <li role="presentation"><a href="Profile.jsp">Profile</a></li>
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
                        <h2>TimeLine</h2>
                        <hr>					

                    </div>
                </div>
            </div>

            <div class="container">






                <div style="width:100%;" align="center" class="container">
                    <div style="float:left; width:40%; background-color: #fff; " >
                        <div style="background-color: #fff">
                            <h3 class="service3"></h3>

                            <font style="font-family: initial; color: #EA4C89"><strong><font size="5" style="color: #00abf0"><br>You might like</font></strong></font><br><br>

                            <%

                                int fid = 0;

                                Connection con2 = null;
                                Statement st2 = null;
                                ResultSet rs2 = null;

                                String sql = "select * from reg where email!='" + email + "'";
                                try {
                                    Class.forName("com.mysql.jdbc.Driver");
                                    con2 = DriverManager.getConnection("jdbc:mysql://localhost:3306/spammer", "root", "root");
                                    st2 = con2.createStatement();
                                    rs2 = st2.executeQuery(sql);
                                    while (rs2.next()) {
                                        fid = rs2.getInt("id");
                                        String fname = rs2.getString("name");
                                        String rid = id + "," + name + "," + Integer.toString(fid) + "," + fname;
                                        Connection con3 = null;
                                        Statement st3 = null;
                                        ResultSet rs3 = null;

                                        String sql3 = "select * from follow where uid='" + id + "' and fid='" + fid + "'";
                                        try//try2
                                        {
                                            Class.forName("com.mysql.jdbc.Driver");
                                            con3 = DriverManager.getConnection("jdbc:mysql://localhost:3306/spammer", "root", "root");;
                                            st3 = con3.createStatement();
                                            rs3 = st3.executeQuery(sql3);

                                            if (rs3.next()) {%>
                            <p><font style="font-family: cursive; font-size: 16px; color: blue"><%=fname%></p>
                            <img style="border-radius: 50%;" src="view2.jsp?id=<%=fid%>" width="120" height="120" ><br>
                            <font style="color: #843534" size="3"><strong><%=rs3.getString("status")%></strong></font>
                            <%} else {%>
                            <p><font style="font-family: cursive; font-size: 16px; color: green"><%=fname%></font></p>
                            <img style="border-radius: 50%;" src="view2.jsp?id=<%=fid%>" alt="" width="120" height="120" /> <br>
                            <a href="request.jsp?id=<%=rid%>"><font  style="color: blueviolet" size="3"><strong>Follow</strong></font></a>

                            <%}

                                        } //end try2
                                        catch (Exception e3) {
                                            System.out.println(e3);
                                        }

                                    }

                                } catch (Exception ex) {
                                    System.out.println(ex);
                                } finally {
                                    con2.close();
                                    st2.close();
                                }

                            %>
                            <br>
                        </div>
                        <br><br><br><br><br><br><br><br><br><br><br>
                    </div>
                    <div  style="float:left; width:60%; background-color: #fff; margin-left: 0px">
                        <center>
                            <div style="background-color:  #fff">
                                <font style="font-family: initial; color: #00abf0"><strong><font size="5"><br>Public Tweets</font></strong></font><br>
                                <table align="center" height="174">


                                    <%                                                //while(rs2.next()){
                                        //fid=rs2.getInt("fid");
                                        //fname=rs2.getString("fname");
                                        //System.out.println("friend id"+fid);
                                        Connection con1 = null;
                                        Statement st1 = null;
                                        ResultSet rs1 = null;
                                        String statusb = "Allow";
                                        String setting = "public";
                                        try {
                                            Class.forName("com.mysql.jdbc.Driver");
                                            con1 = DriverManager.getConnection("jdbc:mysql://localhost:3306/spammer", "root", "root");
                                            st1 = con1.createStatement();
                                            String sql3 = "SELECT * FROM tweet ORDER BY `tweet`.`tid` DESC";

                                            rs1 = st1.executeQuery(sql3);
                                            while (rs1.next()) {
                                                //rs.getString
                                    %>

                                    <tr>
                                        <td>
                                            &nbsp;<img style="border-radius: 50%;" src="view3.jsp?id=<%=rs1.getInt("uid")%>" alt="" width="50" height="50" />&nbsp;&nbsp; 
                                            <font style="color: #000; font-size: 16px"><strong><%=rs1.getString("username")%></strong><font>&nbsp;&nbsp; <font style="color: #c43c35; font-size: 16px">@<%=rs1.getString("username")%></font>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <strong>Message: </strong><p><textarea readonly="" style="width: 400px; height: 90px; border-color: white; color: black; font-size: 16px"><%=rs1.getString("msg")%></textarea></p>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td> 
                                            <img src="view4.jsp?id=<%=rs1.getInt("tid")%>" alt="" width="400" height="300" /><br><br>
                                        </td>
                                    </tr>

                                    <%
                                            }
                                        } catch (Exception e3) {
                                            System.out.println(e3);
                                        }

                                    %>
                                </table>
                                
                                <div class="btn_more"><a href="#"></a></div>
                            </div>
                        </center>
                    </div>
                </div>
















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