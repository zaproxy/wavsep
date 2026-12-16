<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.concurrent.atomic.AtomicLong" %>
<%!
    private static final java.util.regex.Pattern LEADING_DIGITS =
        java.util.regex.Pattern.compile("^\\s*(\\d{1,9})");
    // Shared by all requests to this page: the value shown changes every 3 requests,
    // regardless of the input. Mimics hit counters, "users online" widgets and the like.
    private static final AtomicLong VIEW_COUNTER = new AtomicLong();

    private static final String[] MESSAGES = {
        "Enjoy yourself",
        "Invest in your security!",
        "Please renew it in the next two weeks"
    };

    // Renders a number using letters only (a, b, ... z, ba, bb, ...), so that stripping
    // a numeric input value from the response cannot hide the change.
    private static String toLetters(long n) {
        StringBuilder sb = new StringBuilder();
        do {
            sb.insert(0, (char) ('a' + (n % 26)));
            n /= 26;
        } while (n > 0);
        return sb.toString();
    }
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Case 11 - False Positive Injection in a view page (no database) whose content changes every few requests</title>
</head>
<body>

<%
if (request.getParameter("msgId") == null) {
%>
    Select a Message to View:<br><br>
    <form name="frmInput" id="frmInput" action="Case11-FalsePositiveInjectionInView-NoSQL-DynamicCounterContent.jsp" method="GET">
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
    String msgId = request.getParameter("msgId");
    java.util.regex.Matcher m = LEADING_DIGITS.matcher(msgId);
    int id = m.find() ? Integer.parseInt(m.group(1)) : 0;
    String message = (id >= 1 && id <= MESSAGES.length) ? MESSAGES[id - 1] : "No such message";

    out.println("Message: " + message + "<br>");
    long views = VIEW_COUNTER.getAndIncrement() / 3;
    out.println("Visitor badge: " + toLetters(views) + "<br>");
} //end of if/else block
%>

</body>
</html>
