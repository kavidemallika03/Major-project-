<%@page import="ActionPage.DBConnection"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%
    Connection con1 = DBConnection.getConnection();
    Connection con2 = DBConnection.getConnection();
    Statement st1 = con1.createStatement();
    Statement st2 = con1.createStatement();
    Statement st3 = con1.createStatement();
    ResultSet rs = null;

    try {

        st1 = con1.createStatement();
        st3.executeUpdate("TRUNCATE TABLE trends");
        
        rs = st1.executeQuery("SELECT COUNT(uid) AS ss,msg FROM tweet GROUP BY msg ASC");
        while (rs.next()) {

            String trv = rs.getString("ss");
            String msg = rs.getString("msg");
            st2.executeUpdate("insert into trends (toptrends, msg)values('" + trv + "', '" + msg + "')");

        }
        response.sendRedirect("Trending2.jsp");
    } catch (Exception e3) {
        System.out.println(e3);
    }

%>