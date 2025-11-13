<%@ page isErrorPage="true" %>
<html>
<head>
    <title>Error</title>
</head>
<body style="font-family: Arial; text-align: center; margin-top: 50px;">
    <h1 style="color: red;">⚠ Something went wrong!</h1>
    <p>Sorry, an unexpected error occurred.</p>
    <p><b>Error Details:</b> <%= exception != null ? exception.getMessage() : "Unknown Error" %></p>
    <a href="/">Go Back to Home</a>
</body>
</html>
