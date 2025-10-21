import cors from "cors";
import dotenv from "dotenv";
import express from "express";
import session from "express-session";
import { keycloak, memoryStore } from "./keycloak";
const KcAdminClient = require('keycloak-admin').default;

dotenv.config();

const app = express();
const PORT = process.env.PORT || 3001;

app.use(cors());
app.use(express.json());

app.use(
    session({
        secret: "super-secret",
        resave: false,
        saveUninitialized: true,
        store: memoryStore,
    })
);

app.use(keycloak.middleware());

// Inicializa cliente de administração do Keycloak
const kcAdminClient = new KcAdminClient({
    baseUrl: 'http://localhost:8080',
    realmName: 'myrealm',
});

// Função para autenticar o client admin
async function authenticateKcAdmin() {
    await kcAdminClient.auth({
        username: 'leandro.sf@inatel.br',
        password: '123456',
        grantType: 'password',
        clientId: 'admin-cli',
    });
}

// ✅ Rota para listar todos os usuários
app.get('/users', keycloak.protect('admin'), async (req, res) => {
    try {
        await authenticateKcAdmin();

        // Busca todos os usuários
        const users = await kcAdminClient.users.find();

        res.json(users);
    } catch (error: any) {
        console.error('Erro ao listar usuários:', error.response?.data || error);
        res.status(500).json({ error: 'Erro ao listar usuários' });
    }
});

// ✅ Rota para buscar usuário por ID
app.get('/users/:id', keycloak.protect('admin'), async (req, res) => {
    const userId = req.params.id;

    try {
        await authenticateKcAdmin();

        const user = await kcAdminClient.users.findOne({ id: userId });

        if (!user) {
            return res.status(404).json({ error: 'Usuário não encontrado' });
        }

        res.json(user);
    } catch (error: any) {
        console.error('Erro ao buscar usuário por ID:', error.response?.data || error);
        res.status(500).json({ error: 'Erro ao buscar usuário' });
    }
});

// Rota protegida para criar usuário
app.post('/users', keycloak.protect(), async (req, res) => {
    const { username, email, password } = req.body;

    console.log(username, email, password)

    try {
        await authenticateKcAdmin();

        const created = await kcAdminClient.users.create({
            username,
            email,
            enabled: true,
            emailVerified: true,
            credentials: [
                {
                    type: 'password',
                    value: password,
                    temporary: false,
                },
            ],
        });

        res.status(201).json({ message: 'Usuário criado', id: created.id });
    } catch (error: any) {
        console.error('Erro ao criar usuário:', error.response?.data || error);
        res.status(500).json({ error: 'Erro ao criar usuário' });
    }
});

// ✅ Endpoint para atualizar um usuário
app.patch('/users/:id', keycloak.protect(), async (req, res) => {
    const userId = req.params.id;
    const { email, firstName, lastName, enabled } = req.body;

    try {
        await authenticateKcAdmin();

        await kcAdminClient.users.update(
            { id: userId },
            {
                email,
                firstName,
                lastName,
                enabled
            }
        );

        res.json({ message: 'Usuário atualizado com sucesso' });
    } catch (error: any) {
        console.error('Erro ao atualizar usuário:', error.response?.data || error);
        res.status(500).json({ error: 'Erro ao atualizar usuário' });
    }
});

// Rota protegida para excluir usuário por ID
app.delete('/users/:id', keycloak.protect(), async (req, res) => {
    const userId = req.params.id;

    try {
        await authenticateKcAdmin();

        await kcAdminClient.users.del({ id: userId });

        res.json({ message: 'Usuário excluído com sucesso' });
    } catch (error: any) {
        console.error('Erro ao excluir usuário:', error.response?.data || error);
        res.status(500).json({ error: 'Erro ao excluir usuário' });
    }
});


keycloak.accessDenied = (req, res) => {
    res.status(403).json({ error: "Acesso negado: role ausente ou insuficiente" });
};

// Rota pública
app.get("/publica", (req, res) => {
    res.json({ message: "Rota pública!" });
});

// Rota protegida
app.get("/protegido", keycloak.protect('user'), (req, res) => {
    res.json({ message: "Você está autenticado via Keycloak!" });
});

app.use((err: any, req: any, res: any, next: any) => {
    if (err && err.name === 'AccessDeniedError') {
        return res.status(403).json({ error: "Acesso negado: role ausente ou insuficiente" });
    }
    next(err);
});

app.listen(PORT, () => {
    console.log(`🚀 Backend rodando em http://localhost:${PORT}`);
});
