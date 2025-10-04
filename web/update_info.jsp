<%@page import="java.security.SecureRandom"%>
<%@page import="java.util.Random"%>
<%@page import="java.sql.Statement"%>
<%@page import="ActionPage.DBConnection"%>
<%@page import="java.sql.Connection"%>
<%

    String userid = (String) session.getAttribute("sid");
    String dob = request.getParameter("dob");
    String state = request.getParameter("state");
    String country = request.getParameter("country");

    Connection con = DBConnection.getConnection();
    Statement st = con.createStatement();
    String sql = "update reg set dob='" + dob + "', state='" + state + "', country='" + country + "' where id='" + userid + "'";
    int in = st.executeUpdate(sql);
    if (in != 0) {
        response.sendRedirect("Profile.jsp?msg=sucess");
    } else {
        response.sendRedirect("Profile.jsp?msgg=Failed");
    }

%>
