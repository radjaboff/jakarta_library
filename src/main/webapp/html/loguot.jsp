<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <title>Chiqishni tasdiqlash</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #0f0f1a 0%, #1a1a2e 50%, #0f0f1a 100%);
            color: #ffffff;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .logout-box {
            background: #1a1a2e;
            border: 1px solid #2e2f4a;
            border-radius: 20px;
            padding: 40px;
            max-width: 450px;
            width: 100%;
            text-align: center;
        }
        .icon-box {
            width: 80px;
            height: 80px;
            background: rgba(220, 53, 69, 0.15);
            color: #dc3545;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 38px;
            margin: 0 auto 20px auto;
        }
    </style>
</head>
<body>

<div class="logout-box shadow-lg">
    <div class="icon-box">
        <i class="fa-solid fa-arrow-right-from-bracket"></i>
    </div>

    <h3 class="fw-bold mb-2">Tizimdan chiqmoqchimisiz?</h3>
    <p class="text-secondary mb-4">
        Hurmatli <span class="text-light fw-semibold">${sessionScope.username}</span>, rostdan ham hisobingizdan chiqmoqchimisiz?
    </p>

    <!-- POST so'rovi yuboradigan Form -->
    <form action="${pageContext.request.contextPath}/logout" method="post" class="d-grid gap-2">
        <button type="submit" class="btn btn-danger btn-lg rounded-3 py-2 fw-semibold">
            Ha, chiqish
        </button>
        <a href="${pageContext.request.contextPath}/home" class="btn btn-outline-secondary btn-lg rounded-3 py-2 text-white border-secondary">
            Yo'q, orqaga qaytish
        </a>
    </form>
</div>

</body>
</html>