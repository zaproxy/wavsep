<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Evaluation of SQL Injection Detection Accuracy - HTTP GET Method</title>
</head>
<body>
<center><font size="5">Test Cases - HTTP 302 Redirect Responses With Empty Bodies:</font></center><br><br>

In these test cases every request with input is answered with a 302 redirect with an empty body.
SQL errors are not shown and are handled in the same way as a failed query.
The only difference between a successful and an unsuccessful query is the Location header.<br><br>

<B><a href="Case01-InjectionInLogin-String-LoginBypass-302Redirect.jsp?username=textvalue&password=textvalue2">Case01-InjectionInLogin-String-LoginBypass-302Redirect.jsp</a></B><br>
  Injection into string values in the scope of a query within a login page that responds with 302 redirects.<br>
  <U>Barriers:</U><br>
  Empty 302 responses, only the Location header differs<br>
  <U>SQL Statement Context:</U><br>
  SELECT (WHERE Clause)<br>
  <U>Sample Exploit Structures:</U><br>
  'or'[value]'='[value]<br>
  'or [value]=[value][comment][space]<br>
  <U>Examples of Login Bypass Exploits:</U><br>
  Exploit (both input fields): 'or'7'='7<br>
  Independent Exploit 1: ' or 7=7--%20 <br>
  Independent Exploit 2: ' or 7=7#%20 <br>
  <br>

<B><a href="Case02-InjectionInView-Numeric-PermissionBypass-302Redirect.jsp?transactionId=132">Case02-InjectionInView-Numeric-PermissionBypass-302Redirect.jsp</a></B><br>
  Injection into numeric values in the scope of a query within a private resource view page that responds with 302 redirects.<br>
  <U>Barriers:</U><br>
  Empty 302 responses, only the Location header differs<br>
  <U>SQL Statement Context:</U><br>
  SELECT (WHERE Clause)<br>
  <U>Sample Exploit Structures:</U><br>
  [value] AND [value]=[value][comment][space]<br>
  [value] OR [value]=[value][comment][space]<br>
  <U>Examples of Exploits:</U><br>
  Boolean Exploit: 132 AND 7=7--%20 vs 132 AND 7=8--%20 <br>
  Permission Bypass Exploit: 133 OR 7=7--%20 <br>
  <br>

</body>
</html>
