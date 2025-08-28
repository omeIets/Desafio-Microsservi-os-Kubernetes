import express from "express";
import mysql from "mysql2/promise";

const app = express();
app.use(express.json());

// Configuração do banco de dados
const dbConfig = {
  host: process.env.DB_HOST || "mysql",
  user: process.env.DB_USER || "root",
  password: process.env.DB_PASS || "rootpassword",
  database: process.env.DB_NAME || "banco_universidade",
};

// Endpoint para listar boletim - tanto na raiz quanto em /boletim
app.get(["/", "/boletim", "/boletim/"], async (req, res) => {
  try {
    const connection = await mysql.createConnection(dbConfig);
    const [rows] = await connection.execute(
      "SELECT id, aluno_id, materia, nota FROM boletim"
    );
    await connection.end();
    res.json({
      servico: "=== SERVIÇO: BOLETIM UNIVERSIDADE ===",
      boletim: rows,
    });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

const PORT = 3000;
app.listen(PORT, () => {
  console.log(`Servidor rodando na porta ${PORT}`);
});
