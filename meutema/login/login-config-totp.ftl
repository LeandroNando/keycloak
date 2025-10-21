<#-- login-config-totp.ftl -->
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <title>${msg("configureTotpTitle")?default("Configurar autenticação de dois fatores")}</title>
  <link rel="stylesheet" href="${url.resourcesPath}/css/login.css">
</head>
<body>
<div id="kc-content" class="login">
    <div class="kc-login">
        <h1>${msg("configureTotpTitle")?default("Configurar Autenticador")}</h1>

        <#if message??>
            <div class="kc-feedback-text">${message}</div>
        </#if>

        <#if totp?? && totp.qrCode??>
        <div class="kc-otp-qr">
            <p>${msg("totpQRCodeDescription")?default("Escaneie este QR code no aplicativo Authenticator")}</p>
            <img src="data:image/png;base64,${totp.qrCode}" alt="QR Code OTP" class="kc-qr-image"/>
        </div>
        </#if>

        <form id="kc-totp-settings-form" action="${url.loginAction}" method="post">
            <label for="deviceName">${msg("deviceName")?default("Nome do dispositivo")}</label>
            <input type="text" id="deviceName" name="deviceName" placeholder="${msg("deviceName")?default("Nome do dispositivo")}" required>

            <label for="totpCode">${msg("totpCode")?default("Código do aplicativo")}</label>
            <input type="text" id="totpCode" name="totp" placeholder="${msg("totpCode")?default("Código do aplicativo")}" required>

            <button type="submit">${msg("activate")?default("Ativar")}</button>
        </form>

        <p>${msg("manualTotpSecret")?default("Ou configure manualmente com a chave:")} <code>${totpSecretEncoded!""}</code></p>

        <div class="kc-actions">
            <a href="${url.loginRestartFlowUrl}">${msg("cancel")?default("Cancelar")}</a>
        </div>
    </div>
</div>
</body>
</html>
