<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kitob Qo'shish - Library App</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css_file/book_home.css">
</head>
<body>

<!-- NAVBAR -->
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

<!-- FORM WRAPPER -->
<div class="auth-wrapper d-flex align-items-center justify-content-center my-auto" style="min-height: calc(100vh - 100px);">
    <div class="auth-card">

        <div class="auth-header text-center mb-4">
            <div class="auth-icon-box">
                <i class="fa-solid fa-book-medical"></i>
            </div>
            <h2>Yangi Kitob Qo'shish</h2>
            <p>Kutubxona bazasiga yangi adabiyot kiriting</p>
        </div>

        <!-- FORM (Servlet post so'rovi uchun) -->
        <form action="${pageContext.request.contextPath}/book/create" method="post">

            <!-- Kitob Nomi -->
            <div class="mb-3">
                <label for="title" class="form-label">Kitob Nomi</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="fa-solid fa-bookmark"></i></span>
                    <input type="text" class="form-control" id="title" name="title" placeholder="Masalan: Effective Java" required>
                </div>
            </div>

            <!-- Muallif -->
            <div class="mb-3">
                <label for="author" class="form-label">Muallif (Author)</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="fa-solid fa-user-pen"></i></span>
                    <input type="text" class="form-control" id="author" name="author" placeholder="Masalan: Joshua Bloch" required>
                </div>
            </div>

            <!-- Sahifalar Soni -->
            <div class="mb-4">
                <label for="pages" class="form-label">Sahifalar Soni (Pages)</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="fa-solid fa-layer-group"></i></span>
                    <input type="number" class="form-control" id="pages" name="pages" placeholder="Masalan: 412" min="1" required>
                </div>
            </div>

            <!-- Tugmalar -->
            <div class="d-flex gap-2">
                <a href="${pageContext.request.contextPath}/books" class="btn btn-auth-outline w-50 text-center py-2">
                    Bekor qilish
                </a>
                <button type="submit" class="btn btn-auth-submit w-50">
                    <i class="fa-solid fa-plus me-1"></i> Saqlash
                </button>
            </div>

        </form>

    </div>
</div>

<!-- Bootstrap 5 JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
