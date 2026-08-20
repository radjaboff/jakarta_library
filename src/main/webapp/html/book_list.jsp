<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Library - Book List</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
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
                    <a class="nav-link active" href="${pageContext.request.contextPath}/book/list">Books</a>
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

<!-- MAIN CONTAINER -->
<div class="container my-5" style="max-width: 1100px;">

    <!-- HEADER PANEL (Sarlavha va qidiruv) -->
    <div class="d-flex flex-wrap align-items-center justify-content-between gap-3 mb-4">
        <div>
            <h2 class="fw-bold text-white mb-1">Kitoblar Ro'yxati</h2>
            <p class="text-secondary m-0">Kutubxonadagi barcha kitoblarni boshqarish va ko'rish</p>
        </div>
    </div>

    <!-- TABLE CONTAINER -->
    <div class="style-table-container">
        <div class="table-responsive">
            <table class="table table-dark table-hover align-middle custom-table m-0">
                <thead>
                <tr>
                    <th scope="col" style="width: 70px;">id</th>
                    <th scope="col">Kitob Nomi (Title)</th>
                    <th scope="col">Muallif (Author)</th>
                    <th scope="col" class="text-center">Sahifalar (Pages)</th>
                    <th scope="col" class="text-end" style="width: 120px;">Action</th>
                </tr>
                </thead>


                <tbody>

                <c:forEach items="${bookList}" var="book">
                    <tr>
                        <td class="fw-bold text-secondary">${book.id}</td>
                        <td>
                            <div class="d-flex align-items-center gap-3">
                                <div class="table-book-icon">
                                    <i class="fa-solid fa-book text-purple"></i>
                                </div>
                                <span class="fw-semibold text-white">${book.title}</span>
                            </div>
                        </td>
                        <td class="text-secondary">${book.author}</td>
                        <td class="text-center">
                            <span class="badge bg-purple-subtle text-purple fs-6 px-3 py-2">${book.pages} bet</span>
                        </td>
                        <td class="text-end">
                            <a href="/book/update/${book.id}" class="btn btn-sm btn-outline-warning me-1" title="Tahrirlash">
                                <i class="fa-solid fa-pen"></i>
                            </a>
                            <a href="/book/delete/${book.id}" class="btn btn-sm btn-outline-danger" title="O'chirish">
                                <i class="fa-solid fa-trash"></i>
                            </a>
                        </td>
                    </tr>
                </c:forEach>

                </tbody>
            </table>
        </div>
    </div>

</div>

</body>
</html>
