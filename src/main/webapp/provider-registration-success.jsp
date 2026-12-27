<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registration Successful | FixNear</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

    <div class="row justify-content-center">

        <div class="col-md-6">

            <div class="card shadow text-center">

                <div class="card-body p-5">

                    <div class="text-success mb-3">
                        <h1>✓</h1>
                    </div>

                    <h2 class="text-success mb-3">
                        Registration Successful!
                    </h2>

                    <p class="text-muted">
                        <c:out value="${successMessage}" />
                    </p>

                    <p>
                        Your User ID:
                        <strong>
                            <c:out value="${requestScope.userId}" />
                        </strong>
                    </p>

                    <div class="alert alert-info mt-4">
                        Your account is currently pending admin verification.
                        You will become visible to customers after approval.
                    </div>

                    <a href="${pageContext.request.contextPath}/index.jsp"
                       class="btn btn-primary mt-2">
                        Back to Home
                    </a>

                </div>

            </div>

        </div>

    </div>

</div>

</body>
</html>