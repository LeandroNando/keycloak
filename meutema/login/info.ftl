<#-- info.ftl -->
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <title>${msg("infoTitle")?default("Informação")}</title>
  <link rel="stylesheet" href="${url.resourcesPath}/css/style.css">
</head>
<body>
  <div class="login-container">
    <h2>${msg("infoTitle")?default("Informação")}</h2>
    <p>${infoMessage!""}</p>
    <a href="${url.loginRestartFlowUrl}">Voltar</a>
  </div>
</body>
</html>
