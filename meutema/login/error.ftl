<#-- error.ftl -->
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <title>${msg("errorTitle")?default("Erro")}</title>
  <link rel="stylesheet" href="${url.resourcesPath}/css/style.css">
</head>
<body>
  <div class="login-container">
    <h2>${msg("errorTitle")?default("Erro")}</h2>
    <p>${errorMessage!msg("unexpectedError")}</p>
    <a href="${url.loginRestartFlowUrl}">Voltar</a>
  </div>
</body>
</html>
