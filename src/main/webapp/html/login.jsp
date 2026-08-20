
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Library App - Kirish</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css_file/book_home.css">
</head>
<body>

<nav class="navbar navbar-expand-lg custom-navbar sticky-top">
    <div class="container">
        <!-- Logo va Glow Icon -->
        <a class="navbar-brand" href="${pageContext.request.contextPath}/home">
            <i class="fa-solid fa-book-open"></i> Library
        </a>

        <!-- Menyu (Home, Books) -->
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-4">
                <li class="nav-item">
                    <a class="nav-link " href="${pageContext.request.contextPath}/home">Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/book/list">Books</a>
                </li>
            </ul>
        </div>

        <!-- O'ng tarafdagi harakatlar paneli -->
        <div class="right-nav-group ms-auto d-flex align-items-center gap-2">
            <a href="${pageContext.request.contextPath}/book/create" class="btn btn-auth btn-auth-solid">
                <i class="fa-solid fa-plus me-1"></i> Kitob qo'shish
            </a>

            <c:choose>
                <%-- Session-da "username" mavjud bo'lsa --%>
                <c:when test="${not empty sessionScope.username}">
            <span class="text-white fw-bold me-2">
                <i class="fa-solid fa-user me-1"></i>${sessionScope.username}
            </span>
                    <a href="${pageContext.request.contextPath}/logout" class="btn btn-auth btn-auth-outline">
                        <i class="fa-solid fa-right-from-bracket me-1"></i> Logout
                    </a>
                </c:when>

                <%-- Session-da "username" bo'lmasa (mehmon) --%>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login" class="btn btn-auth btn-auth-outline">Login</a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</nav>

<!-- LOGIN FORM CONTAINER -->
<div class="auth-wrapper d-flex align-items-center justify-content-center">
    <div class="auth-card">
        <div class="auth-header text-center mb-4">
            <div class="auth-icon-box">
                <i class="fa-solid fa-right-to-bracket"></i>
            </div>
            <h2>Tizimga kirish</h2>
            <p>Hisobingizga kirish uchun ma'lumotlarni kiriting</p>
        </div>

        <form action="/login" method="post">
            <div class="mb-3">
                <label class="form-label">User name</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="fa-regular fa-envelope"></i></span>
                    <input type="text" class="form-control" name="username"  required>
                </div>
            </div>

            <div class="mb-4">
                <label class="form-label">Parol</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="fa-solid fa-lock"></i></span>
                    <input type="password" class="form-control" name="password" placeholder="••••••••" required>
                </div>
            </div>

            <button type="submit" class="btn btn-auth-submit w-100">Kirish</button>
        </form>

        <div class="auth-footer text-center mt-4">
            <p>Hisobingiz yo'qmi? <a href="/register">Ro'yxatdan o'ting</a></p>
        </div>
    </div>
</div>

</body>
</html>
