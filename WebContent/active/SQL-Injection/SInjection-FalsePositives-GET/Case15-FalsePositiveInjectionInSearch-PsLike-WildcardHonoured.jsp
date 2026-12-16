<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.sectooladdict.database.ConnectionPoolManager" %>
<%@ page import="com.sectooladdict.encoders.HtmlEncoder" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Case 15 - False Positive Injection in a search page that uses a prepared statement with LIKE, in which SQL wildcards are honoured</title>
</head>
<body>

<%
if (request.getParameter("title") == null) {
%>
    Search Message Titles:<br><br>
    <form name="frmInput" id="frmInput" action="Case15-FalsePositiveInjectionInSearch-PsLike-WildcardHonoured.jsp" method="GET">
        <input type="text" name="title" id="title"><br>
        <input type=submit value="submit">
    </form>
<%
}
else {
    try (Connection conn = ConnectionPoolManager.getConnection()) {
        String title = request.getParameter("title");

        // The value is bound as a parameter, so this is not SQL injection. LIKE wildcards
        // (% and _) in the value are not escaped, so they still work as wildcards.
        // Only the title column is used: no other test case modifies it.
        String SqlString =
            "SELECT msgid, title " +
            "FROM messages " +
            "WHERE title LIKE ? " +
            "ORDER BY msgid";
        try (PreparedStatement pstmt = conn.prepareStatement(SqlString)) {
            pstmt.setString(1, title + "%");
            ResultSet rs = pstmt.executeQuery();

            out.println("<TABLE>");
            out.println("<TR><TD><B>msgid</B></TD><TD><B>title</B></TD></TR>");
            while (rs.next()) {
                out.println("<TR><TD>" + rs.getInt(1) + "</TD><TD>"
                    + HtmlEncoder.htmlEncodeAngleBracketsAndQuotes(rs.getString(2)) + "</TD></TR>");
            }
            out.println("</TABLE>");
        }
        out.flush();
    } catch (Exception e) {
        System.out.println("Exception details: " + e);
        out.println("No messages found.");
    }
} //end of if/else block
%>

</body>
</html>
