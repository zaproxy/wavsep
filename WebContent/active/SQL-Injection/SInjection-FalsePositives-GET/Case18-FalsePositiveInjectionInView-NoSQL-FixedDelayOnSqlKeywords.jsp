<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.regex.Pattern" %>
<%!
    // Mimics a WAF or "deep inspection" layer that takes a fixed, extra amount of time
    // to process requests containing suspicious keywords. The delay does not depend on
    // the amount of time the payload asks for, and is longer than typical time based payloads
    // ask for (eg sleep(5)). Note that each delayed request ties up a Tomcat thread while it sleeps.
    private static final Pattern SUSPICIOUS =
        Pattern.compile("(?i)sleep|waitfor|delay|benchmark|randomblob");
    private static final Pattern LEADING_DIGITS = Pattern.compile("^\\s*(\\d{1,9})");
    private static final int INSPECTION_DELAY_MILLIS = 10000;

    private static final String[] MESSAGES = {
        "Enjoy yourself",
        "Invest in your security!",
        "Please renew it in the next two weeks"
    };
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Case 18 - False Positive Injection in a view page (no database) that is slower for inputs containing SQL delay keywords</title>
</head>
<body>

<%
if (request.getParameter("msgId") == null) {
%>
    Select a Message to View:<br><br>
    <form name="frmInput" id="frmInput" action="Case18-FalsePositiveInjectionInView-NoSQL-FixedDelayOnSqlKeywords.jsp" method="GET">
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
    String msgId = request.getParameter("msgId");
    if (SUSPICIOUS.matcher(msgId).find()) {
        Thread.sleep(INSPECTION_DELAY_MILLIS);
    }

    // The leading digits of the value are used (like PHP's intval).
    java.util.regex.Matcher m = LEADING_DIGITS.matcher(msgId);
    int id = m.find() ? Integer.parseInt(m.group(1)) : 0;
    String message = (id >= 1 && id <= MESSAGES.length) ? MESSAGES[id - 1] : "No such message";
    out.println("Message: " + message + "<br>");
} //end of if/else block
%>

</body>
</html>
