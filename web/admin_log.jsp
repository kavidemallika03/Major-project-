<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="ActionPage.DBConnection" %>
<%

    String name = request.getParameter("name");
    String pass = request.getParameter("pass");
    System.out.println("User Name: " + name + "Password : " + pass);
//    Connection con = DBConnection.getConnection();
//    Statement st = con.createStatement();
//    ResultSet rs = st.executeQuery("select * from reg where name ='" + name + "' AND pass='" + pass + "'");
//    if (rs.next()) {
    if (name.equalsIgnoreCase("admin") && pass.equalsIgnoreCase("admin")) {
        response.sendRedirect("admin_home.jsp");
    } else {
        response.sendRedirect("admin.jsp");
    }

%>
