<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Registration Successful | FixNear</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background-color: #f4f7fb;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .success-card {
            max-width: 500px;
            width: 100%;
            padding: 40px;
            background: white;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 5px 25px rgba(0, 0, 0, 0.08);
        }

        .success-icon {
            font-size: 65px;
            color: #198754;
        }
    </style>
</head>

<body>

    <div class="success-card">

        <div class="success-icon">✓</div>

        <h2 class="mt-3 text-success">
            Registration Successful!
        </h2>

        <p class="text-muted mt-3">
            Welcome to FixNear! Your customer account has been created successfully.
        </p>

        <div class="alert alert-success mt-4">
            ${successMessage}
        </div>

        <a href="${pageContext.request.contextPath}/index.jsp"
           class="btn btn-primary mt-3">
            Go to Homepage
        </a>

    </div>

</body>
</html>