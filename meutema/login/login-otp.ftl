<#-- login-otp.ftl -->
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Verificação de dois fatores</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="login-container">
        <h2>Verificação de Dois Fatores</h2>

        <#if message?has_content>
            <div class="alert">${message}</div>
        </#if>

        <form id="kc-otp-login-form" action="${url.loginAction}" method="post">
            <input type="text" name="otp" placeholder="Digite o código OTP" autofocus required>
            <button type="submit">Verificar</button>
        </form>

        <a href="${url.loginRestartFlowUrl}">Voltar ao login</a>
    </div>
</body>
</html>
