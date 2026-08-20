<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Library App - Asosiy Sahifa</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Maxsus CSS -->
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
                    <a class="nav-link active" href="${pageContext.request.contextPath}/home">Home</a>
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

<!-- HERO BANNER -->
<section class="hero-section text-center">
    <div class="container">
        <h1 class="hero-title">Raqamli Kutubxonaga Xush Kelibsiz</h1>
        <p class="hero-subtitle">Minglab kitoblar, ilmiy adabiyotlar va dasturlashga oid qo'llanmalarni bir joydan toping hamda boshqaring.</p>
        <div class="hero-buttons">
            <a href="/book/list" class="btn btn-hero-primary me-3"><i class="fa-solid fa-book me-2"></i>Kitoblarni Ko'rish</a>
            <a href="/book/create" class="btn btn-hero-secondary"><i class="fa-solid fa-plus me-2"></i>Kitob Qo'shish</a>
        </div>
    </div>
</section>

<!-- STATS SECTION -->
<section id="stats" class="stats-section">
    <div class="container">
        <div class="row g-4">
            <div class="col-md-3 col-6">
                <div class="stat-card">
                    <h3>1,200+</h3>
                    <p>Kitoblar</p>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="stat-card">
                    <h3>500+</h3>
                    <p>Kitobxonlar</p>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="stat-card">
                    <h3>15+</h3>
                    <p>Kategoriyalar</p>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="stat-card">
                    <h3>24/7</h3>
                    <p>Onlayn Kirish</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- FEATURED BOOKS SECTION -->
<section id="featured-books" class="content-section">
    <div class="container">
        <h2 class="section-title text-center">So'nggi Qo'shilgan Kitoblar</h2>
        <div class="row g-4">
            <!-- Book Card 1 -->
            <div class="col-lg-3 col-md-6">
                <div class="book-card">
                    <div class="book-badge">Java</div>
                    <div class="book-cover d-flex align-items-center justify-content-center">
                        <i class="fa-solid fa-code book-icon"></i>
                    </div>
                    <div class="book-details">
                        <h5 class="book-title">Effective Java</h5>
                        <p class="book-author">Joshua Bloch</p>
                        <a href="#" class="btn btn-sm btn-read w-100">Batafsil</a>
                    </div>
                </div>
            </div>
            <!-- Book Card 2 -->
            <div class="col-lg-3 col-md-6">
                <div class="book-card">
                    <div class="book-badge">Database</div>
                    <div class="book-cover d-flex align-items-center justify-content-center">
                        <i class="fa-solid fa-database book-icon"></i>
                    </div>
                    <div class="book-details">
                        <h5 class="book-title">SQL & PostgreSQL</h5>
                        <p class="book-author">Alan Beaulieu</p>
                        <a href="#" class="btn btn-sm btn-read w-100">Batafsil</a>
                    </div>
                </div>
            </div>
            <!-- Book Card 3 -->
            <div class="col-lg-3 col-md-6">
                <div class="book-card">
                    <div class="book-badge">Architecture</div>
                    <div class="book-cover d-flex align-items-center justify-content-center">
                        <i class="fa-solid fa-layer-group book-icon"></i>
                    </div>
                    <div class="book-details">
                        <h5 class="book-title">Clean Code</h5>
                        <p class="book-author">Robert C. Martin</p>
                        <a href="#" class="btn btn-sm btn-read w-100">Batafsil</a>
                    </div>
                </div>
            </div>
            <!-- Book Card 4 -->
            <div class="col-lg-3 col-md-6">
                <div class="book-card">
                    <div class="book-badge">Spring</div>
                    <div class="book-cover d-flex align-items-center justify-content-center">
                        <i class="fa-solid fa-leaf book-icon"></i>
                    </div>
                    <div class="book-details">
                        <h5 class="book-title">Spring Boot in Action</h5>
                        <p class="book-author">Craig Walls</p>
                        <a href="#" class="btn btn-sm btn-read w-100">Batafsil</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Bootstrap 5 JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>