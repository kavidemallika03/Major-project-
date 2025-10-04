<%@page import="java.security.SecureRandom"%>
<%@page import="java.util.Random"%>
<%@page import="java.sql.Statement"%>
<%@page import="ActionPage.DBConnection"%>
<%@page import="java.sql.Connection"%>
<%

    String userid = request.getParameter("id");


    Connection con = DBConnection.getConnection();
    Statement st = con.createStatement();
    String sql = "update reg set status1='Revoke Access' where id='" + userid + "'";
    int in = st.executeUpdate(sql);
    if (in != 0) {
        response.sendRedirect("fake_user.jsp?msg=Account_Blocked_Sucess");
    } else {
        response.sendRedirect("fake_user.jsp?msgg=Failed");
    }

%>
