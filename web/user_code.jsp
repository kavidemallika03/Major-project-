<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="ActionPage.DBConnection" %>
<%    
    
    String name = request.getParameter("name");
    String pass = request.getParameter("pass");
    System.out.println("User Name: " + name + "Password : " + pass);
    Connection con = DBConnection.getConnection();
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("select * from reg where name ='" + name + "' AND pass='" + pass + "'");
    if (rs.next()) {
        session.setAttribute("sid", rs.getString("id"));
        
        response.sendRedirect("user_home.jsp");
    } else {
        response.sendRedirect("user.jsp");
    }
    
%>