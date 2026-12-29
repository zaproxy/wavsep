<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" trimDirectiveWhitespaces="true"%>
<%@ page import="java.util.concurrent.atomic.AtomicLong" %>
<%!
    private static final java.util.regex.Pattern LEADING_DIGITS =
        java.util.regex.Pattern.compile("^\\s*(\\d{1,9})");
    // Shared by all requests to this page: every 4th request is rejected by the "rate limiter",
    // regardless of the input.
    private static final AtomicLong REQUEST_COUNTER = new AtomicLong();
    private static final int RATE_LIMIT_EVERY = 4;

    private static final String[] MESSAGES = {
        "Enjoy yourself",
        "Invest in your security!",
        "Please renew it in the next two weeks"
    };
%>
<%
String msgId = request.getParameter("msgId");
if (msgId != null
        && REQUEST_COUNTER.incrementAndGet() % RATE_LIMIT_EVERY == 0) {
    out.clear();
    response.setStatus(429);
    response.setHeader("Retry-After", "1");
    out.println("<html><body>Too Many Requests - please slow down</body></html>");
    return;
}
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Case 13 - False Positive Injection in a view page (no database) that intermittently responds with 429 Too Many Requests</title>
</head>
<body>

<%
if (msgId == null) {
%>
    Select a Message to View:<br><br>
    <form name="frmInput" id="frmInput" action="Case13-FalsePositiveInjectionInView-NoSQL-Intermittent429RateLimit.jsp" method="GET">
        <SELECT name="msgId" id="msgId">
            <option value="1" selected="selected">1</option>
            <option value="2">2</option>
            <option value="3">3</option>
        </SELECT>
        <br>
        <input type=submit value="submit">
    </form>
<%
}
else {
    // No database is involved: the leading digits of the value are used (like PHP's intval),
    // so "1 AND 1=2" is treated as 1, and the message is looked up in memory.
    java.util.regex.Matcher m = LEADING_DIGITS.matcher(msgId);
    int id = m.find() ? Integer.parseInt(m.group(1)) : 0;
    String message = (id >= 1 && id <= MESSAGES.length) ? MESSAGES[id - 1] : "No such message";
    out.println("Message: " + message + "<br>");
} //end of if/else block
%>

</body>
</html>
