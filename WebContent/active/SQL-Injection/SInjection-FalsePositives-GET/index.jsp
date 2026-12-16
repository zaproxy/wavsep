<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Evaluation of SQL Injection False Positive Detection Accuracy - HTTP GET Method</title>
</head>
<body>

<center><font size="5">False Positive Injection Test Cases</font></center><br><br>

<B><a href="Case01-FalsePositiveInjectionInLogin-PsAndIv-500ErrorOnIvFailure.jsp?username=textvalue&password=textvalue2">Case01-FalsePositiveInjectionInLogin-PsAndIv-500ErrorOnIvFailure.jsp</a></B><br>
  False Positive Injection in a login page that responds with erroneous 500 HTTP responses to input validation failures.<br>
  <U>Barriers:</U><br>
  Quotes, Comments and Semicolon Input Validation<br>
  Prepared Statements<br>
  <U>False Leads:</U><br>
  Input validation failures throw exceptions, which result in 500 errornous responses.<br>
  <U>False Detection Potential:</U><br>
  Scanners that base thier Injection identification solely on exceptions (HTTP 500 response)
  that derives from SQL characters might detect this case as vulnerable.<br>
  <U>Sample False Positive Detection Triggers:</U><br>
  Single Quote Example: ' <br>
  SQL Comment Example:  -- <br>
  <br>
  
  <B><a href="Case02-FalsePositiveInjectionInLogin-PsAndIv-500SyntaxErrorOnIvFailure.jsp?username=textvalue&password=textvalue2">Case02-FalsePositiveInjectionInLogin-PsAndIv-500SyntaxErrorOnIvFailure.jsp</a></B><br>
  False Positive Injection in a login page that responds with erroneous syntax containing 500 HTTP responses to input validation failures.<br>
  <U>Barriers:</U><br>
  Quotes, Comments and Semicolon Input Validation<br>
  Prepared Statements<br>
  <U>False Leads:</U><br>
  Input validation failures throw exceptions, which result in 500 errornous responses with SQL keywords.<br>
  <U>False Detection Potential:</U><br>
  Scanners that base thier Injection identification solely on SQL exceptions (HTTP 500 response)
  that derives from SQL characters might detect this case as vulnerable.<br>
  <U>Sample False Positive Detection Triggers:</U><br>
  Single Quote Example: ' <br>
  SQL Comment Example:  -- <br>
  <br>
  
  <B><a href="Case03-FalsePositiveInjectionInLogin-PsAndIv-200ErrorOnIvFailure.jsp?username=textvalue&password=textvalue2">Case03-FalsePositiveInjectionInLogin-PsAndIv-200ErrorOnIvFailure.jsp</a></B><br>
  False Positive Injection in a login page that responds with erroneous 200 HTTP responses to input validation failures.<br>
  <U>Barriers:</U><br>
  Quotes, Comments and Semicolon Input Validation<br>
  Prepared Statements<br>
  <U>False Leads:</U><br>
  Input validation failures throw exceptions, which result in 200 errornous responses.<br>
  <U>False Detection Potential:</U><br>
  Scanners that base thier Injection identification solely on exception text (HTTP 200 response)
  that derives from SQL characters might detect this case as vulnerable.<br>
  <U>Sample False Positive Detection Triggers:</U><br>
  Single Quote Example: ' <br>
  SQL Comment Example:  -- <br>
  <br>
  
  <B><a href="Case04-FalsePositiveInjectionInLogin-PsAndIv-200SyntaxErrorOnIvFailure.jsp?username=textvalue&password=textvalue2">Case04-FalsePositiveInjectionInLogin-PsAndIv-200SyntaxErrorOnIvFailure.jsp</a></B><br>
  False Positive Injection in a login page that responds with erroneous syntax containing 200 HTTP responses to input validation failures.<br>
  <U>Barriers:</U><br>
  Quotes, Comments and Semicolon Input Validation<br>
  Prepared Statements<br>
  <U>False Leads:</U><br>
  Input validation failures throw exceptions, which result in 200 errornous responses with SQL keywords.<br>
  <U>False Detection Potential:</U><br>
  Scanners that base thier Injection identification solely on SQL exception text (HTTP 200 response)
  that derives from SQL characters might detect this case as vulnerable.<br>
  <U>Sample False Positive Detection Triggers:</U><br>
  Single Quote Example: ' <br>
  SQL Comment Example:  -- <br>
  <br>
  
  <B><a href="Case05-FalsePositiveInjectionInLogin-PsAndIv-Different200ValidOnIvFailure.jsp?username=textvalue&password=textvalue2">Case05-FalsePositiveInjectionInLogin-PsAndIv-Different200ValidOnIvFailure.jsp</a></B><br>
  False Positive Injection in a login page that responds with different valid 200 HTTP responses to input validation failures.<br>
  <U>Barriers:</U><br>
  Quotes, Comments and Semicolon Input Validation<br>
  Prepared Statements<br>
  <U>False Leads:</U><br>
  Input validation failures throw exceptions, which result in different valid HTTP 200 responses.<br>
  <U>False Detection Potential:</U><br>
  Scanners that base thier Injection identification solely response differentiation
  (that is caused when SQL characters are sent in the input), might detect this case as vulnerable.<br>
  <U>Sample False Positive Detection Triggers:</U><br>
  Single Quote Example: ' <br>
  SQL Comment Example:  -- <br>
  <br>
  
  <B><a href="Case06-FalsePositiveInjectionInLogin-HoneyPotNoSQL-Fake500SyntaxErrorOnIvFailure.jsp?username=textvalue&password=textvalue2">Case06-FalsePositiveInjectionInLogin-HoneyPotNoSQL-Fake500SyntaxErrorOnIvFailure.jsp</a></B><br>
  False Positive Injection in a Honeypot (login) page that responds with erroneous fake-sql containing 500 HTTP responses to input validation failures.<br>
  <U>Barriers:</U><br>
  Quotes, Comments and Semicolon Input Validation<br>
  Prepared Statements<br>
  <U>False Leads:</U><br>
  Input validation failures throw exceptions, which result in 500 errornous responses with SQL keywords.<br>
  <U>False Detection Potential:</U><br>
  Scanners that base thier Injection identification solely on exceptions (HTTP 500 response),
  SQL or keywords that derives from sending SQL characters might detect this case as vulnerable.<br>
  <U>Sample False Positive Detection Triggers:</U><br>
  Single Quote Example: ' <br>
  SQL Comment Example:  -- <br>
  <br>
  
  <B><a href="Case07-FalsePositiveInjectionInLogin-PsAndIv-500ErrorOnUnrelatedSyntaxError.jsp?username=textvalue&password=textvalue2">Case07-FalsePositiveInjectionInLogin-PsAndIv-500ErrorOnUnrelatedSyntaxError.jsp</a></B><br>
  False Positive Injection in a login page that always responds with erroneous 500 HTTP response since it has an internal unrelated syntax error.<br>
  <U>Barriers:</U><br>
  Quotes, Comments and Semicolon Input Validation<br>
  Prepared Statements<br>
  <U>False Leads:</U><br>
  An unrelated SQL implementation flaw will always throw syntax exceptions upon execution, which result in errornous 500 HTTP responses that contain SQL syntax.<br>
  <U>False Detection Potential:</U><br>
  Scanners that base thier Injection identification solely on exceptions (HTTP 500 response)
  with SQL syntax might detect this case as vulnerable.<br>
  <U>Sample False Positive Detection Triggers:</U><br>
  Any input <br>
  <br>
  
  <B><a href="Case08-FalsePositiveInjectionInLogin-PsAndIv-200ErrorOnUnrelatedSyntaxError.jsp?username=textvalue&password=textvalue2">Case08-FalsePositiveInjectionInLogin-PsAndIv-200ErrorOnUnrelatedSyntaxError.jsp</a></B><br>
  False Positive Injection in a login page that always responds with erroneous 200 HTTP response since it has an internal unrelated syntax error.<br>
  <U>Barriers:</U><br>
  Quotes, Comments and Semicolon Input Validation<br>
  Prepared Statements<br>
  <U>False Leads:</U><br>
  An unrelated SQL implementation flaw will always throw syntax exceptions upon execution, which result in errornous 200 HTTP responses that contain SQL syntax.<br>
  <U>False Detection Potential:</U><br>
  Scanners that base thier Injection identification solely on exception text (HTTP 200 response)
  with SQL syntax might detect this case as vulnerable.<br>
  <U>Sample False Positive Detection Triggers:</U><br>
  Any input <br>
  <br>
  
  <B><a href="Case09-FalsePositiveInjectionInUpdate-PsAndIv-Different200ValidOnIvFailure.jsp?transactionDate=2010-02-02">Case09-FalsePositiveInjectionInUpdate-PsAndIv-Different200ValidOnIvFailure.jsp</a></B><br>
  False Positive Injection in an update page that responds with different 200 HTTP responses to input validation failures.<br>
  <U>Barriers:</U><br>
  Quotes and Semicolon Input Validation<br>
  Prepared Statements<br>
  <U>False Leads:</U><br>
  Input validation failures throw exceptions, which result in valid 200 different responses.<br>
  <U>False Detection Potential:</U><br>
  Scanners that base thier Injection identification solely on valid 200 reponse differentiation
  (that derives from sending SQL characters), might detect this case as vulnerable.<br>
  <U>Sample False Positive Detection Triggers:</U><br>
  Single Quote Example: ' <br>
  SQL Comment Example:  -- <br>
  <br>

  <B><a href="Case10-FalsePositiveInjectionInUpdate-PsAndIv-Identical200Response.jsp?transactionDate=2010-02-02">Case10-FalsePositiveInjectionInUpdate-PsAndIv-Identical200Response.jsp</a></B><br>
  False Positive Injection in an update page that always responds with an identical 200 response.<br>
  <U>Barriers:</U><br>
  Prepared Statements<br>
  <U>False Leads:</U><br>
  This page will always present an identical 200 response.<br>
  <U>False Detection Potential:</U><br>
  Scanners that base thier Injection identification solely on valid SQL syntax injection
  (and on the lack of exceptions in the process of injecting this input) might find this page vulnerable.<br>
  <U>Sample False Positive Detection Triggers:</U><br>
  Any input <br>
  <br>
  
  <B><a href="Case11-FalsePositiveInjectionInView-NoSQL-DynamicCounterContent.jsp?msgId=1">Case11-FalsePositiveInjectionInView-NoSQL-DynamicCounterContent.jsp</a></B><br>
  False Positive Injection in a view page (no database) whose content changes every 3 requests, regardless of the input.<br>
  <U>Barriers:</U><br>
  No database access<br>
  Lenient integer parsing (leading digits)<br>
  <U>False Leads:</U><br>
  A shared counter shown on the page changes every few requests (similar to hit counters or random tokens).<br>
  <U>False Detection Potential:</U><br>
  Scanners that compare a single pair of responses (eg AND 1=1 vs AND 1=2) without re-checking that the page is stable might detect this case as vulnerable.<br>
  <U>Sample False Positive Detection Triggers:</U><br>
  Boolean Example: 1 AND 1=2 -- <br>
  <br>

  <B><a href="Case12-FalsePositiveInjectionInView-NoSQL-IntCast301EmptyBodyOr404.jsp?p=2">Case12-FalsePositiveInjectionInView-NoSQL-IntCast301EmptyBodyOr404.jsp</a></B><br>
  False Positive Injection in a view page (no database) that casts the input to an integer, and responds with an empty 301 redirect for existing posts and a 404 for missing ones.<br>
  <U>Barriers:</U><br>
  No database access<br>
  Lenient integer parsing (leading digits)<br>
  <U>False Leads:</U><br>
  4/2 is treated as post 4 (exists, 301) and 8/2 as post 8 (missing, 404).<br>
  <U>False Detection Potential:</U><br>
  Scanners that use arithmetic expressions (eg 4/2 vs 8/2) and ignore the status code and integer casting might detect this case as vulnerable.<br>
  <U>Sample False Positive Detection Triggers:</U><br>
  Expression Example: 4/2 then 8/2<br>
  <br>

  <B><a href="Case13-FalsePositiveInjectionInView-NoSQL-Intermittent429RateLimit.jsp?msgId=1">Case13-FalsePositiveInjectionInView-NoSQL-Intermittent429RateLimit.jsp</a></B><br>
  False Positive Injection in a view page (no database) that responds to every 4th request with 429 Too Many Requests, regardless of the input.<br>
  <U>Barriers:</U><br>
  No database access<br>
  Lenient integer parsing (leading digits)<br>
  <U>False Leads:</U><br>
  Intermittent 429 responses from a rate limiter.<br>
  <U>False Detection Potential:</U><br>
  Scanners that treat any differing response (including rate limiting or other transient errors) as a boolean result might detect this case as vulnerable.<br>
  <U>Sample False Positive Detection Triggers:</U><br>
  Any input<br>
  <br>

  <B><a href="Case14-FalsePositiveInjectionInSearch-PsAndWaf-403OnOrKeyword.jsp?username=textvalue">Case14-FalsePositiveInjectionInSearch-PsAndWaf-403OnOrKeyword.jsp</a></B><br>
  False Positive Injection in a search page that uses prepared statements, behind a WAF rule that blocks values containing the OR keyword with a 403.<br>
  <U>Barriers:</U><br>
  Prepared Statements<br>
  WAF rule blocking the OR keyword<br>
  <U>False Leads:</U><br>
  AND based payloads return the normal response, OR based payloads are blocked with a 403.<br>
  <U>False Detection Potential:</U><br>
  Scanners that treat a WAF block page as the result of an OR condition might detect this case as vulnerable.<br>
  <U>Sample False Positive Detection Triggers:</U><br>
  Boolean Example: textvalue OR 1=1 -- <br>
  <br>

  <B><a href="Case15-FalsePositiveInjectionInSearch-PsLike-WildcardHonoured.jsp?title=Remember">Case15-FalsePositiveInjectionInSearch-PsLike-WildcardHonoured.jsp</a></B><br>
  False Positive Injection in a search page that uses a prepared statement with LIKE, in which the SQL wildcards % and _ are not escaped.<br>
  <U>Barriers:</U><br>
  Prepared Statements<br>
  <U>False Leads:</U><br>
  A % or _ in the middle of the input acts as a wildcard, so Rem%er returns results and RemXYZer does not. A % is always appended to the input, so a plain prefix such as Remember also returns results.<br>
  <U>False Detection Potential:</U><br>
  Scanners that use LIKE wildcards to detect injection might detect this case as vulnerable.<br>
  <U>Sample False Positive Detection Triggers:</U><br>
  LIKE Example: Rem%er vs RemXYZer<br>
  <br>

  <B><a href="Case16-FalsePositiveInjectionInSearch-NoSQL-FilterExpressionLanguage.jsp?filter=widget">Case16-FalsePositiveInjectionInSearch-NoSQL-FilterExpressionLanguage.jsp</a></B><br>
  False Positive Injection in a search page (no database) that supports a query language with AND, OR, literal comparisons (eg 1=1) and -- comments, like a generic filter language.<br>
  <U>Barriers:</U><br>
  No database access<br>
  <U>False Leads:</U><br>
  widget AND 1=1 returns the same results as widget, and widget AND 1=2 returns no results.<br>
  <U>False Detection Potential:</U><br>
  Scanners that cannot tell SQL apart from other boolean query languages might detect this case as vulnerable.<br>
  <U>Sample False Positive Detection Triggers:</U><br>
  Boolean Example: widget AND 1=2 -- <br>
  <br>

  <B><a href="Case17-FalsePositiveInjectionInView-NoSQL-RandomResponseDelay.jsp?msgId=1">Case17-FalsePositiveInjectionInView-NoSQL-RandomResponseDelay.jsp</a></B><br>
  False Positive Injection in a view page (no database) that responds quickly most of the time, but delays a random 15% of responses by 6 to 10 seconds.<br>
  <U>Barriers:</U><br>
  No database access<br>
  <U>False Leads:</U><br>
  Occasional long delays, unrelated to the input, which are longer than typical time based payloads ask for.<br>
  <U>False Detection Potential:</U><br>
  Time based scanners that do not check that the delay correlates with the requested amount might detect this case as vulnerable.<br>
  <U>Sample False Positive Detection Triggers:</U><br>
  Time Delay Example: 1 / sleep(5) <br>
  <br>

  <B><a href="Case18-FalsePositiveInjectionInView-NoSQL-FixedDelayOnSqlKeywords.jsp?msgId=1">Case18-FalsePositiveInjectionInView-NoSQL-FixedDelayOnSqlKeywords.jsp</a></B><br>
  False Positive Injection in a view page (no database) that delays responses by a fixed 10 seconds when the input contains SQL delay keywords, as some WAFs and inspection layers do.<br>
  <U>Barriers:</U><br>
  No database access<br>
  <U>False Leads:</U><br>
  Any input containing sleep, waitfor, delay, benchmark or randomblob is slower, by the same amount whatever delay it asks for.<br>
  <U>False Detection Potential:</U><br>
  Time based scanners that only check for a delay, rather than one that scales with the requested amount, might detect this case as vulnerable.<br>
  <U>Sample False Positive Detection Triggers:</U><br>
  Time Delay Example: 1 / sleep(5) <br>
  <br>

</body>
</html>