<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" trimDirectiveWhitespaces="true"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.sectooladdict.database.ConnectionPoolManager" %>
<%@ page import="com.sectooladdict.encoders.HtmlEncoder" %>
<%
String transactionId = request.getParameter("transactionId");
if (transactionId != null) {
    // Every lookup is answered with a 302 with an empty body: only the Location header
    // differs between a transaction that was found and one that was not. Database errors
    // are treated as "not found", so no error details are ever shown.
    String target = "notfound";
    String currentUserId = "1";
    try (Connection conn = ConnectionPoolManager.getConnection()) {
        String SqlString =
            "SELECT transactionId, sum, description, transactionDate " +
            "FROM transactions " +
            "WHERE transactionId=" + transactionId +
            " AND userId=" + currentUserId;
        try (Statement stmt = conn.createStatement()) {
            ResultSet rs = stmt.executeQuery(SqlString);
            if (rs.next()) {
                session.setAttribute("case02Transaction",
                    rs.getLong(1) + " | " + rs.getLong(2) + " | "
                    + rs.getString(3) + " | " + rs.getDate(4));
                target = "details";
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
<title>Case 2 - Injection into a numeric value in a private resource view page that responds with 302 redirects</title>
</head>
<body>
<%
String pageName = request.getParameter("page");
Object transaction = session.getAttribute("case02Transaction");
if ("details".equals(pageName) && transaction != null) {
    out.println("Transaction (id | sum | description | date):<br>");
    out.println(HtmlEncoder.htmlEncodeAngleBracketsAndQuotes(transaction.toString()));
} else {
    if ("notfound".equals(pageName)) {
        out.println("Transaction not found<br><br>");
    }
%>
    Select a Transaction to View:<br><br>
    <form name="frmInput" id="frmInput" action="Case02-InjectionInView-Numeric-PermissionBypass-302Redirect.jsp" method="GET">
        <SELECT name="transactionId" id="transactionId">
            <option value="132" selected="selected">132</option>
        </SELECT>
        <br>
        <input type=submit value="submit">
    </form>
<%
}
%>
</body>
</html>
