import dotenv from "dotenv";
import session from "express-session";
import Keycloak, { KeycloakConfig } from "keycloak-connect";

dotenv.config();

const memoryStore = new session.MemoryStore();

// ✅ Configuração correta segundo o formato do keycloak-connect
const keycloakConfig: KeycloakConfig = {
    realm: "myrealm",                // Seu realm
    "auth-server-url": "http://localhost:8080",     // URL do Keycloak, ex: http://localhost:8080/
    resource: "node-api",        // Client ID (chamado de "resource")
    credentials: {
        secret: "h8wigeVuCJu3zoOOId8ZNusmYj2xJafT"             // Client Secret do client confidential
    },
    "ssl-required": "external",                        // Geralmente "external" ou "none"
    "bearer-only": true,                               // Backend não faz login, só valida token
    "confidential-port": 0                             // Porta para SSL, geralmente 0 para desabilitar
} as any;

const keycloak = new Keycloak({ store: memoryStore }, keycloakConfig);

export { keycloak, memoryStore };
