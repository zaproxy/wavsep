<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" trimDirectiveWhitespaces="true"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.sectooladdict.database.ConnectionPoolManager" %>
<%@ page import="com.sectooladdict.encoders.HtmlEncoder" %>
<%
String username = request.getParameter("username");
String password = request.getParameter("password");
if (username != null || password != null) {
    // Every login attempt is answered with a 302 with an empty body: only the Location
    // header differs between a successful and a failed login. Database errors are
    // treated as failed logins, so no error details are ever shown.
    String target = "loginfailed";
    try (Connection conn = ConnectionPoolManager.getConnection()) {
        String SqlString =
            "SELECT username, password " +
            "FROM users " +
            "WHERE username='" + username + "'" +
            " AND password='" + password + "'";
        try (Statement stmt = conn.createStatement()) {
            ResultSet rs = stmt.executeQuery(SqlString);
            if (rs.next()) {
                session.setAttribute("case01LoggedInUser", rs.getString(1));
                target = "welcome";
            }
        }
    } catch (Exception e) {
        if (!(e instanceof java.sql.SQLSyntaxErrorException)) {
            System.out.println("Exception details: " + e);
        }
    }
    out.clear();
    response.setStatus(HttpServletResponse.SC_FOUND);
    response.setHeader("Location", request.getRequestURI() + "?page=" + target);
    return;
}
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Case 1 - Injection into string values in a login page that responds with 302 redirects</title>
</head>
<body>
<%
String pageName = request.getParameter("page");
Object loggedInUser = session.getAttribute("case01LoggedInUser");
if ("welcome".equals(pageName) && loggedInUser != null) {
    out.println("hello " + HtmlEncoder.htmlEncodeAngleBracketsAndQuotes(loggedInUser.toString()));
} else {
    if ("loginfailed".equals(pageName)) {
        out.println("login failed<br><br>");
    }
%>
    Login Page:<br><br>
    <form name="frmInput" id="frmInput" action="Case01-InjectionInLogin-String-LoginBypass-302Redirect.jsp" method="GET">
        <input type="text" name="username" id="username"><br>
        <input type="password" name="password" id="password"><br>
        <input type=submit value="submit">
    </form>
<%
}
%>
</body>
</html>
