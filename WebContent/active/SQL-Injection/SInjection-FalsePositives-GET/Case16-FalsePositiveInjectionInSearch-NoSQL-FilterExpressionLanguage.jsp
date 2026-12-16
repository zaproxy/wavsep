<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Locale" %>
<%@ page import="java.util.regex.Matcher" %>
<%@ page import="java.util.regex.Pattern" %>
<%!
    // No database is involved: the products are held in memory and filtered with a small
    // query language that supports AND, OR, "a=b" comparisons and "--" comments,
    // similar to the query languages of search engines such as Solr / Lucene.
    private static final String[] PRODUCTS = {
        "Blue widget",
        "Red widget",
        "Green gadget",
        "Yellow gizmo"
    };

    private static final Pattern COMPARISON = Pattern.compile("^(\\w+)\\s*=\\s*(\\w+)$");

    private static boolean matchesTerm(String product, String term) {
        term = term.trim();
        if (term.isEmpty()) {
            return true;
        }
        Matcher m = COMPARISON.matcher(term);
        if (m.matches()) {
            // A comparison of two literals, eg 1=1
            return m.group(1).equalsIgnoreCase(m.group(2));
        }
        return product.toLowerCase(Locale.ROOT).contains(term.toLowerCase(Locale.ROOT));
    }

    private static boolean matches(String product, String filter) {
        int comment = filter.indexOf("--");
        if (comment >= 0) {
            filter = filter.substring(0, comment);
        }
        // Quotes are only used to group terms, so they are ignored.
        filter = filter.replace("'", "").replace("\"", "");
        for (String orPart : filter.split("(?i)\\s+OR\\s+")) {
            boolean all = true;
            for (String andPart : orPart.split("(?i)\\s+AND\\s+")) {
                if (!matchesTerm(product, andPart)) {
                    all = false;
                    break;
                }
            }
            if (all) {
                return true;
            }
        }
        return false;
    }
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Case 16 - False Positive Injection in a search page (no database) that supports a boolean filter expression language</title>
</head>
<body>

<%
if (request.getParameter("filter") == null) {
%>
    Search Products (supports AND, OR and field=value):<br><br>
    <form name="frmInput" id="frmInput" action="Case16-FalsePositiveInjectionInSearch-NoSQL-FilterExpressionLanguage.jsp" method="GET">
        <input type="text" name="filter" id="filter"><br>
        <input type=submit value="submit">
    </form>
<%
}
else {
    String filter = request.getParameter("filter");
    List<String> results = new ArrayList<String>();
    for (String product : PRODUCTS) {
        if (matches(product, filter)) {
            results.add(product);
        }
    }

    if (results.isEmpty()) {
        out.println("No products match the filter.");
    } else {
        out.println("Matching products:<br>");
        out.println("<UL>");
        for (String product : results) {
            out.println("<LI>" + product + "</LI>");
        }
        out.println("</UL>");
    }
} //end of if/else block
%>

</body>
</html>
