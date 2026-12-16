<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" trimDirectiveWhitespaces="true"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.regex.Pattern" %>
<%@ page import="com.sectooladdict.database.ConnectionPoolManager" %>
<%!
    // A naive "WAF" rule that only blocks values containing the OR keyword.
    private static final Pattern WAF_RULE = Pattern.compile("(?i)(^|[^a-z0-9_])or([^a-z0-9_]|$)");
%>
<%
String username = request.getParameter("username");
if (username != null && WAF_RULE.matcher(username).find()) {
    out.clear();
    response.setStatus(HttpServletResponse.SC_FORBIDDEN);
    out.println("<html><body>Request blocked by the web application firewall</body></html>");
    return;
}
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Case 14 - False Positive Injection in a search page that uses prepared statements and a WAF that blocks the OR keyword</title>
</head>
<body>

<%
if (username == null) {
%>
    Check if a User Exists:<br><br>
    <form name="frmInput" id="frmInput" action="Case14-FalsePositiveInjectionInSearch-PsAndWaf-403OnOrKeyword.jsp" method="GET">
        <input type="text" name="username" id="username"><br>
        <input type=submit value="submit">
    </form>
<%
}
else {
    try (Connection conn = ConnectionPoolManager.getConnection()) {
        String SqlString =
            "SELECT COUNT(*) " +
            "FROM users " +
            "WHERE username=?";
        try (PreparedStatement pstmt = conn.prepareStatement(SqlString)) {
            pstmt.setString(1, username);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next() && rs.getInt(1) > 0) {
                out.println("The user exists.");
            } else {
                out.println("No such user.");
            }
        }
        out.flush();
    } catch (Exception e) {
        System.out.println("Exception details: " + e);
        out.println("No such user.");
    }
} //end of if/else block
%>

</body>
</html>
