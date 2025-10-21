<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Entrar</title>
    <link rel="stylesheet" href="${url.resourcesPath}/css/bootstrap.min.css">
    <link rel="stylesheet" href="${url.resourcesPath}/css/style.css">
</head>
<body class="bg-light d-flex align-items-center justify-content-center vh-100">

<div class="card shadow p-4" style="width: 100%; max-width: 400px;">
    <div class="text-center mb-4">
        <img src="${url.resourcesPath}/img/logo_curso.webp" alt="Logo" class="img-fluid mb-3" style="max-width: 150px;">
        <h4 class="fw-bold text-primary">Acessar o Sistema</h4>
    </div>

    <form id="kc-form-login" action="${url.loginAction}" method="post">
        <div class="mb-3">
            <label for="username" class="form-label">Usuário</label>
            <input tabindex="1" id="username" name="username" type="text"
                   class="form-control" placeholder="Digite seu usuário" autofocus>
        </div>

        <div class="mb-3">
            <label for="password" class="form-label">Senha</label>
            <input tabindex="2" id="password" name="password" type="password"
                   class="form-control" placeholder="Digite sua senha">
        </div>

        <button type="submit" class="btn btn-primary w-100 py-2">
            <i class="bi bi-box-arrow-in-right me-2"></i> Entrar
        </button>
    </form>
</div>

<script src="${url.resourcesPath}/js/bootstrap.bundle.min.js"></script>
</body>
</html>
