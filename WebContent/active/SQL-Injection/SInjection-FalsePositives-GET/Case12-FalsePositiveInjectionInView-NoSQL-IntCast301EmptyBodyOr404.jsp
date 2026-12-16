<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" trimDirectiveWhitespaces="true"%>
<%@ page import="java.util.regex.Matcher" %>
<%@ page import="java.util.regex.Pattern" %>
<%!
    // Post ids that exist. Any other id results in a 404.
    private static final int MAX_POST_ID = 5;
    private static final Pattern LEADING_DIGITS = Pattern.compile("^\\s*(\\d{1,9})");
%>
<%
String p = request.getParameter("p");
if (p != null) {
    // No database is involved: the leading digits of the value are used (like PHP's intval),
    // so "4/2" is treated as 4 and "8/2" as 8.
    Matcher m = LEADING_DIGITS.matcher(p);
    int id = m.find() ? Integer.parseInt(m.group(1)) : 0;

    out.clear();
    if (id >= 1 && id <= MAX_POST_ID) {
        // Existing posts get a permanent redirect with an empty body, to the same
        // canonical location whatever the id (as with many CMS "pretty URL" setups).
        response.setStatus(HttpServletResponse.SC_MOVED_PERMANENTLY);
        response.setHeader("Location", request.getRequestURI() + "?view=posts");
    } else {
        response.setStatus(HttpServletResponse.SC_NOT_FOUND);
        out.println("<html><body>Post not found</body></html>");
    }
    return;
}
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Case 12 - False Positive Injection in a view page (no database) that casts the input to an integer and responds with an empty 301 or a 404</title>
</head>
<body>
<%
if ("posts".equals(request.getParameter("view"))) {
    out.println("Posts 1 to " + MAX_POST_ID + " are available.<br><br>");
}
%>
    Select a Post to View:<br><br>
    <form name="frmInput" id="frmInput" action="Case12-FalsePositiveInjectionInView-NoSQL-IntCast301EmptyBodyOr404.jsp" method="GET">
        <SELECT name="p" id="p">
            <option value="2" selected="selected">2</option>
        </SELECT>
        <br>
        <input type=submit value="submit">
    </form>
</body>
</html>
