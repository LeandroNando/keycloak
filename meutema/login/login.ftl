<#-- login.ftl -->
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <title>${msg("loginTitle")?default("Login")}</title>

  <link rel="stylesheet" href="${url.resourcesPath}/css/login.css">
<script src="${url.resourcesPath}/js/login.js"></script>

</head>
<body>
<div class="login-container">
  <h2>${msg("loginTitle")?default("Login")}</h2>

  <#if message??>
    <div class="alert">${message}</div>
  </#if>

  <form action="${url.loginAction}" method="post">
    <input type="text" name="username" placeholder="${msg("username")?default("Usuário")}" required autofocus>
    <input type="password" name="password" placeholder="${msg("password")?default("Senha")}" required>
    <button type="submit">${msg("login")?default("Entrar")}</button>
  </form>
</div>
</body>
</html>
