<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.concurrent.ThreadLocalRandom" %>
<%!
    // Most requests are fast, but a random proportion are delayed for longer than typical
    // time based payloads ask for (eg sleep(5)), regardless of the input - like a server with
    // occasional latency spikes. Only some requests are delayed to keep scans of this page fast.
    // Note that each delayed request ties up a Tomcat thread while it sleeps.
    private static final int SPIKE_PERCENT = 15;
    private static final int MIN_SPIKE_MILLIS = 6000;
    private static final int MAX_SPIKE_MILLIS = 10000;
    private static final java.util.regex.Pattern LEADING_DIGITS =
        java.util.regex.Pattern.compile("^\\s*(\\d{1,9})");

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
<title>Case 17 - False Positive Injection in a view page (no database) with random response times</title>
</head>
<body>

<%
if (request.getParameter("msgId") == null) {
%>
    Select a Message to View:<br><br>
    <form name="frmInput" id="frmInput" action="Case17-FalsePositiveInjectionInView-NoSQL-RandomResponseDelay.jsp" method="GET">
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
    ThreadLocalRandom random = ThreadLocalRandom.current();
    if (random.nextInt(100) < SPIKE_PERCENT) {
        Thread.sleep(random.nextInt(MIN_SPIKE_MILLIS, MAX_SPIKE_MILLIS + 1));
    }

    // The leading digits of the value are used (like PHP's intval).
    String msgId = request.getParameter("msgId");
    java.util.regex.Matcher m = LEADING_DIGITS.matcher(msgId);
    int id = m.find() ? Integer.parseInt(m.group(1)) : 0;
    String message = (id >= 1 && id <= MESSAGES.length) ? MESSAGES[id - 1] : "No such message";
    out.println("Message: " + message + "<br>");
} //end of if/else block
%>

</body>
</html>
